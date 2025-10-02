package com.wisteria.cms.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;

/**
 * 公告管理对象 blog_announcement
 *
 * @author 
 * @date 2025-10-02
 */
public class BlogAnnouncement extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 公告ID
     */
    private Long id;

    /**
     * 标题
     */
    @Excel(name = "标题")
    private String title;

    /**
     * 正文内容
     */
    @Excel(name = "正文内容")
    private String content;

    /**
     * 发布状态：0-已发布，1-未发布
     */
    @Excel(name = "发布状态：0-已发布，1-未发布")
    private String status;

    /**
     * 优先级：0-低，1-中，2-高；用于排序展示
     */
    @Excel(name = "优先级：0-低，1-中，2-高；用于排序展示")
    private String priority;

    /**
     * 发布时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "发布时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date publicTime;

    /**
     * 修改时间
     */
    @Excel(name = "修改时间")
    private String updatetime;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getTitle() {
        return title;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getContent() {
        return content;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getStatus() {
        return status;
    }

    public void setPriority(String priority) {
        this.priority = priority;
    }

    public String getPriority() {
        return priority;
    }

    public void setPublicTime(Date publicTime) {
        this.publicTime = publicTime;
    }

    public Date getPublicTime() {
        return publicTime;
    }

    public String getUpdatetime() {
        return updatetime;
    }

    public void setUpdatetime(String updatetime) {
        this.updatetime = updatetime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("title", getTitle())
                .append("content", getContent())
                .append("status", getStatus())
                .append("priority", getPriority())
                .append("publicTime", getPublicTime())
                .append("updatetime", getUpdatetime())
                .toString();
    }
}
