package com.wisteria.guestbook.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;

/**
 * 留言管理对象 blog_guestbook
 *
 * @author 
 * @date 2025-10-02
 */
public class BlogGuestbook extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 留言ID
     */
    private Long id;

    /**
     * 留言内容
     */
    @Excel(name = "留言内容")
    private String content;

    /**
     * 昵称
     */
    @Excel(name = "昵称")
    private String nickname;

    /**
     * 邮箱（可选）
     */
    @Excel(name = "邮箱", readConverterExp = "可=选")
    private String email;

    /**
     * 父留言ID（0=根留言）
     */
    @Excel(name = "父留言ID", readConverterExp = "0==根留言")
    private Long parentId;

    /**
     * 状态：0-已审核，1-已删除，2-待审核
     */
    @Excel(name = "状态：0-已审核，1-已删除，2-待审核")
    private String status;

    /**
     * 用户id
     */
    @Excel(name = "用户id")
    private String uid;

    /**
     * 发布时间（包含时分秒）
     * 修复：前端仅显示日期的问题，统一序列化为完整时间字符串
     */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "发布时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date publicTime;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getContent() {
        return content;
    }

    public void setNickname(String nickname) {
        this.nickname = nickname;
    }

    public String getNickname() {
        return nickname;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getEmail() {
        return email;
    }

    public void setParentId(Long parentId) {
        this.parentId = parentId;
    }

    public Long getParentId() {
        return parentId;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getStatus() {
        return status;
    }

    public void setUid(String uid) {
        this.uid = uid;
    }

    public String getUid() {
        return uid;
    }

    public void setPublicTime(Date publicTime) {
        this.publicTime = publicTime;
    }

    public Date getPublicTime() {
        return publicTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("content", getContent())
                .append("nickname", getNickname())
                .append("email", getEmail())
                .append("parentId", getParentId())
                .append("status", getStatus())
                .append("uid", getUid())
                .append("publicTime", getPublicTime())
                .toString();
    }
}
