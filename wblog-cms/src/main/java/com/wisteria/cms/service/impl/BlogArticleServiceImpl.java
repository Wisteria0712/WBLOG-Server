package com.wisteria.cms.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.cms.mapper.BlogArticleMapper;
import com.wisteria.cms.domain.BlogArticle;
import com.wisteria.cms.service.IBlogArticleService;

/**
 * 文章管理Service业务层处理
 *
 * @author 
 * @date 2025-09-26
 */
@Service
public class BlogArticleServiceImpl implements IBlogArticleService {
    @Autowired
    private BlogArticleMapper blogArticleMapper;

    /**
     * 查询文章管理
     *
     * @param id 文章管理主键
     * @return 文章管理
     */
    @Override
    public BlogArticle selectBlogArticleById(Long id) {
        //更新阅读量
        //先获取该文章对象
        BlogArticle blogArticle = blogArticleMapper.selectBlogArticleById(id);
        //阅读量增加
        blogArticle.setViews(String.valueOf(Integer.parseInt(blogArticle.getViews()) + 1));
        //插入数据库
        blogArticleMapper.updateBlogArticle(blogArticle);
        return blogArticleMapper.selectBlogArticleById(id);
    }

    /**
     * 查询文章管理列表
     *
     * @param blogArticle 文章管理
     * @return 文章管理
     */
    @Override
    public List<BlogArticle> selectBlogArticleList(BlogArticle blogArticle) {
        return blogArticleMapper.selectBlogArticleList(blogArticle);
    }

    /**
     * 新增文章管理
     *
     * @param blogArticle 文章管理
     * @return 结果
     */
    @Override
    public int insertBlogArticle(BlogArticle blogArticle) {
        return blogArticleMapper.insertBlogArticle(blogArticle);
    }

    /**
     * 修改文章管理
     *
     * @param blogArticle 文章管理
     * @return 结果
     */
    @Override
    public int updateBlogArticle(BlogArticle blogArticle) {
        return blogArticleMapper.updateBlogArticle(blogArticle);
    }

    /**
     * 批量删除文章管理
     *
     * @param ids 需要删除的文章管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogArticleByIds(Long[] ids) {
        return blogArticleMapper.deleteBlogArticleByIds(ids);
    }

    /**
     * 删除文章管理信息
     *
     * @param id 文章管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogArticleById(Long id) {
        return blogArticleMapper.deleteBlogArticleById(id);
    }

    /**
     * 获取文章总字数
     *
     * @return 文章总字数
     */
    @Override
    public String getTotalWords() {
        return String.valueOf(blogArticleMapper.getTotalWords());
    }

    /**
     * 获取文章总阅读量
     *
     * @return 文章总阅读量
     */
    @Override
    public String getTotalReading() {
        return String.valueOf(blogArticleMapper.getTotalReading());
    }
}
