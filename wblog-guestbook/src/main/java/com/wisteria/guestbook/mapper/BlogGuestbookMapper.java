package com.wisteria.guestbook.mapper;

import java.util.List;

import com.wisteria.guestbook.domain.BlogGuestbook;
import org.apache.ibatis.annotations.Param;

/**
 * 留言管理Mapper接口
 *
 * @author 
 * @date 2025-10-02
 */
public interface BlogGuestbookMapper {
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
     * 删除留言管理
     *
     * @param id 留言管理主键
     * @return 结果
     */
    public int deleteBlogGuestbookById(Long id);

    /**
     * 批量删除留言管理
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteBlogGuestbookByIds(Long[] ids);

    /**
     * 获取留言总数
     *
     * @return 留言总数
     */
    public int getTotalGuestbookCount();

    /**
     * 根据用户id修改留言昵称
     *
     * @param l 用户id
     */
    public void updateNickName4UserId(long l);

    /**
     * 根据用户id修改昵称
     *
     * @param userId   用户id
     * @param nickName 昵称
     */
    public void changeNickname4Already(@Param("userId") Long userId, @Param("nickName") String nickName);
}
