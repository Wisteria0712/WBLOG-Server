package com.wisteria.cms.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;

/**
 * 标签管理对象 blog_tag
 *
 * @author 
 * @date 2025-09-15
 */
public class BlogTag extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 标签id
     */
    private String id;

    /**
     * 标签名称
     */
    @Excel(name = "标签名称")
    private String name;

    /**
     * 标签状态
     */
    @Excel(name = "标签状态")
    private Integer status;

    /**
     * 标签颜色
     */
    @Excel(name = "标签颜色")
    private String color;

    public void setId(String id) {
        this.id = id;
    }

    public String getId() {
        return id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getStatus() {
        return status;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public String getColor() {
        return color;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("name", getName())
                .append("status", getStatus())
                .append("color", getColor())
                .toString();
    }
}
