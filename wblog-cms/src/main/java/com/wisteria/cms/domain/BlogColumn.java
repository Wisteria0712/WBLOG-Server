package com.wisteria.cms.domain;

import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 专栏管理对象 blog_column
 *
 * @author
 * @date 2025-09-15
 */
public class BlogColumn extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 专栏ID
     */
    private String id;

    /**
     * 专栏名称
     */
    @Excel(name = "专栏名称")
    private String name;

    /**
     * 专栏状态
     */
    @Excel(name = "专栏状态")
    private Integer status;

    /**
     * 专栏介绍
     */
    @Excel(name = "专栏介绍")
    private String introduce;

    /**
     * 专栏封面
     */
    @Excel(name = "专栏封面")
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

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("name", getName())
                .append("status", getStatus())
                .append("introduce", getIntroduce())
                .append("img", getImg())
                .toString();
    }
}
