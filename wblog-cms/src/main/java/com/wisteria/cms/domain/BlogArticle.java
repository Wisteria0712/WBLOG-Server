package com.wisteria.cms.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.wisteria.common.annotation.Excel;
import com.wisteria.common.core.domain.BaseEntity;

/**
 * 文章管理对象 blog_article
 *
 * @author 
 * @date 2025-09-26
 */
public class BlogArticle extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 文章唯一标识符，主键自增
     */
    private Long id;

    /**
     * 文章标题
     */
    @Excel(name = "文章标题")
    private String title;

    /**
     * 文章副标题，可选
     */
    @Excel(name = "文章副标题，可选")
    private String subtitle;

    /**
     * 文章简介，支持长文本
     */
    @Excel(name = "文章简介，支持长文本")
    private String introduce;

    /**
     * 封面图类型: 0-上传文件, 1-外部链接
     */
    @Excel(name = "封面图类型: 0-上传文件, 1-外部链接")
    private String imgType;

    /**
     * 本地上传的封面图片路径
     */
    @Excel(name = "本地上传的封面图片路径")
    private String img;

    /**
     * 封面图外部链接
     */
    @Excel(name = "封面图外部链接")
    private String imgLink;

    /**
     * 文章正文内容（HTML格式）
     */
    @Excel(name = "文章正文内容", readConverterExp = "H=TML格式")
    private String content;

    /**
     * 文章正文内容（Markdown格式）
     */
    @Excel(name = "文章正文内容", readConverterExp = "M=arkdown格式")
    private String contentMarkdown;

    /**
     * 文章阅读量
     */
    @Excel(name = "文章阅读量")
    private String views;

    /**
     * 文章字数统计（自动计算）
     */
    @Excel(name = "文章字数统计", readConverterExp = "自=动计算")
    private String words;

    /**
     * 文章类型: 0-原创, 1-转载
     */
    @Excel(name = "文章类型: 0-原创, 1-转载")
    private String type;

    /**
     * 转载源地址（当type=1时有效）
     */
    @Excel(name = "转载源地址", readConverterExp = "当=type=1时有效")
    private String source;

    /**
     * 使用的编辑器名称（Markdown/富文本）
     */
    @Excel(name = "使用的编辑器名称", readConverterExp = "M=arkdown/富文本")
    private String editor;

    /**
     * 文章状态: 0-已发布, 1-未发布
     */
    @Excel(name = "文章状态: 0-已发布, 1-未发布")
    private String status;

    /**
     * 文章关联标签（逗号分隔）
     */
    @Excel(name = "文章关联标签", readConverterExp = "逗=号分隔")
    private String tags;

    /**
     * 关联专栏（逗号分隔column_id列表）
     */
    @Excel(name = "关联专栏", readConverterExp = "逗=号分隔column_id列表")
    private String columnsList;

    /**
     * 文章关联分类
     */
    @Excel(name = "文章关联分类")
    private String classify;

    /**
     * 是否推荐: 0-否, 1-是
     */
    @Excel(name = "是否推荐: 0-否, 1-是")
    private String isTop;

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

    public void setImgType(String imgType) {
        this.imgType = imgType;
    }

    public String getImgType() {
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

    public void setType(String type) {
        this.type = type;
    }

    public String getType() {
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

    public void setStatus(String status) {
        this.status = status;
    }

    public String getStatus() {
        return status;
    }

    public void setTags(String tags) {
        this.tags = tags;
    }

    public String getTags() {
        return tags;
    }

    public void setColumnsList(String columnsList) {
        this.columnsList = columnsList;
    }

    public String getColumnsList() {
        return columnsList;
    }

    public void setClassify(String classify) {
        this.classify = classify;
    }

    public String getClassify() {
        return classify;
    }

    public void setIsTop(String isTop) {
        this.isTop = isTop;
    }

    public String getIsTop() {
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
                .append("columnsList", getColumnsList())
                .append("classify", getClassify())
                .append("isTop", getIsTop())
                .append("createtime", getCreatetime())
                .append("updatetime", getUpdatetime())
                .toString();
    }
}
