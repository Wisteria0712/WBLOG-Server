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
import com.wisteria.cms.domain.BlogClassify;
import com.wisteria.cms.service.IBlogClassifyService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 分类管理Controller
 *
 * @author 
 * @date 2025-09-15
 */
@Anonymous
@RestController
@RequestMapping("/cms/blogClassify")
public class BlogClassifyController extends BaseController {
    @Autowired
    private IBlogClassifyService blogClassifyService;

    /**
     * 查询分类管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogClassify:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogClassify blogClassify) {
        startPage();
        List<BlogClassify> list = blogClassifyService.selectBlogClassifyList(blogClassify);
        return getDataTable(list);
    }

    /**
     * 导出分类管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogClassify:export')")
    @Log(title = "分类管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogClassify blogClassify) {
        List<BlogClassify> list = blogClassifyService.selectBlogClassifyList(blogClassify);
        ExcelUtil<BlogClassify> util = new ExcelUtil<BlogClassify>(BlogClassify.class);
        util.exportExcel(response, list, "分类管理数据");
    }

    /**
     * 获取分类管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogClassify:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id) {
        return success(blogClassifyService.selectBlogClassifyById(id));
    }

    /**
     * 新增分类管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogClassify:add')")
    @Log(title = "分类管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogClassify blogClassify) {
        return toAjax(blogClassifyService.insertBlogClassify(blogClassify));
    }

    /**
     * 修改分类管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogClassify:edit')")
    @Log(title = "分类管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogClassify blogClassify) {
        return toAjax(blogClassifyService.updateBlogClassify(blogClassify));
    }

    /**
     * 删除分类管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogClassify:remove')")
    @Log(title = "分类管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids) {
        return toAjax(blogClassifyService.deleteBlogClassifyByIds(ids));
    }
}
