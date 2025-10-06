package com.wisteria.guestbook.service;

import java.util.List;

import com.wisteria.guestbook.domain.BlogGuestbook;

/**
 * 留言管理Service接口
 *
 * @author 
 * @date 2025-10-02
 */
public interface IBlogGuestbookService {
    /**
     * 查询留言管理
     *
     * @param id 留言管理主键
     * @return 留言管理
     */
    public BlogGuestbook selectBlogGuestbookById(Long id);

    /**
     * 查询留言管理列表
     *
     * @param blogGuestbook 留言管理
     * @return 留言管理集合
     */
    public List<BlogGuestbook> selectBlogGuestbookList(BlogGuestbook blogGuestbook);

    /**
     * 新增留言管理
     *
     * @param blogGuestbook 留言管理
     * @return 结果
     */
    public int insertBlogGuestbook(BlogGuestbook blogGuestbook);

    /**
     * 修改留言管理
     *
     * @param blogGuestbook 留言管理
     * @return 结果
     */
    public int updateBlogGuestbook(BlogGuestbook blogGuestbook);

    /**
     * 批量删除留言管理
     *
     * @param ids 需要删除的留言管理主键集合
     * @return 结果
     */
    public int deleteBlogGuestbookByIds(Long[] ids);

    /**
     * 删除留言管理信息
     *
     * @param id 留言管理主键
     * @return 结果
     */
    public int deleteBlogGuestbookById(Long id);

    /**
     * 获得留言总条数
     *
     * @return 留言总条数
     */
    public String getTotalGuestbookCount();

    /**
     * 根据用户id修改昵称
     *
     * @param l 用户id
     */
    public void updateNickName4UserId(long l);

    /**
     * 根据用户id修改已有留言的昵称
     *
     * @param userId   用户id
     * @param nickName 昵称
     */
    public void changeNickname4Already(Long userId, String nickName);
}
