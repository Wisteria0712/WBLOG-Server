package com.wisteria.config.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;

/**
 * 全局配置对象 blog_config
 *
 * @author 
 * @date 2025-10-03
 */
public class BlogConfig extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 配置ID
     */
    private Long id;

    /**
     * 头像路径
     */
    @Excel(name = "头像路径")
    private String avatar;

    /**
     * 个人格言
     */
    @Excel(name = "个人格言")
    private String motto;

    /**
     * 网站名称
     */
    @Excel(name = "网站名称")
    private String siteName;

    /**
     * 博主姓名
     */
    @Excel(name = "博主姓名")
    private String bloggerName;

    /**
     * 是否开启留言板（0-关闭，1-开启）
     */
    @Excel(name = "是否开启留言板", readConverterExp = "0=-关闭，1-开启")
    private String commentEnabled;

    /**
     * 是否开启随笔（0-关闭，1-开启）
     */
    @Excel(name = "是否开启随笔", readConverterExp = "0=-关闭，1-开启")
    private String noteEnabled;

    /**
     * 是否开启友链（0-关闭，1-开启）
     */
    @Excel(name = "是否开启友链", readConverterExp = "0=-关闭，1-开启")
    private String friendLinkEnabled;

    /**
     * 是否开启图库（0-关闭，1-开启）
     */
    @Excel(name = "是否开启图库", readConverterExp = "0=-关闭，1-开启")
    private String albumEnabled;

    /**
     * 个人简介背景
     */
    @Excel(name = "个人简介背景")
    private String introBgImg;

    /**
     * 个人站点
     */
    @Excel(name = "个人站点")
    private String personalSite;

    /**
     * 备案信息
     */
    @Excel(name = "备案信息")
    private String filingInformation;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public String getAvatar() {
        return avatar;
    }

    public void setMotto(String motto) {
        this.motto = motto;
    }

    public String getMotto() {
        return motto;
    }

    public void setSiteName(String siteName) {
        this.siteName = siteName;
    }

    public String getSiteName() {
        return siteName;
    }

    public void setBloggerName(String bloggerName) {
        this.bloggerName = bloggerName;
    }

    public String getBloggerName() {
        return bloggerName;
    }

    public void setCommentEnabled(String commentEnabled) {
        this.commentEnabled = commentEnabled;
    }

    public String getCommentEnabled() {
        return commentEnabled;
    }

    public void setNoteEnabled(String noteEnabled) {
        this.noteEnabled = noteEnabled;
    }

    public String getNoteEnabled() {
        return noteEnabled;
    }

    public void setFriendLinkEnabled(String friendLinkEnabled) {
        this.friendLinkEnabled = friendLinkEnabled;
    }

    public String getFriendLinkEnabled() {
        return friendLinkEnabled;
    }

    public void setAlbumEnabled(String albumEnabled) {
        this.albumEnabled = albumEnabled;
    }

    public String getAlbumEnabled() {
        return albumEnabled;
    }

    public void setIntroBgImg(String introBgImg) {
        this.introBgImg = introBgImg;
    }

    public String getIntroBgImg() {
        return introBgImg;
    }

    public void setPersonalSite(String personalSite) {
        this.personalSite = personalSite;
    }

    public String getPersonalSite() {
        return personalSite;
    }

    public void setFilingInformation(String filingInformation) {
        this.filingInformation = filingInformation;
    }

    public String getFilingInformation() {
        return filingInformation;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("avatar", getAvatar())
                .append("motto", getMotto())
                .append("siteName", getSiteName())
                .append("bloggerName", getBloggerName())
                .append("commentEnabled", getCommentEnabled())
                .append("noteEnabled", getNoteEnabled())
                .append("friendLinkEnabled", getFriendLinkEnabled())
                .append("albumEnabled", getAlbumEnabled())
                .append("introBgImg", getIntroBgImg())
                .append("personalSite", getPersonalSite())
                .append("filingInformation", getFilingInformation())
                .toString();
    }
}
