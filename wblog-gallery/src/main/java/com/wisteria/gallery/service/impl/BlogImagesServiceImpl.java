package com.wisteria.gallery.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.gallery.mapper.BlogImagesMapper;
import com.wisteria.gallery.domain.BlogImages;
import com.wisteria.gallery.service.IBlogImagesService;

/**
 * 图片管理Service业务层处理
 * 
 * @author 
 * @date 2025-10-02
 */
@Service
public class BlogImagesServiceImpl implements IBlogImagesService 
{
    @Autowired
    private BlogImagesMapper blogImagesMapper;

    /**
     * 查询图片管理
     * 
     * @param id 图片管理主键
     * @return 图片管理
     */
    @Override
    public BlogImages selectBlogImagesById(Long id)
    {
        return blogImagesMapper.selectBlogImagesById(id);
    }

    /**
     * 查询图片管理列表
     * 
     * @param blogImages 图片管理
     * @return 图片管理
     */
    @Override
    public List<BlogImages> selectBlogImagesList(BlogImages blogImages)
    {
        return blogImagesMapper.selectBlogImagesList(blogImages);
    }

    /**
     * 新增图片管理
     * 
     * @param blogImages 图片管理
     * @return 结果
     */
    @Override
    public int insertBlogImages(BlogImages blogImages)
    {
        return blogImagesMapper.insertBlogImages(blogImages);
    }

    /**
     * 修改图片管理
     * 
     * @param blogImages 图片管理
     * @return 结果
     */
    @Override
    public int updateBlogImages(BlogImages blogImages)
    {
        return blogImagesMapper.updateBlogImages(blogImages);
    }

    /**
     * 批量删除图片管理
     * 
     * @param ids 需要删除的图片管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogImagesByIds(Long[] ids)
    {
        return blogImagesMapper.deleteBlogImagesByIds(ids);
    }

    /**
     * 删除图片管理信息
     * 
     * @param id 图片管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogImagesById(Long id)
    {
        return blogImagesMapper.deleteBlogImagesById(id);
    }
}
