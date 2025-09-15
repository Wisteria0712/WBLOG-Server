package com.wisteria.cms.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.cms.mapper.BlogColumnMapper;
import com.wisteria.cms.domain.BlogColumn;
import com.wisteria.cms.service.IBlogColumnService;

/**
 * 专栏管理Service业务层处理
 * 
 * @author 
 * @date 2025-09-15
 */
@Service
public class BlogColumnServiceImpl implements IBlogColumnService 
{
    @Autowired
    private BlogColumnMapper blogColumnMapper;

    /**
     * 查询专栏管理
     * 
     * @param id 专栏管理主键
     * @return 专栏管理
     */
    @Override
    public BlogColumn selectBlogColumnById(String id)
    {
        return blogColumnMapper.selectBlogColumnById(id);
    }

    /**
     * 查询专栏管理列表
     * 
     * @param blogColumn 专栏管理
     * @return 专栏管理
     */
    @Override
    public List<BlogColumn> selectBlogColumnList(BlogColumn blogColumn)
    {
        return blogColumnMapper.selectBlogColumnList(blogColumn);
    }

    /**
     * 新增专栏管理
     * 
     * @param blogColumn 专栏管理
     * @return 结果
     */
    @Override
    public int insertBlogColumn(BlogColumn blogColumn)
    {
        return blogColumnMapper.insertBlogColumn(blogColumn);
    }

    /**
     * 修改专栏管理
     * 
     * @param blogColumn 专栏管理
     * @return 结果
     */
    @Override
    public int updateBlogColumn(BlogColumn blogColumn)
    {
        return blogColumnMapper.updateBlogColumn(blogColumn);
    }

    /**
     * 批量删除专栏管理
     * 
     * @param ids 需要删除的专栏管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogColumnByIds(String[] ids)
    {
        return blogColumnMapper.deleteBlogColumnByIds(ids);
    }

    /**
     * 删除专栏管理信息
     * 
     * @param id 专栏管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogColumnById(String id)
    {
        return blogColumnMapper.deleteBlogColumnById(id);
    }
}
