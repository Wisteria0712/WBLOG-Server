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
import com.wisteria.cms.domain.BlogColumn;
import com.wisteria.cms.service.IBlogColumnService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 专栏管理Controller
 *
 * @author 
 * @date 2025-09-15
 */
@Anonymous
@RestController
@RequestMapping("/cms/blogColumn")
public class BlogColumnController extends BaseController {
    @Autowired
    private IBlogColumnService blogColumnService;

    /**
     * 查询专栏管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogColumn:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogColumn blogColumn) {
        startPage();
        List<BlogColumn> list = blogColumnService.selectBlogColumnList(blogColumn);
        return getDataTable(list);
    }

    /**
     * 导出专栏管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogColumn:export')")
    @Log(title = "专栏管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogColumn blogColumn) {
        List<BlogColumn> list = blogColumnService.selectBlogColumnList(blogColumn);
        ExcelUtil<BlogColumn> util = new ExcelUtil<BlogColumn>(BlogColumn.class);
        util.exportExcel(response, list, "专栏管理数据");
    }

    /**
     * 获取专栏管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogColumn:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id) {
        return success(blogColumnService.selectBlogColumnById(id));
    }

    /**
     * 新增专栏管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogColumn:add')")
    @Log(title = "专栏管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogColumn blogColumn) {
        return toAjax(blogColumnService.insertBlogColumn(blogColumn));
    }

    /**
     * 修改专栏管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogColumn:edit')")
    @Log(title = "专栏管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogColumn blogColumn) {
        return toAjax(blogColumnService.updateBlogColumn(blogColumn));
    }

    /**
     * 删除专栏管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogColumn:remove')")
    @Log(title = "专栏管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids) {
        return toAjax(blogColumnService.deleteBlogColumnByIds(ids));
    }
}
