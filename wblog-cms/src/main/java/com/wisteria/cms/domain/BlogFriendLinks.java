package com.wisteria.cms.domain;

import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 友链管理对象 blog_friend_links
 *
 * @author
 * @date 2025-09-16
 */
public class BlogFriendLinks extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 友链ID
     */
    private String id;

    /**
     * 友链名称
     */
    @Excel(name = "友链名称")
    private String name;

    /**
     * 友链个性签名
     */
    @Excel(name = "友链个性签名")
    private String sentence;

    /**
     * 友链状态
     */
    @Excel(name = "友链状态")
    private Integer status;

    /**
     * 友链主色调
     */
    @Excel(name = "友链主色调")
    private String color;

    /**
     * 友链地址
     */
    @Excel(name = "友链地址")
    private String address;

    /**
     * 友链图片
     */
    @Excel(name = "友链图片")
    private String img;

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

    public void setSentence(String sentence) {
        this.sentence = sentence;
    }

    public String getSentence() {
        return sentence;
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

    public void setAddress(String address) {
        this.address = address;
    }

    public String getAddress() {
        return address;
    }

    public void setImg(String img) {
        this.img = img;
    }

    public String getImg() {
        return img;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("name", getName())
                .append("sentence", getSentence())
                .append("status", getStatus())
                .append("color", getColor())
                .append("address", getAddress())
                .append("img", getImg())
                .toString();
    }
}
