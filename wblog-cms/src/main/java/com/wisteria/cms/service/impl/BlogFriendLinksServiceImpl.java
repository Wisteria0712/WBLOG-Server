package com.wisteria.cms.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.cms.mapper.BlogFriendLinksMapper;
import com.wisteria.cms.domain.BlogFriendLinks;
import com.wisteria.cms.service.IBlogFriendLinksService;

/**
 * 友链管理Service业务层处理
 * 
 * @author 
 * @date 2025-09-16
 */
@Service
public class BlogFriendLinksServiceImpl implements IBlogFriendLinksService 
{
    @Autowired
    private BlogFriendLinksMapper blogFriendLinksMapper;

    /**
     * 查询友链管理
     * 
     * @param id 友链管理主键
     * @return 友链管理
     */
    @Override
    public BlogFriendLinks selectBlogFriendLinksById(String id)
    {
        return blogFriendLinksMapper.selectBlogFriendLinksById(id);
    }

    /**
     * 查询友链管理列表
     * 
     * @param blogFriendLinks 友链管理
     * @return 友链管理
     */
    @Override
    public List<BlogFriendLinks> selectBlogFriendLinksList(BlogFriendLinks blogFriendLinks)
    {
        return blogFriendLinksMapper.selectBlogFriendLinksList(blogFriendLinks);
    }

    /**
     * 新增友链管理
     * 
     * @param blogFriendLinks 友链管理
     * @return 结果
     */
    @Override
    public int insertBlogFriendLinks(BlogFriendLinks blogFriendLinks)
    {
        return blogFriendLinksMapper.insertBlogFriendLinks(blogFriendLinks);
    }

    /**
     * 修改友链管理
     * 
     * @param blogFriendLinks 友链管理
     * @return 结果
     */
    @Override
    public int updateBlogFriendLinks(BlogFriendLinks blogFriendLinks)
    {
        return blogFriendLinksMapper.updateBlogFriendLinks(blogFriendLinks);
    }

    /**
     * 批量删除友链管理
     * 
     * @param ids 需要删除的友链管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogFriendLinksByIds(String[] ids)
    {
        return blogFriendLinksMapper.deleteBlogFriendLinksByIds(ids);
    }

    /**
     * 删除友链管理信息
     * 
     * @param id 友链管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogFriendLinksById(String id)
    {
        return blogFriendLinksMapper.deleteBlogFriendLinksById(id);
    }
}
