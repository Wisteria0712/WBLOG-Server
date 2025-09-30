package com.wisteria.cms.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.wisteria.common.annotation.Anonymous;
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
import com.wisteria.cms.domain.BlogFriendLinks;
import com.wisteria.cms.service.IBlogFriendLinksService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 友链管理Controller
 *
 * @author 
 * @date 2025-09-16
 */
@Anonymous
@RestController
@RequestMapping("/cms/blogFriendLinks")
public class BlogFriendLinksController extends BaseController {
    @Autowired
    private IBlogFriendLinksService blogFriendLinksService;

    /**
     * 查询友链管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogFriendLinks:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogFriendLinks blogFriendLinks) {
        startPage();
        List<BlogFriendLinks> list = blogFriendLinksService.selectBlogFriendLinksList(blogFriendLinks);
        return getDataTable(list);
    }

    /**
     * 导出友链管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogFriendLinks:export')")
    @Log(title = "友链管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogFriendLinks blogFriendLinks) {
        List<BlogFriendLinks> list = blogFriendLinksService.selectBlogFriendLinksList(blogFriendLinks);
        ExcelUtil<BlogFriendLinks> util = new ExcelUtil<BlogFriendLinks>(BlogFriendLinks.class);
        util.exportExcel(response, list, "友链管理数据");
    }

    /**
     * 获取友链管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogFriendLinks:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id) {
        return success(blogFriendLinksService.selectBlogFriendLinksById(id));
    }

    /**
     * 新增友链管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogFriendLinks:add')")
    @Log(title = "友链管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogFriendLinks blogFriendLinks) {
        return toAjax(blogFriendLinksService.insertBlogFriendLinks(blogFriendLinks));
    }

    /**
     * 修改友链管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogFriendLinks:edit')")
    @Log(title = "友链管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogFriendLinks blogFriendLinks) {
        return toAjax(blogFriendLinksService.updateBlogFriendLinks(blogFriendLinks));
    }

    /**
     * 删除友链管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogFriendLinks:remove')")
    @Log(title = "友链管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids) {
        return toAjax(blogFriendLinksService.deleteBlogFriendLinksByIds(ids));
    }
}
