package com.wisteria.guestbook.controller;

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
import com.wisteria.guestbook.domain.BlogGuestbook;
import com.wisteria.guestbook.service.IBlogGuestbookService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 留言管理Controller
 *
 * @author 
 * @date 2025-10-02
 */
@Anonymous
@RestController
@RequestMapping("/guestbook/blogGuestbook")
public class BlogGuestbookController extends BaseController {
    @Autowired
    private IBlogGuestbookService blogGuestbookService;

    /**
     * 查询留言管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('guestbook:blogGuestbook:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogGuestbook blogGuestbook) {
        startPage();
        List<BlogGuestbook> list = blogGuestbookService.selectBlogGuestbookList(blogGuestbook);
        return getDataTable(list);
    }

    /**
     * 导出留言管理列表
     */
    @PreAuthorize("@ss.hasPermi('guestbook:blogGuestbook:export')")
    @Log(title = "留言管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogGuestbook blogGuestbook) {
        List<BlogGuestbook> list = blogGuestbookService.selectBlogGuestbookList(blogGuestbook);
        ExcelUtil<BlogGuestbook> util = new ExcelUtil<BlogGuestbook>(BlogGuestbook.class);
        util.exportExcel(response, list, "留言管理数据");
    }

    /**
     * 获取留言管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('guestbook:blogGuestbook:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(blogGuestbookService.selectBlogGuestbookById(id));
    }

    /**
     * 新增留言管理
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('guestbook:blogGuestbook:add')")
    @Log(title = "留言管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogGuestbook blogGuestbook) {
        return toAjax(blogGuestbookService.insertBlogGuestbook(blogGuestbook));
    }

    /**
     * 修改留言管理
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('guestbook:blogGuestbook:edit')")
    @Log(title = "留言管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogGuestbook blogGuestbook) {
        return toAjax(blogGuestbookService.updateBlogGuestbook(blogGuestbook));
    }

    /**
     * 删除留言管理
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('guestbook:blogGuestbook:remove')")
    @Log(title = "留言管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(blogGuestbookService.deleteBlogGuestbookByIds(ids));
    }

    /**
     * 获得留言数
     */
    @GetMapping("/getTotalGuestbookCount")
    public AjaxResult getTotalGuestbookCount() {
        return success(blogGuestbookService.getTotalGuestbookCount());
    }
}
