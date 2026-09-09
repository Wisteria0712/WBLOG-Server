package com.wisteria.gallery.domain;

import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 博客相册对象 blog_album
 *
 * @author
 * @date 2025-10-02
 */
public class BlogAlbum extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 相册唯一ID
     */
    private Long id;

    /**
     * 相册标题
     */
    @Excel(name = "相册标题")
    private String title;

    /**
     * 状态
     */
    @Excel(name = "状态")
    private String status;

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

    public void setStatus(String status) {
        this.status = status;
    }

    public String getStatus() {
        return status;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("title", getTitle())
                .append("status", getStatus())
                .toString();
    }
}
