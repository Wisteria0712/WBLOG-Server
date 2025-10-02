package com.wisteria.email.service.impl;

import java.util.List;

import com.wisteria.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.email.mapper.EmailCodesMapper;
import com.wisteria.email.domain.EmailCodes;
import com.wisteria.email.service.IEmailCodesService;

/**
 * 邮箱验证码管理Service业务层处理
 *
 * @author 
 * @date 2025-10-02
 */
@Service
public class EmailCodesServiceImpl implements IEmailCodesService {
    @Autowired
    private EmailCodesMapper emailCodesMapper;

    /**
     * 发送邮箱验证码
     *
     * @param emailCodes
     */
    @Override
    public void sendEmailCheckCode(EmailCodes emailCodes) {
    }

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
}
