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
import com.wisteria.cms.domain.BlogAnnouncement;
import com.wisteria.cms.service.IBlogAnnouncementService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 公告管理Controller
 *
 * @author 
 * @date 2025-10-02
 */
@Anonymous
@RestController
@RequestMapping("/cms/blogAnnouncement")
public class BlogAnnouncementController extends BaseController {
    @Autowired
    private IBlogAnnouncementService blogAnnouncementService;

    /**
     * 查询公告管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogAnnouncement:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogAnnouncement blogAnnouncement) {
        startPage();
        List<BlogAnnouncement> list = blogAnnouncementService.selectBlogAnnouncementList(blogAnnouncement);
        return getDataTable(list);
    }

    /**
     * 导出公告管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogAnnouncement:export')")
    @Log(title = "公告管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogAnnouncement blogAnnouncement) {
        List<BlogAnnouncement> list = blogAnnouncementService.selectBlogAnnouncementList(blogAnnouncement);
        ExcelUtil<BlogAnnouncement> util = new ExcelUtil<BlogAnnouncement>(BlogAnnouncement.class);
        util.exportExcel(response, list, "公告管理数据");
    }

    /**
     * 获取公告管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogAnnouncement:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(blogAnnouncementService.selectBlogAnnouncementById(id));
    }

    /**
     * 新增公告管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogAnnouncement:add')")
    @Log(title = "公告管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogAnnouncement blogAnnouncement) {
        return toAjax(blogAnnouncementService.insertBlogAnnouncement(blogAnnouncement));
    }

    /**
     * 修改公告管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogAnnouncement:edit')")
    @Log(title = "公告管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogAnnouncement blogAnnouncement) {
        return toAjax(blogAnnouncementService.updateBlogAnnouncement(blogAnnouncement));
    }

    /**
     * 删除公告管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogAnnouncement:remove')")
    @Log(title = "公告管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(blogAnnouncementService.deleteBlogAnnouncementByIds(ids));
    }
}
