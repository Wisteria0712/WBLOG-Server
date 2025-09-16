package com.wisteria.cms.service;

import java.util.List;
import com.wisteria.cms.domain.BlogFriendLinks;

/**
 * 友链管理Service接口
 * 
 * @author 
 * @date 2025-09-16
 */
public interface IBlogFriendLinksService 
{
    /**
     * 查询友链管理
     * 
     * @param id 友链管理主键
     * @return 友链管理
     */
    public BlogFriendLinks selectBlogFriendLinksById(String id);

    /**
     * 查询友链管理列表
     * 
     * @param blogFriendLinks 友链管理
     * @return 友链管理集合
     */
    public List<BlogFriendLinks> selectBlogFriendLinksList(BlogFriendLinks blogFriendLinks);

    /**
     * 新增友链管理
     * 
     * @param blogFriendLinks 友链管理
     * @return 结果
     */
    public int insertBlogFriendLinks(BlogFriendLinks blogFriendLinks);

    /**
     * 修改友链管理
     * 
     * @param blogFriendLinks 友链管理
     * @return 结果
     */
    public int updateBlogFriendLinks(BlogFriendLinks blogFriendLinks);

    /**
     * 批量删除友链管理
     * 
     * @param ids 需要删除的友链管理主键集合
     * @return 结果
     */
    public int deleteBlogFriendLinksByIds(String[] ids);

    /**
     * 删除友链管理信息
     * 
     * @param id 友链管理主键
     * @return 结果
     */
    public int deleteBlogFriendLinksById(String id);
}
