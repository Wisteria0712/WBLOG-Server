package com.wisteria.email.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

/**
 * 邮件发送配置
 *
 * @author 
 */
@Component("posterConfig")
public class PosterConfig {
    /**
     * 发送用户名
     */
    @Value("${spring.mail.username}")
    private String sendUserName;

    /**
     * 管理员名称
     */
    @Value("${ruoyi.name}")
    private String adminName;

    public String getSendUserName() {
        return sendUserName;
    }

    public void setSendUserName(String sendUserName) {
        this.sendUserName = sendUserName;
    }

    public String getAdminName() {
        return adminName;
    }

    public void setAdminName(String adminName) {
        this.adminName = adminName;
    }
}
