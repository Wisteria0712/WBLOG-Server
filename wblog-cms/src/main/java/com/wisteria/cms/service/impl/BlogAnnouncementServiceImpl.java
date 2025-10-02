package com.wisteria.cms.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.cms.mapper.BlogAnnouncementMapper;
import com.wisteria.cms.domain.BlogAnnouncement;
import com.wisteria.cms.service.IBlogAnnouncementService;

/**
 * 公告管理Service业务层处理
 * 
 * @author 
 * @date 2025-10-02
 */
@Service
public class BlogAnnouncementServiceImpl implements IBlogAnnouncementService 
{
    @Autowired
    private BlogAnnouncementMapper blogAnnouncementMapper;

    /**
     * 查询公告管理
     * 
     * @param id 公告管理主键
     * @return 公告管理
     */
    @Override
    public BlogAnnouncement selectBlogAnnouncementById(Long id)
    {
        return blogAnnouncementMapper.selectBlogAnnouncementById(id);
    }

    /**
     * 查询公告管理列表
     * 
     * @param blogAnnouncement 公告管理
     * @return 公告管理
     */
    @Override
    public List<BlogAnnouncement> selectBlogAnnouncementList(BlogAnnouncement blogAnnouncement)
    {
        return blogAnnouncementMapper.selectBlogAnnouncementList(blogAnnouncement);
    }

    /**
     * 新增公告管理
     * 
     * @param blogAnnouncement 公告管理
     * @return 结果
     */
    @Override
    public int insertBlogAnnouncement(BlogAnnouncement blogAnnouncement)
    {
        return blogAnnouncementMapper.insertBlogAnnouncement(blogAnnouncement);
    }

    /**
     * 修改公告管理
     * 
     * @param blogAnnouncement 公告管理
     * @return 结果
     */
    @Override
    public int updateBlogAnnouncement(BlogAnnouncement blogAnnouncement)
    {
        return blogAnnouncementMapper.updateBlogAnnouncement(blogAnnouncement);
    }

    /**
     * 批量删除公告管理
     * 
     * @param ids 需要删除的公告管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogAnnouncementByIds(Long[] ids)
    {
        return blogAnnouncementMapper.deleteBlogAnnouncementByIds(ids);
    }

    /**
     * 删除公告管理信息
     * 
     * @param id 公告管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogAnnouncementById(Long id)
    {
        return blogAnnouncementMapper.deleteBlogAnnouncementById(id);
    }
}
