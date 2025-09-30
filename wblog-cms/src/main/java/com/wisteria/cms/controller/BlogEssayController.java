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
import com.wisteria.cms.domain.BlogEssay;
import com.wisteria.cms.service.IBlogEssayService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 随笔管理Controller
 *
 * @author 
 * @date 2025-09-15
 */
@Anonymous
@RestController
@RequestMapping("/cms/blogEssay")
public class BlogEssayController extends BaseController {
    @Autowired
    private IBlogEssayService blogEssayService;

    /**
     * 查询随笔管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogEssay:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogEssay blogEssay) {
        startPage();
        List<BlogEssay> list = blogEssayService.selectBlogEssayList(blogEssay);
        return getDataTable(list);
    }

    /**
     * 导出随笔管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogEssay:export')")
    @Log(title = "随笔管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogEssay blogEssay) {
        List<BlogEssay> list = blogEssayService.selectBlogEssayList(blogEssay);
        ExcelUtil<BlogEssay> util = new ExcelUtil<BlogEssay>(BlogEssay.class);
        util.exportExcel(response, list, "随笔管理数据");
    }

    /**
     * 获取随笔管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogEssay:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id) {
        return success(blogEssayService.selectBlogEssayById(id));
    }

    /**
     * 新增随笔管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogEssay:add')")
    @Log(title = "随笔管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogEssay blogEssay) {
        return toAjax(blogEssayService.insertBlogEssay(blogEssay));
    }

    /**
     * 修改随笔管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogEssay:edit')")
    @Log(title = "随笔管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogEssay blogEssay) {
        return toAjax(blogEssayService.updateBlogEssay(blogEssay));
    }

    /**
     * 删除随笔管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogEssay:remove')")
    @Log(title = "随笔管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids) {
        return toAjax(blogEssayService.deleteBlogEssayByIds(ids));
    }
}
