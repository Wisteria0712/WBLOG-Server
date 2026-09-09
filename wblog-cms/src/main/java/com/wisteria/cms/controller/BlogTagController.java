package com.wisteria.cms.controller;

import com.wisteria.cms.domain.BlogTag;
import com.wisteria.cms.service.IBlogTagService;
import com.wisteria.common.annotation.Anonymous;
import com.wisteria.common.annotation.Log;
import com.wisteria.common.core.controller.BaseController;
import com.wisteria.common.core.domain.AjaxResult;
import com.wisteria.common.core.page.TableDataInfo;
import com.wisteria.common.enums.BusinessType;
import com.wisteria.common.utils.poi.ExcelUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 标签管理Controller
 *
 * @author
 * @date 2025-09-15
 */
@Anonymous
@RestController
@RequestMapping("/cms/blogTags")
public class BlogTagController extends BaseController {
    @Autowired
    private IBlogTagService blogTagService;

    /**
     * 查询标签管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogTags:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogTag blogTag) {
        startPage();
        List<BlogTag> list = blogTagService.selectBlogTagList(blogTag);
        return getDataTable(list);
    }

    /**
     * 导出标签管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogTags:export')")
    @Log(title = "标签管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogTag blogTag) {
        List<BlogTag> list = blogTagService.selectBlogTagList(blogTag);
        ExcelUtil<BlogTag> util = new ExcelUtil<BlogTag>(BlogTag.class);
        util.exportExcel(response, list, "标签管理数据");
    }

    /**
     * 获取标签管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogTags:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id) {
        return success(blogTagService.selectBlogTagById(id));
    }

    /**
     * 新增标签管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogTags:add')")
    @Log(title = "标签管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogTag blogTag) {
        return toAjax(blogTagService.insertBlogTag(blogTag));
    }

    /**
     * 修改标签管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogTags:edit')")
    @Log(title = "标签管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogTag blogTag) {
        return toAjax(blogTagService.updateBlogTag(blogTag));
    }

    /**
     * 删除标签管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogTags:remove')")
    @Log(title = "标签管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids) {
        return toAjax(blogTagService.deleteBlogTagByIds(ids));
    }
}
