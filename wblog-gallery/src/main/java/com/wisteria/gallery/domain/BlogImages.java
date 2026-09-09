package com.wisteria.gallery.domain;

import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 图片管理对象 blog_images
 *
 * @author
 * @date 2025-10-02
 */
public class BlogImages extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 图片唯一ID
     */
    private Long id;

    /**
     * 图片标题
     */
    @Excel(name = "图片标题")
    private String title;

    /**
     * 状态: 0-已发布, 1-未发布
     */
    @Excel(name = "状态: 0-已发布, 1-未发布")
    private String status;

    /**
     * 所属相册ID（关联blog_album.id）
     */
    @Excel(name = "所属相册ID", readConverterExp = "关=联blog_album.id")
    private Long pid;

    /**
     * 图片存储路径（必须字段）
     */
    @Excel(name = "图片存储路径", readConverterExp = "必=须字段")
    private String imgPath;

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

    public void setPid(Long pid) {
        this.pid = pid;
    }

    public Long getPid() {
        return pid;
    }

    public void setImgPath(String imgPath) {
        this.imgPath = imgPath;
    }

    public String getImgPath() {
        return imgPath;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("title", getTitle())
                .append("status", getStatus())
                .append("pid", getPid())
                .append("imgPath", getImgPath())
                .toString();
    }
}
