package com.wisteria.cms.controller;

import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.servlet.http.HttpServletResponse;

import com.wisteria.common.annotation.Anonymous;
import org.apache.commons.lang3.SerializationUtils;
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
import com.wisteria.cms.domain.BlogArticle;
import com.wisteria.cms.service.IBlogArticleService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 文章管理Controller
 *
 * @author 
 * @date 2025-09-26
 */
@Anonymous
@RestController
@RequestMapping("/cms/blogArticle")
public class BlogArticleController extends BaseController {
    @Autowired
    private IBlogArticleService blogArticleService;

    /**
     * 查询文章管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogArticle:list')")
    @GetMapping("/list")
    public TableDataInfo list(BlogArticle blogArticle) {
        startPage();
        List<BlogArticle> list = blogArticleService.selectBlogArticleList(blogArticle);
        return getDataTable(list);
    }

    /**
     * 导出文章管理列表
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:export')")
    @Log(title = "文章管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BlogArticle blogArticle) {
        List<BlogArticle> list = blogArticleService.selectBlogArticleList(blogArticle);
        ExcelUtil<BlogArticle> util = new ExcelUtil<BlogArticle>(BlogArticle.class);
        util.exportExcel(response, list, "文章管理数据");
    }

    /**
     * 获取文章管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('cms:blogArticle:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(blogArticleService.selectBlogArticleById(id));
    }

    /**
     * 新增文章管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:add')")
    @Log(title = "文章管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BlogArticle blogArticle) {
        logger.info("新增文章管理：{}", blogArticle);
        //将旧的数据复制给新的对象
        BlogArticle newBlogArticle = SerializationUtils.clone(blogArticle);
        String content = blogArticle.getContent();
        if (content != null && !content.isEmpty()) {
            CountResult countResult = countChineseAndLetters(content);
            newBlogArticle.setWords(countResult.chineseCount + countResult.letterCount + "");
        }
        logger.info("复制后的数据：{}", newBlogArticle);
        return toAjax(blogArticleService.insertBlogArticle(newBlogArticle));
    }

    /**
     * 修改文章管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:edit')")
    @Log(title = "文章管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BlogArticle blogArticle) {
        logger.info("修改文章管理：{}", blogArticle);
        BlogArticle newBlogArticle = SerializationUtils.clone(blogArticle);
        String content = blogArticle.getContent();
        if (content != null && !content.isEmpty()) {
            CountResult countResult = countChineseAndLetters(content);
            newBlogArticle.setWords(countResult.chineseCount + countResult.letterCount + "");
        }
        logger.info("修改后的数据：{}", newBlogArticle);
        return toAjax(blogArticleService.updateBlogArticle(newBlogArticle));
    }

    /**
     * 统计HTML文本中的汉字和英文字母个数
     *
     * @param html HTML文本
     * @return 包含汉字和字母个数的结果对象
     */
    public static CountResult countChineseAndLetters(String html) {
        int chineseCount = 0;
        int letterCount = 0;

        // 清除HTML标签（简单处理，复杂情况可能需要更完善的解析）
        String textWithoutTags = html.replaceAll("<[^>]+>", "");

        // 匹配汉字的正则表达式
        Pattern chinesePattern = Pattern.compile("[\u4e00-\u9fa5]");
        Matcher chineseMatcher = chinesePattern.matcher(textWithoutTags);

        // 统计汉字
        while (chineseMatcher.find()) {
            chineseCount++;
        }

        // 匹配英文字母的正则表达式（不区分大小写）
        Pattern letterPattern = Pattern.compile("[a-zA-Z]");
        Matcher letterMatcher = letterPattern.matcher(textWithoutTags);

        // 统计英文字母
        while (letterMatcher.find()) {
            letterCount++;
        }

        return new CountResult(chineseCount, letterCount);
    }

    /**
     * 存储统计结果的内部类
     */
    static class CountResult {
        int chineseCount;
        int letterCount;

        CountResult(int chineseCount, int letterCount) {
            this.chineseCount = chineseCount;
            this.letterCount = letterCount;
        }
    }

    /**
     * 删除文章管理
     */
    @PreAuthorize("@ss.hasPermi('cms:blogArticle:remove')")
    @Log(title = "文章管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(blogArticleService.deleteBlogArticleByIds(ids));
    }

    /**
     * 获得文章总字数
     */
    @GetMapping("/getTotalWords")
    public AjaxResult getTotalWords() {
        return success(blogArticleService.getTotalWords());
    }

    /**
     * 获得文章总阅读量
     */
    @GetMapping("/getTotalReading")
    public AjaxResult getTotalReading() {
        return success(blogArticleService.getTotalReading());
    }
}
