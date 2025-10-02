package com.wisteria.cms.mapper;

import java.util.List;
import com.wisteria.cms.domain.BlogAnnouncement;

/**
 * 公告管理Mapper接口
 * 
 * @author 
 * @date 2025-10-02
 */
public interface BlogAnnouncementMapper 
{
    /**
     * 查询公告管理
     * 
     * @param id 公告管理主键
     * @return 公告管理
     */
    public BlogAnnouncement selectBlogAnnouncementById(Long id);

    /**
     * 查询公告管理列表
     * 
     * @param blogAnnouncement 公告管理
     * @return 公告管理集合
     */
    public List<BlogAnnouncement> selectBlogAnnouncementList(BlogAnnouncement blogAnnouncement);

    /**
     * 新增公告管理
     * 
     * @param blogAnnouncement 公告管理
     * @return 结果
     */
    public int insertBlogAnnouncement(BlogAnnouncement blogAnnouncement);

    /**
     * 修改公告管理
     * 
     * @param blogAnnouncement 公告管理
     * @return 结果
     */
    public int updateBlogAnnouncement(BlogAnnouncement blogAnnouncement);

    /**
     * 删除公告管理
     * 
     * @param id 公告管理主键
     * @return 结果
     */
    public int deleteBlogAnnouncementById(Long id);

    /**
     * 批量删除公告管理
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteBlogAnnouncementByIds(Long[] ids);
}
