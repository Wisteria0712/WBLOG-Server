package com.wisteria.cms.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.cms.mapper.BlogClassifyMapper;
import com.wisteria.cms.domain.BlogClassify;
import com.wisteria.cms.service.IBlogClassifyService;

/**
 * 分类管理Service业务层处理
 * 
 * @author 
 * @date 2025-09-15
 */
@Service
public class BlogClassifyServiceImpl implements IBlogClassifyService 
{
    @Autowired
    private BlogClassifyMapper blogClassifyMapper;

    /**
     * 查询分类管理
     * 
     * @param id 分类管理主键
     * @return 分类管理
     */
    @Override
    public BlogClassify selectBlogClassifyById(String id)
    {
        return blogClassifyMapper.selectBlogClassifyById(id);
    }

    /**
     * 查询分类管理列表
     * 
     * @param blogClassify 分类管理
     * @return 分类管理
     */
    @Override
    public List<BlogClassify> selectBlogClassifyList(BlogClassify blogClassify)
    {
        return blogClassifyMapper.selectBlogClassifyList(blogClassify);
    }

    /**
     * 新增分类管理
     * 
     * @param blogClassify 分类管理
     * @return 结果
     */
    @Override
    public int insertBlogClassify(BlogClassify blogClassify)
    {
        return blogClassifyMapper.insertBlogClassify(blogClassify);
    }

    /**
     * 修改分类管理
     * 
     * @param blogClassify 分类管理
     * @return 结果
     */
    @Override
    public int updateBlogClassify(BlogClassify blogClassify)
    {
        return blogClassifyMapper.updateBlogClassify(blogClassify);
    }

    /**
     * 批量删除分类管理
     * 
     * @param ids 需要删除的分类管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogClassifyByIds(String[] ids)
    {
        return blogClassifyMapper.deleteBlogClassifyByIds(ids);
    }

    /**
     * 删除分类管理信息
     * 
     * @param id 分类管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogClassifyById(String id)
    {
        return blogClassifyMapper.deleteBlogClassifyById(id);
    }
}
