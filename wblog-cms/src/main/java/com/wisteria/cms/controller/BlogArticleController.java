package com.wisteria.cms.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.wisteria.common.annotation.Log;
import com.wisteria.common.core.controller.BaseController;
import com.wisteria.common.core.domain.AjaxResult;
import com.wisteria.common.enums.BusinessType;
import com.wisteria.cms.domain.BlogArticle;
import com.wisteria.cms.service.IBlogArticleService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 文章管理Controller
 * 
 * @author 
 * @date 2025-09-17
 */
@RestController
@RequestMapping("/cms/blogArticle")
public class BlogArticleController extends BaseController
{
    @Autowired
    private IBlogArticleService blogArticleService;

    /**
     * 查询文章管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogArticle blogArticle)
    {
        startPage();
        List<BlogArticle> list = blogArticleService.selectBlogArticleList(blogArticle);
        return getDataTable(list);
    }

    /**
     * 导出文章管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:export')")
    @Log(title = "文章管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogArticle blogArticle)
    {
        List<BlogArticle> list = blogArticleService.selectBlogArticleList(blogArticle);
        ExcelUtil<BlogArticle> util = new ExcelUtil<BlogArticle>(BlogArticle.class);
        util.exportExcel(response, list, "文章管理数据");
    }

    /**
     * 获取文章管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id)
    {
        return success(blogArticleService.selectBlogArticleById(id));
    }

    /**
     * 新增文章管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:add')")
    @Log(title = "文章管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogArticle blogArticle)
    {
        // 添加调试日志，确保能看到接收到的数据
        System.out.println("接收到新增文章请求:");
        System.out.println("标题: " + blogArticle.getTitle());
        System.out.println("编辑器类型: " + blogArticle.getEditor());
        System.out.println("content字段长度: " + (blogArticle.getContent() != null ? blogArticle.getContent().length() : "null"));
        System.out.println("contentMarkdown字段长度: " + (blogArticle.getContentMarkdown() != null ? blogArticle.getContentMarkdown().length() : "null"));
        System.out.println("content前100字符: " + (blogArticle.getContent() != null ? blogArticle.getContent().substring(0, Math.min(100, blogArticle.getContent().length())) : "null"));
        System.out.println("contentMarkdown前100字符: " + (blogArticle.getContentMarkdown() != null ? blogArticle.getContentMarkdown().substring(0, Math.min(100, blogArticle.getContentMarkdown().length())) : "null"));
        
        return toAjax(blogArticleService.insertBlogArticle(blogArticle));
    }

    /**
     * 修改文章管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:edit')")
    @Log(title = "文章管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogArticle blogArticle)
    {
        // 添加调试日志，确保能看到接收到的数据
        System.out.println("接收到修改文章请求:");
        System.out.println("文章ID: " + blogArticle.getId());
        System.out.println("标题: " + blogArticle.getTitle());
        System.out.println("编辑器类型: " + blogArticle.getEditor());
        System.out.println("content字段长度: " + (blogArticle.getContent() != null ? blogArticle.getContent().length() : "null"));
        System.out.println("contentMarkdown字段长度: " + (blogArticle.getContentMarkdown() != null ? blogArticle.getContentMarkdown().length() : "null"));
        System.out.println("content前100字符: " + (blogArticle.getContent() != null ? blogArticle.getContent().substring(0, Math.min(100, blogArticle.getContent().length())) : "null"));
        System.out.println("contentMarkdown前100字符: " + (blogArticle.getContentMarkdown() != null ? blogArticle.getContentMarkdown().substring(0, Math.min(100, blogArticle.getContentMarkdown().length())) : "null"));
        
        return toAjax(blogArticleService.updateBlogArticle(blogArticle));
    }

    /**
     * 删除文章管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:remove')")
    @Log(title = "文章管理", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids)
    {
        return toAjax(blogArticleService.deleteBlogArticleByIds(ids));
    }
}
