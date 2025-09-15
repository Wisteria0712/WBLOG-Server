package com.wisteria.cms.service;

import java.util.List;
import com.wisteria.cms.domain.BlogColumn;

/**
 * 专栏管理Service接口
 * 
 * @author 
 * @date 2025-09-15
 */
public interface IBlogColumnService 
{
    /**
     * 查询专栏管理
     * 
     * @param id 专栏管理主键
     * @return 专栏管理
     */
    public BlogColumn selectBlogColumnById(String id);

    /**
     * 查询专栏管理列表
     * 
     * @param blogColumn 专栏管理
     * @return 专栏管理集合
     */
    public List<BlogColumn> selectBlogColumnList(BlogColumn blogColumn);

    /**
     * 新增专栏管理
     * 
     * @param blogColumn 专栏管理
     * @return 结果
     */
    public int insertBlogColumn(BlogColumn blogColumn);

    /**
     * 修改专栏管理
     * 
     * @param blogColumn 专栏管理
     * @return 结果
     */
    public int updateBlogColumn(BlogColumn blogColumn);

    /**
     * 批量删除专栏管理
     * 
     * @param ids 需要删除的专栏管理主键集合
     * @return 结果
     */
    public int deleteBlogColumnByIds(String[] ids);

    /**
     * 删除专栏管理信息
     * 
     * @param id 专栏管理主键
     * @return 结果
     */
    public int deleteBlogColumnById(String id);
}
