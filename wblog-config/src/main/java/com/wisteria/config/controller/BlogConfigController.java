package com.wisteria.config.controller;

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
import com.wisteria.config.domain.BlogConfig;
import com.wisteria.config.service.IBlogConfigService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 全局配置Controller
 *
 * @author 
 * @date 2025-10-03
 */
@Anonymous
@RestController
@RequestMapping("/config/blogConfig")
public class BlogConfigController extends BaseController {
    @Autowired
    private IBlogConfigService blogConfigService;

    /**
     * 查询全局配置列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('config:blogConfig:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogConfig blogConfig) {
        startPage();
        List<BlogConfig> list = blogConfigService.selectBlogConfigList(blogConfig);
        return getDataTable(list);
    }

    /**
     * 导出全局配置列表
     */
    @PreAuthorize("@ss.hasPermi('config:blogConfig:export')")
    @Log(title = "全局配置", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogConfig blogConfig) {
        List<BlogConfig> list = blogConfigService.selectBlogConfigList(blogConfig);
        ExcelUtil<BlogConfig> util = new ExcelUtil<BlogConfig>(BlogConfig.class);
        util.exportExcel(response, list, "全局配置数据");
    }

    /**
     * 获取全局配置详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('config:blogConfig:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(blogConfigService.selectBlogConfigById(id));
    }

    /**
     * 新增全局配置
     */
    @PreAuthorize("@ss.hasPermi('config:blogConfig:add')")
    @Log(title = "全局配置", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogConfig blogConfig) {
        return toAjax(blogConfigService.insertBlogConfig(blogConfig));
    }

    /**
     * 修改全局配置
     */
    @PreAuthorize("@ss.hasPermi('config:blogConfig:edit')")
    @Log(title = "全局配置", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogConfig blogConfig) {
        return toAjax(blogConfigService.updateBlogConfig(blogConfig));
    }

    /**
     * 删除全局配置
     */
    @PreAuthorize("@ss.hasPermi('config:blogConfig:remove')")
    @Log(title = "全局配置", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(blogConfigService.deleteBlogConfigByIds(ids));
    }
}
