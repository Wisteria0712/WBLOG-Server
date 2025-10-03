package com.wisteria.framework.web.service;

import com.wisteria.email.domain.EmailCodes;
import com.wisteria.email.mapper.EmailCodesMapper;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import com.wisteria.common.constant.CacheConstants;
import com.wisteria.common.constant.Constants;
import com.wisteria.common.constant.UserConstants;
import com.wisteria.common.core.domain.entity.SysUser;
import com.wisteria.common.core.domain.model.RegisterBody;
import com.wisteria.common.core.redis.RedisCache;
import com.wisteria.common.exception.user.CaptchaException;
import com.wisteria.common.exception.user.CaptchaExpireException;
import com.wisteria.common.utils.MessageUtils;
import com.wisteria.common.utils.SecurityUtils;
import com.wisteria.common.utils.StringUtils;
import com.wisteria.common.utils.DateUtils;
import com.wisteria.framework.manager.AsyncManager;
import com.wisteria.framework.manager.factory.AsyncFactory;
import com.wisteria.system.service.ISysConfigService;
import com.wisteria.system.service.ISysUserService;

/**
 * 注册校验方法
 *
 * @author ruoyi
 */
@Component
public class SysRegisterService {
    private static final Logger log = LoggerFactory.getLogger(SysRegisterService.class);
    @Autowired
    private ISysUserService userService;

    @Autowired
    private ISysConfigService configService;

    @Autowired
    private RedisCache redisCache;

    @Autowired
    private EmailCodesMapper emailCodesMapper;

    /**
     * 注册
     */
    public String register(RegisterBody registerBody) {
        log.info("开始注册用户");
        String msg = "";
        String username = registerBody.getUsername();
        String password = registerBody.getPassword();
        String email = registerBody.getEmail();
        String emailCode = registerBody.getEmailCode();
        log.info("用户名:{}", username);
        // 避免日志泄露敏感信息：不记录明文密码与验证码
        log.info("邮箱:{}", email);
        SysUser sysUser = new SysUser();
        sysUser.setUserName(username);

        // 验证码开关
        boolean captchaEnabled = configService.selectCaptchaEnabled();
        if (captchaEnabled) {
            validateCaptcha(username, registerBody.getCode(), registerBody.getUuid());
        }

        //先校验邮箱验证码
        if (validateEmailCode(email, emailCode)) {
            //校验通过
            sysUser.setEmail(email);
            //将数据库中这一条失效
            EmailCodes emailCodes = emailCodesMapper.selectEmailCodesByEmail(email);
            if (emailCodes != null) {
                emailCodes.setStatus(1);
                emailCodesMapper.updateEmailCodes(emailCodes);
            }
        } else {
            msg = "邮箱验证码错误";
        }
        if (StringUtils.isEmpty(username)) {
            msg = "用户名不能为空";
        } else if (StringUtils.isEmpty(password)) {
            msg = "用户密码不能为空";
        } else if (username.length() < UserConstants.USERNAME_MIN_LENGTH
                || username.length() > UserConstants.USERNAME_MAX_LENGTH) {
            msg = "账户长度必须在2到20个字符之间";
        } else if (password.length() < UserConstants.PASSWORD_MIN_LENGTH
                || password.length() > UserConstants.PASSWORD_MAX_LENGTH) {
            msg = "密码长度必须在5到20个字符之间";
        } else if (!userService.checkUserNameUnique(sysUser)) {
            msg = "保存用户'" + username + "'失败，注册账号已存在";
        } else {
            sysUser.setNickName(username);
            sysUser.setPassword(SecurityUtils.encryptPassword(password));
            boolean regFlag = userService.registerUser(sysUser);
            if (!regFlag) {
                msg = "注册失败,请联系系统管理人员";
            } else {
                AsyncManager.me().execute(AsyncFactory.recordLogininfor(username, Constants.REGISTER, MessageUtils.message("user.register.success")));
            }
        }
        return msg;
    }

    /**
     * 校验验证码
     *
     * @param username 用户名
     * @param code     验证码
     * @param uuid     唯一标识
     * @return 结果
     */
    public void validateCaptcha(String username, String code, String uuid) {
        String verifyKey = CacheConstants.CAPTCHA_CODE_KEY + StringUtils.nvl(uuid, "");
        String captcha = redisCache.getCacheObject(verifyKey);
        redisCache.deleteObject(verifyKey);
        if (captcha == null) {
            throw new CaptchaExpireException();
        }
        if (!code.equalsIgnoreCase(captcha)) {
            throw new CaptchaException();
        }
    }

    /**
     * 校验邮箱验证码
     */
    public boolean validateEmailCode(String email, String code) {
        // 规范化输入并查询最新验证码
        String normalizedEmail = (email == null ? "" : email.trim().toLowerCase());
        String inputCode = (code == null ? "" : code.trim());
        EmailCodes emailCodes = emailCodesMapper.selectEmailCodesByEmail(normalizedEmail);
        // 不记录验证码细节，避免泄露
        if (emailCodes == null || emailCodes.getStatus() == null || emailCodes.getStatus() != 0) {
            return false;
        }
        // 校验验证码是否匹配
        if (!inputCode.equals(emailCodes.getCode())) {
            return false;
        }
        // 校验是否过期（与邮件模板一致：15分钟）
        final long expireMillis = 15 * 60_000L;
        if (emailCodes.getCreateTime() == null) {
            return false;
        }
        long elapsed = DateUtils.getNowDate().getTime() - emailCodes.getCreateTime().getTime();
        if (elapsed > expireMillis) {
            // 过期则置为失效，防止重复使用
            emailCodes.setStatus(1);
            emailCodesMapper.updateEmailCodes(emailCodes);
            return false;
        }
        return true;
    }
}
