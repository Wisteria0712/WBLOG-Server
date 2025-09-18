package com.wisteria.cms.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;

/**
 * 文章管理对象 blog_article
 *
 * @author 
 * @date 2025-09-17
 */
public class BlogArticle extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 文章唯一标识符，主键，自增
     */
    private String id;

    /**
     * 文章标题，最大长度255字符
     */
    @Excel(name = "文章标题，最大长度255字符")
    private String title;

    /**
     * 文章副标题，最大长度255字符，可选
     */
    @Excel(name = "文章副标题，最大长度255字符，可选")
    private String subtitle;

    /**
     * 文章简介，支持长文本内容
     */
    @Excel(name = "文章简介，支持长文本内容")
    private String introduce;

    /**
     * 封面图类型：0-上传文件，1-外部链接，默认为0
     */
    @Excel(name = "封面图类型：0-上传文件，1-外部链接，默认为0")
    private Integer imgType;

    /**
     * 本地上传的封面图片路径（当img_type=0时有效）
     */
    @Excel(name = "本地上传的封面图片路径", readConverterExp = "当=img_type=0时有效")
    private String img;

    /**
     * 封面图外部链接（当img_type=1时有效）
     */
    @Excel(name = "封面图外部链接", readConverterExp = "当=img_type=1时有效")
    private String imgLink;

    /**
     * 文章正文内容（HTML格式），支持长文本
     */
    @Excel(name = "文章正文内容", readConverterExp = "H=TML格式")
    private String content;

    /**
     * 文章正文内容（Markdown格式），支持长文本
     */
    @Excel(name = "文章正文内容", readConverterExp = "M=arkdown格式")
    private String contentMarkdown;

    /**
     * 文章阅读量，初始值为0
     */
    @Excel(name = "文章阅读量，初始值为0")
    private String views;

    /**
     * 文章字数统计，初始值为0
     */
    @Excel(name = "文章字数统计，初始值为0")
    private String words;

    /**
     * 文章类型：0-原创，1-转载，默认为0
     */
    @Excel(name = "文章类型：0-原创，1-转载，默认为0")
    private Integer type;

    /**
     * 转载源地址（当type=1时有效）
     */
    @Excel(name = "转载源地址", readConverterExp = "当=type=1时有效")
    private String source;

    /**
     * 使用的编辑器名称（如Markdown、富文本编辑器）
     */
    @Excel(name = "使用的编辑器名称", readConverterExp = "如=Markdown、富文本编辑器")
    private String editor;

    /**
     * 文章状态：0-已发布，1-未发布，默认为0
     */
    @Excel(name = "文章状态：0-已发布，1-未发布，默认为0")
    private Integer status;

    /**
     * 文章关联标签，格式为逗号分隔的tag_id列表
     */
    @Excel(name = "文章关联标签，格式为逗号分隔的tag_id列表")
    private String tags;

    /**
     * 文章关联专栏，格式为逗号分隔的column_id列表
     */
    @Excel(name = "文章关联专栏，格式为逗号分隔的column_id列表")
    private String columns;

    /**
     * 文章关联分类，格式为classify_id
     */
    @Excel(name = "文章关联分类，格式为classify_id")
    private String classify;

    /**
     * 是否推荐：0-否，1-是，默认为0
     */
    @Excel(name = "是否推荐：0-否，1-是，默认为0")
    private Integer isTop;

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

    public void setSubtitle(String subtitle) {
        this.subtitle = subtitle;
    }

    public String getSubtitle() {
        return subtitle;
    }

    public void setIntroduce(String introduce) {
        this.introduce = introduce;
    }

    public String getIntroduce() {
        return introduce;
    }

    public void setImgType(Integer imgType) {
        this.imgType = imgType;
    }

    public Integer getImgType() {
        return imgType;
    }

    public void setImg(String img) {
        this.img = img;
    }

    public String getImg() {
        return img;
    }

    public void setImgLink(String imgLink) {
        this.imgLink = imgLink;
    }

    public String getImgLink() {
        return imgLink;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getContent() {
        return content;
    }

    public void setContentMarkdown(String contentMarkdown) {
        this.contentMarkdown = contentMarkdown;
    }

    public String getContentMarkdown() {
        return contentMarkdown;
    }

    public void setViews(String views) {
        this.views = views;
    }

    public String getViews() {
        return views;
    }

    public void setWords(String words) {
        this.words = words;
    }

    public String getWords() {
        return words;
    }

    public void setType(Integer type) {
        this.type = type;
    }

    public Integer getType() {
        return type;
    }

    public void setSource(String source) {
        this.source = source;
    }

    public String getSource() {
        return source;
    }

    public void setEditor(String editor) {
        this.editor = editor;
    }

    public String getEditor() {
        return editor;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Integer getStatus() {
        return status;
    }

    public void setTags(String tags) {
        this.tags = tags;
    }

    public String getTags() {
        return tags;
    }

    public void setColumns(String columns) {
        this.columns = columns;
    }

    public String getColumns() {
        return columns;
    }

    public void setClassify(String classify) {
        this.classify = classify;
    }

    public String getClassify() {
        return classify;
    }

    public void setIsTop(Integer isTop) {
        this.isTop = isTop;
    }

    public Integer getIsTop() {
        return isTop;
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
                .append("subtitle", getSubtitle())
                .append("introduce", getIntroduce())
                .append("imgType", getImgType())
                .append("img", getImg())
                .append("imgLink", getImgLink())
                .append("content", getContent())
                .append("contentMarkdown", getContentMarkdown())
                .append("views", getViews())
                .append("words", getWords())
                .append("type", getType())
                .append("source", getSource())
                .append("editor", getEditor())
                .append("status", getStatus())
                .append("tags", getTags())
                .append("columns", getColumns())
                .append("classify", getClassify())
                .append("isTop", getIsTop())
                .append("createtime", getCreatetime())
                .append("updatetime", getUpdatetime())
                .toString();
    }
}
