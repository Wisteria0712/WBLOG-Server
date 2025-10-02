package com.wisteria.email.service;

import java.util.List;

import com.wisteria.email.domain.EmailCodes;

/**
 * 邮箱验证码管理Service接口
 *
 * @author 
 * @date 2025-10-02
 */
public interface IEmailCodesService {

    /**
     * 发送邮箱验证码
     *
     * @param emailCodes
     */
    public void sendEmailCheckCode(EmailCodes emailCodes);

    /**
     * 查询邮箱验证码管理
     *
     * @param email 邮箱验证码管理主键
     * @return 邮箱验证码管理
     */
    public EmailCodes selectEmailCodesByEmail(String email);

    /**
     * 查询邮箱验证码管理列表
     *
     * @param emailCodes 邮箱验证码管理
     * @return 邮箱验证码管理集合
     */
    public List<EmailCodes> selectEmailCodesList(EmailCodes emailCodes);

    /**
     * 新增邮箱验证码管理
     *
     * @param emailCodes 邮箱验证码管理
     * @return 结果
     */
    public int insertEmailCodes(EmailCodes emailCodes);

    /**
     * 修改邮箱验证码管理
     *
     * @param emailCodes 邮箱验证码管理
     * @return 结果
     */
    public int updateEmailCodes(EmailCodes emailCodes);

    /**
     * 批量删除邮箱验证码管理
     *
     * @param emails 需要删除的邮箱验证码管理主键集合
     * @return 结果
     */
    public int deleteEmailCodesByEmails(String[] emails);

    /**
     * 删除邮箱验证码管理信息
     *
     * @param email 邮箱验证码管理主键
     * @return 结果
     */
    public int deleteEmailCodesByEmail(String email);
}
