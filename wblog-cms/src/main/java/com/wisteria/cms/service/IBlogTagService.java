package com.wisteria.cms.service;

import java.util.List;
import com.wisteria.cms.domain.BlogTag;

/**
 * 标签管理Service接口
 * 
 * @author 
 * @date 2025-09-15
 */
public interface IBlogTagService 
{
    /**
     * 查询标签管理
     * 
     * @param id 标签管理主键
     * @return 标签管理
     */
    public BlogTag selectBlogTagById(String id);

    /**
     * 查询标签管理列表
     * 
     * @param blogTag 标签管理
     * @return 标签管理集合
     */
    public List<BlogTag> selectBlogTagList(BlogTag blogTag);

    /**
     * 新增标签管理
     * 
     * @param blogTag 标签管理
     * @return 结果
     */
    public int insertBlogTag(BlogTag blogTag);

    /**
     * 修改标签管理
     * 
     * @param blogTag 标签管理
     * @return 结果
     */
    public int updateBlogTag(BlogTag blogTag);

    /**
     * 批量删除标签管理
     * 
     * @param ids 需要删除的标签管理主键集合
     * @return 结果
     */
    public int deleteBlogTagByIds(String[] ids);

    /**
     * 删除标签管理信息
     * 
     * @param id 标签管理主键
     * @return 结果
     */
    public int deleteBlogTagById(String id);
}
