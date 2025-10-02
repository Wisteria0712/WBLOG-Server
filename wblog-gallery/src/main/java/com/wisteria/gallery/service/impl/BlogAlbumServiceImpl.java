package com.wisteria.gallery.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.gallery.mapper.BlogAlbumMapper;
import com.wisteria.gallery.domain.BlogAlbum;
import com.wisteria.gallery.service.IBlogAlbumService;

/**
 * 博客相册Service业务层处理
 * 
 * @author 
 * @date 2025-10-02
 */
@Service
public class BlogAlbumServiceImpl implements IBlogAlbumService 
{
    @Autowired
    private BlogAlbumMapper blogAlbumMapper;

    /**
     * 查询博客相册
     * 
     * @param id 博客相册主键
     * @return 博客相册
     */
    @Override
    public BlogAlbum selectBlogAlbumById(Long id)
    {
        return blogAlbumMapper.selectBlogAlbumById(id);
    }

    /**
     * 查询博客相册列表
     * 
     * @param blogAlbum 博客相册
     * @return 博客相册
     */
    @Override
    public List<BlogAlbum> selectBlogAlbumList(BlogAlbum blogAlbum)
    {
        return blogAlbumMapper.selectBlogAlbumList(blogAlbum);
    }

    /**
     * 新增博客相册
     * 
     * @param blogAlbum 博客相册
     * @return 结果
     */
    @Override
    public int insertBlogAlbum(BlogAlbum blogAlbum)
    {
        return blogAlbumMapper.insertBlogAlbum(blogAlbum);
    }

    /**
     * 修改博客相册
     * 
     * @param blogAlbum 博客相册
     * @return 结果
     */
    @Override
    public int updateBlogAlbum(BlogAlbum blogAlbum)
    {
        return blogAlbumMapper.updateBlogAlbum(blogAlbum);
    }

    /**
     * 批量删除博客相册
     * 
     * @param ids 需要删除的博客相册主键
     * @return 结果
     */
    @Override
    public int deleteBlogAlbumByIds(Long[] ids)
    {
        return blogAlbumMapper.deleteBlogAlbumByIds(ids);
    }

    /**
     * 删除博客相册信息
     * 
     * @param id 博客相册主键
     * @return 结果
     */
    @Override
    public int deleteBlogAlbumById(Long id)
    {
        return blogAlbumMapper.deleteBlogAlbumById(id);
    }
}
