package com.wisteria.guestbook.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.guestbook.mapper.BlogGuestbookMapper;
import com.wisteria.guestbook.domain.BlogGuestbook;
import com.wisteria.guestbook.service.IBlogGuestbookService;

/**
 * 留言管理Service业务层处理
 *
 * @author 
 * @date 2025-10-02
 */
@Service
public class BlogGuestbookServiceImpl implements IBlogGuestbookService {
    @Autowired
    private BlogGuestbookMapper blogGuestbookMapper;

    /**
     * 查询留言管理
     *
     * @param id 留言管理主键
     * @return 留言管理
     */
    @Override
    public BlogGuestbook selectBlogGuestbookById(Long id) {
        return blogGuestbookMapper.selectBlogGuestbookById(id);
    }

    /**
     * 查询留言管理列表
     *
     * @param blogGuestbook 留言管理
     * @return 留言管理
     */
    @Override
    public List<BlogGuestbook> selectBlogGuestbookList(BlogGuestbook blogGuestbook) {
        return blogGuestbookMapper.selectBlogGuestbookList(blogGuestbook);
    }

    /**
     * 新增留言管理
     *
     * @param blogGuestbook 留言管理
     * @return 结果
     */
    @Override
    public int insertBlogGuestbook(BlogGuestbook blogGuestbook) {
        return blogGuestbookMapper.insertBlogGuestbook(blogGuestbook);
    }

    /**
     * 修改留言管理
     *
     * @param blogGuestbook 留言管理
     * @return 结果
     */
    @Override
    public int updateBlogGuestbook(BlogGuestbook blogGuestbook) {
        return blogGuestbookMapper.updateBlogGuestbook(blogGuestbook);
    }

    /**
     * 批量删除留言管理
     *
     * @param ids 需要删除的留言管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogGuestbookByIds(Long[] ids) {
        return blogGuestbookMapper.deleteBlogGuestbookByIds(ids);
    }

    /**
     * 删除留言管理信息
     *
     * @param id 留言管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogGuestbookById(Long id) {
        return blogGuestbookMapper.deleteBlogGuestbookById(id);
    }

    /**
     * 获得留言总条数
     *
     * @return 留言总条数
     */
    @Override
    public String getTotalGuestbookCount() {
        return String.valueOf(blogGuestbookMapper.getTotalGuestbookCount());
    }

    /**
     * 根据用户id修改昵称
     *
     * @param l 用户id
     */
    @Override
    public void updateNickName4UserId(long l) {
        blogGuestbookMapper.updateNickName4UserId(l);
    }

    /**
     * 根据用户id修改已有留言的昵称
     *
     * @param userId   用户id
     * @param nickName 昵称
     */
    @Override
    public void changeNickname4Already(Long userId, String nickName) {
        blogGuestbookMapper.changeNickname4Already(userId, nickName);
    }
}
