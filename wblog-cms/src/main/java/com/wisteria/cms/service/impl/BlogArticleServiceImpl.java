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
 * @date 2025-09-17
 */
@Service
public class BlogArticleServiceImpl implements IBlogArticleService 
{
    @Autowired
    private BlogArticleMapper blogArticleMapper;

    /**
     * 查询文章管理
     * 
     * @param id 文章管理主键
     * @return 文章管理
     */
    @Override
    public BlogArticle selectBlogArticleById(String id)
    {
        return blogArticleMapper.selectBlogArticleById(id);
    }

    /**
     * 查询文章管理列表
     * 
     * @param blogArticle 文章管理
     * @return 文章管理
     */
    @Override
    public List<BlogArticle> selectBlogArticleList(BlogArticle blogArticle)
    {
        return blogArticleMapper.selectBlogArticleList(blogArticle);
    }

    /**
     * 新增文章管理
     * 
     * @param blogArticle 文章管理
     * @return 结果
     */
    @Override
    public int insertBlogArticle(BlogArticle blogArticle)
    {
        return blogArticleMapper.insertBlogArticle(blogArticle);
    }

    /**
     * 修改文章管理
     * 
     * @param blogArticle 文章管理
     * @return 结果
     */
    @Override
    public int updateBlogArticle(BlogArticle blogArticle)
    {
        return blogArticleMapper.updateBlogArticle(blogArticle);
    }

    /**
     * 批量删除文章管理
     * 
     * @param ids 需要删除的文章管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogArticleByIds(String[] ids)
    {
        return blogArticleMapper.deleteBlogArticleByIds(ids);
    }

    /**
     * 删除文章管理信息
     * 
     * @param id 文章管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogArticleById(String id)
    {
        return blogArticleMapper.deleteBlogArticleById(id);
    }
}
