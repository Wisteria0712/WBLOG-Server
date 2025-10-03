package com.wisteria.email.service.impl;

import java.util.List;

import com.wisteria.common.utils.DateUtils;
import com.wisteria.email.config.PosterConfig;
import org.apache.commons.lang3.RandomStringUtils;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSenderImpl;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;
import com.wisteria.email.mapper.EmailCodesMapper;
import com.wisteria.email.domain.EmailCodes;
import com.wisteria.email.service.IEmailCodesService;

import javax.annotation.Resource;
import javax.mail.MessagingException;
import javax.mail.internet.MimeMessage;

/**
 * 邮箱验证码管理Service业务层处理
 *
 * @author 
 * @date 2025-10-02
 */
@Service
public class EmailCodesServiceImpl implements IEmailCodesService {

    private static final Logger log = LoggerFactory.getLogger(EmailCodesServiceImpl.class);

    @Autowired
    private EmailCodesMapper emailCodesMapper;

    @Autowired
    private JavaMailSenderImpl mailSender;

    @Resource
    private PosterConfig posterConfig;

    /**
     * 查询邮箱验证码管理
     *
     * @param email 邮箱验证码管理主键
     * @return 邮箱验证码管理
     */
    @Override
    public EmailCodes selectEmailCodesByEmail(String email) {
        return emailCodesMapper.selectEmailCodesByEmail(email);
    }

    /**
     * 查询邮箱验证码管理列表
     *
     * @param emailCodes 邮箱验证码管理
     * @return 邮箱验证码管理
     */
    @Override
    public List<EmailCodes> selectEmailCodesList(EmailCodes emailCodes) {
        return emailCodesMapper.selectEmailCodesList(emailCodes);
    }

    /**
     * 新增邮箱验证码管理
     *
     * @param emailCodes 邮箱验证码管理
     * @return 结果
     */
    @Override
    public int insertEmailCodes(EmailCodes emailCodes) {
        emailCodes.setCreateTime(DateUtils.getNowDate());
        return emailCodesMapper.insertEmailCodes(emailCodes);
    }

    /**
     * 修改邮箱验证码管理
     *
     * @param emailCodes 邮箱验证码管理
     * @return 结果
     */
    @Override
    public int updateEmailCodes(EmailCodes emailCodes) {
        return emailCodesMapper.updateEmailCodes(emailCodes);
    }

    /**
     * 批量删除邮箱验证码管理
     *
     * @param emails 需要删除的邮箱验证码管理主键
     * @return 结果
     */
    @Override
    public int deleteEmailCodesByEmails(String[] emails) {
        return emailCodesMapper.deleteEmailCodesByEmails(emails);
    }

    /**
     * 删除邮箱验证码管理信息
     *
     * @param email 邮箱验证码管理主键
     * @return 结果
     */
    @Override
    public int deleteEmailCodesByEmail(String email) {
        return emailCodesMapper.deleteEmailCodesByEmail(email);
    }

    /**
     * 发送邮箱验证码
     *
     * @param email 邮箱
     */
    @Override
    public void sendEmailCheckCode(String email) {
        //查询邮箱对应的验证码记录
        EmailCodes emailCodes = emailCodesMapper.selectEmailCodesByEmail(email);
        //处理已有有效验证码
        if (emailCodes != null && emailCodes.getStatus() == 0) {
            // 标记旧验证码为失效（避免重复使用）
            emailCodes.setStatus(1);
            emailCodesMapper.updateEmailCodes(emailCodes);
        }
        //生成新验证码
        String emailCheckCode = RandomStringUtils.random(6, true, true);
        //创建新验证码记录
        EmailCodes newEmailCode = new EmailCodes();
        newEmailCode.setEmail(email);
        newEmailCode.setCode(emailCheckCode);
        newEmailCode.setStatus(0);
        newEmailCode.setCreateTime(DateUtils.getNowDate());
        //发送邮件
        sendEmailCheckCode2Users(email, emailCheckCode);
        log.info("更新的对象：{}", newEmailCode);
        //保存新验证码到数据库
        emailCodesMapper.insertEmailCodes(newEmailCode);
        //日志记录（关键信息）
        log.info("邮箱验证码发送成功 | 邮箱: {}, 验证码: {}", email, emailCheckCode);
    }

    /**
     * 发送邮件验证码
     *
     * @param targetEmail 目标邮箱
     * @param checkCode   验证码
     */
    private void sendEmailCheckCode2Users(String targetEmail, String checkCode) {
        try {
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true);
            //从yum中获取发件人
            helper.setFrom(posterConfig.getSendUserName());
            helper.setTo(targetEmail);
            helper.setSubject(posterConfig.getAdminName() + "邮箱验证码");
            helper.setText("邮箱验证码为：" + checkCode);
            helper.setSentDate(DateUtils.getNowDate());
            mailSender.send(message);
        } catch (MessagingException e) {
            log.error("发送邮件异常：{}", e.getMessage());
            throw new RuntimeException(e);
        }
    }
}
