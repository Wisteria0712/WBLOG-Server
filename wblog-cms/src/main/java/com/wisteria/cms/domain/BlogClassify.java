package com.wisteria.cms.domain;

import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 分类管理对象 blog_classify
 *
 * @author
 * @date 2025-09-15
 */
public class BlogClassify extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 分类ID
     */
    private String id;

    /**
     * 分类名称
     */
    @Excel(name = "分类名称")
    private String name;

    /**
     * 分类状态
     */
    @Excel(name = "分类状态")
    private Integer status;

    /**
     * 分类介绍
     */
    @Excel(name = "分类介绍")
    private String introduce;

    /**
     * 分类封面图片
     */
    @Excel(name = "分类封面图片")
    private String img;

    /**
     * 分类标题颜色
     */
    @Excel(name = "分类标题颜色")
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

    public void setIntroduce(String introduce) {
        this.introduce = introduce;
    }

    public String getIntroduce() {
        return introduce;
    }

    public void setImg(String img) {
        this.img = img;
    }

    public String getImg() {
        return img;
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
                .append("introduce", getIntroduce())
                .append("img", getImg())
                .append("color", getColor())
                .toString();
    }
}
