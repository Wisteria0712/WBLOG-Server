package com.wisteria.cms.domain;

import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 随笔管理对象 blog_essay
 *
 * @author
 * @date 2025-09-15
 */
public class BlogEssay extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 随笔ID
     */
    private String id;

    /**
     * 随笔标题
     */
    @Excel(name = "随笔标题")
    private String title;

    /**
     * 随笔状态
     */
    @Excel(name = "随笔状态")
    private Integer status;

    /**
     * 随笔主体内容
     */
    @Excel(name = "随笔主体内容")
    private String content;

    /**
     * 随笔标题颜色
     */
    @Excel(name = "随笔标题颜色")
    private String color;

    /**
     * 创建时间
     */
    @Excel(name = "创建时间")
    private String createtime;

    /**
     * 修改时间
     */
    @Excel(name = "修改时间")
    private String updatetime;

    public void setId(String id) {
        this.id = id;
    }

    public String getId() {
        return id;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getTitle() {
        return title;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getStatus() {
        return status;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getContent() {
        return content;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public String getColor() {
        return color;
    }

    public String getCreatetime() {
        return createtime;
    }

    public void setCreatetime(String createtime) {
        this.createtime = createtime;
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
                .append("status", getStatus())
                .append("content", getContent())
                .append("color", getColor())
                .append("createtime", getCreatetime())
                .append("updatetime", getUpdatetime())
                .toString();
    }
}