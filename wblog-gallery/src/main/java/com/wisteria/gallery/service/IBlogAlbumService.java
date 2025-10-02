package com.wisteria.gallery.service;

import java.util.List;
import com.wisteria.gallery.domain.BlogAlbum;

/**
 * 博客相册Service接口
 * 
 * @author 
 * @date 2025-10-02
 */
public interface IBlogAlbumService 
{
    /**
     * 查询博客相册
     * 
     * @param id 博客相册主键
     * @return 博客相册
     */
    public BlogAlbum selectBlogAlbumById(Long id);

    /**
     * 查询博客相册列表
     * 
     * @param blogAlbum 博客相册
     * @return 博客相册集合
     */
    public List<BlogAlbum> selectBlogAlbumList(BlogAlbum blogAlbum);

    /**
     * 新增博客相册
     * 
     * @param blogAlbum 博客相册
     * @return 结果
     */
    public int insertBlogAlbum(BlogAlbum blogAlbum);

    /**
     * 修改博客相册
     * 
     * @param blogAlbum 博客相册
     * @return 结果
     */
    public int updateBlogAlbum(BlogAlbum blogAlbum);

    /**
     * 批量删除博客相册
     * 
     * @param ids 需要删除的博客相册主键集合
     * @return 结果
     */
    public int deleteBlogAlbumByIds(Long[] ids);

    /**
     * 删除博客相册信息
     * 
     * @param id 博客相册主键
     * @return 结果
     */
    public int deleteBlogAlbumById(Long id);
}
