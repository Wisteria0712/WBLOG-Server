package com.wisteria.email.service.impl;

import java.io.IOException;
import java.io.StringWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.wisteria.common.utils.DateUtils;
import com.wisteria.email.config.PosterConfig;
import freemarker.template.Configuration;
import freemarker.template.Template;
import freemarker.template.TemplateException;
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
     * 发送邮箱验证码（复用未过期验证码、限频、避免泄露敏感信息）
     *
     * @param email 邮箱
     */
    @Override
    public void sendEmailCheckCode(String email) {
        // 规范化邮箱
        String normalizedEmail = (email == null ? "" : email.trim().toLowerCase());
        if (com.wisteria.common.utils.StringUtils.isEmpty(normalizedEmail) || !normalizedEmail.contains("@")) {
            log.warn("非法邮箱地址，已忽略发送 | 原始: {}", email);
            return;
        }

        final int EXPIRE_MINUTES = 15;
        final long RESEND_INTERVAL_MILLIS = 60_000L; // 60秒限频

        // 查询最新验证码记录
        EmailCodes existing = emailCodesMapper.selectEmailCodesByEmail(normalizedEmail);
        Date now = DateUtils.getNowDate();
        if (existing != null && existing.getCreateTime() != null) {
            long elapsed = now.getTime() - existing.getCreateTime().getTime();
            long expireMillis = EXPIRE_MINUTES * 60_000L;
            // 如果存在有效验证码
            if (existing.getStatus() != null && existing.getStatus() == 0) {
                // 发送频率限制：60秒内不重发
                if (elapsed < RESEND_INTERVAL_MILLIS) {
                    log.info("验证码发送过于频繁，跳过重发 | 邮箱: {}", normalizedEmail);
                    return;
                }
                // 未过期：复用现有验证码并重发，不新增记录
                if (elapsed < expireMillis) {
                    sendHTMLEmailCheckCode2Users(normalizedEmail, existing.getCode());
                    log.info("复用未过期验证码并重发 | 邮箱: {}", normalizedEmail);
                    return;
                } else {
                    // 已过期：将旧验证码标记失效
                    existing.setStatus(1);
                    emailCodesMapper.updateEmailCodes(existing);
                }
            }
        }

        // 生成新的数字验证码
        String emailCheckCode = RandomStringUtils.randomNumeric(6);
        EmailCodes newEmailCode = new EmailCodes();
        newEmailCode.setEmail(normalizedEmail);
        newEmailCode.setCode(emailCheckCode);
        newEmailCode.setStatus(0);
        newEmailCode.setCreateTime(now);

        // 直接发送邮件（同步）
        sendHTMLEmailCheckCode2Users(normalizedEmail, emailCheckCode);
        // 保存新验证码到数据库
        emailCodesMapper.insertEmailCodes(newEmailCode);
        log.info("邮箱验证码已发送 | 邮箱: {}", normalizedEmail);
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

    /**
     * 发送HTML邮件验证码
     *
     * @param targetEmail 目标邮箱
     * @param checkCode   验证码
     */
    private void sendHTMLEmailCheckCode2Users(String targetEmail, String checkCode) {
        try {
            String title = posterConfig.getAdminName() + " 邮箱验证码";
            MimeMessage message = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(message, true, "UTF-8");
            //从yum中获取发件人
            helper.setFrom(posterConfig.getSendUserName());
            helper.setTo(targetEmail);
            helper.setSubject(title);
            helper.setSentDate(DateUtils.getNowDate());
            //helper.setText("邮箱验证码为：" + checkCode);
            //使用FreeMarker渲染HTML模板
            Configuration freemarkerConfig = new Configuration(Configuration.VERSION_2_3_31);
            //配置模板所在路径
            freemarkerConfig.setClassForTemplateLoading(getClass(), "/templates/email");
            freemarkerConfig.setDefaultEncoding("UTF-8");
            //获取模板
            Template template = freemarkerConfig.getTemplate("register_email_code.ftl");
            //准备模板数据
            Map<String, Object> templateData = new HashMap<>();
            templateData.put("code", checkCode);
            templateData.put("title", title);
            // 可以添加更多需要在模板中使用的变量
            templateData.put("currentDate", new SimpleDateFormat("yyyy-MM-dd").format(new Date()));
            templateData.put("expireMinutes", 15); // 验证码有效期
            // 渲染模板为HTML字符串
            StringWriter stringWriter = new StringWriter();
            template.process(templateData, stringWriter);
            String htmlContent = stringWriter.toString();
            // 设置HTML内容
            helper.setText(htmlContent, true); // 第二个参数true表示这是HTML内容
            // 如果需要添加内嵌图片等资源，可以在这里添加
            // 例如：helper.addInline("bgImage", new FileSystemResource("path/to/image.jpg"));
            // 发送邮件
            mailSender.send(message);
        } catch (MessagingException e) {
            log.error("发送邮件异常：{}", e.getMessage());
            throw new RuntimeException(e);
        } catch (IOException | TemplateException e) {
            throw new RuntimeException(e);
        }
    }
}
