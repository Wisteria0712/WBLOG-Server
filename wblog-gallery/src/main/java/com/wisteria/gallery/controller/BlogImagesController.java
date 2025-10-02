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
import com.wisteria.gallery.domain.BlogImages;
import com.wisteria.gallery.service.IBlogImagesService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 图片管理Controller
 *
 * @author 
 * @date 2025-10-02
 */
@Anonymous
@RestController
@RequestMapping("/gallery/blogGalleryImages")
public class BlogImagesController extends BaseController {
    @Autowired
    private IBlogImagesService blogImagesService;

    /**
     * 查询图片管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('gallery:blogGalleryImages:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogImages blogImages) {
        startPage();
        List<BlogImages> list = blogImagesService.selectBlogImagesList(blogImages);
        return getDataTable(list);
    }

    /**
     * 导出图片管理列表
     */
    @PreAuthorize("@ss.hasPermi('gallery:blogGalleryImages:export')")
    @Log(title = "图片管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogImages blogImages) {
        List<BlogImages> list = blogImagesService.selectBlogImagesList(blogImages);
        ExcelUtil<BlogImages> util = new ExcelUtil<BlogImages>(BlogImages.class);
        util.exportExcel(response, list, "图片管理数据");
    }

    /**
     * 获取图片管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('gallery:blogGalleryImages:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(blogImagesService.selectBlogImagesById(id));
    }

    /**
     * 新增图片管理
     */
    @PreAuthorize("@ss.hasPermi('gallery:blogGalleryImages:add')")
    @Log(title = "图片管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogImages blogImages) {
        return toAjax(blogImagesService.insertBlogImages(blogImages));
    }

    /**
     * 修改图片管理
     */
    @PreAuthorize("@ss.hasPermi('gallery:blogGalleryImages:edit')")
    @Log(title = "图片管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogImages blogImages) {
        return toAjax(blogImagesService.updateBlogImages(blogImages));
    }

    /**
     * 删除图片管理
     */
    @PreAuthorize("@ss.hasPermi('gallery:blogGalleryImages:remove')")
    @Log(title = "图片管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(blogImagesService.deleteBlogImagesByIds(ids));
    }
}
