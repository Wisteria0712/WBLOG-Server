package com.wisteria.gallery.controller;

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
import com.wisteria.gallery.domain.BlogAlbum;
import com.wisteria.gallery.service.IBlogAlbumService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 博客相册Controller
 *
 * @author 
 * @date 2025-10-02
 */
@Anonymous
@RestController
@RequestMapping("/gallery/blogGalleryAlbum")
public class BlogAlbumController extends BaseController {
    @Autowired
    private IBlogAlbumService blogAlbumService;

    /**
     * 查询博客相册列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('gallery:blogGalleryAlbum:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogAlbum blogAlbum) {
        startPage();
        List<BlogAlbum> list = blogAlbumService.selectBlogAlbumList(blogAlbum);
        return getDataTable(list);
    }

    /**
     * 导出博客相册列表
     */
    @PreAuthorize("@ss.hasPermi('gallery:blogGalleryAlbum:export')")
    @Log(title = "博客相册", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogAlbum blogAlbum) {
        List<BlogAlbum> list = blogAlbumService.selectBlogAlbumList(blogAlbum);
        ExcelUtil<BlogAlbum> util = new ExcelUtil<BlogAlbum>(BlogAlbum.class);
        util.exportExcel(response, list, "博客相册数据");
    }

    /**
     * 获取博客相册详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('gallery:blogGalleryAlbum:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(blogAlbumService.selectBlogAlbumById(id));
    }

    /**
     * 新增博客相册
     */
    @PreAuthorize("@ss.hasPermi('gallery:blogGalleryAlbum:add')")
    @Log(title = "博客相册", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogAlbum blogAlbum) {
        return toAjax(blogAlbumService.insertBlogAlbum(blogAlbum));
    }

    /**
     * 修改博客相册
     */
    @PreAuthorize("@ss.hasPermi('gallery:blogGalleryAlbum:edit')")
    @Log(title = "博客相册", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogAlbum blogAlbum) {
        return toAjax(blogAlbumService.updateBlogAlbum(blogAlbum));
    }

    /**
     * 删除博客相册
     */
    @PreAuthorize("@ss.hasPermi('gallery:blogGalleryAlbum:remove')")
    @Log(title = "博客相册", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(blogAlbumService.deleteBlogAlbumByIds(ids));
    }
}
