package com.wisteria.gallery.service;

import java.util.List;
import com.wisteria.gallery.domain.BlogImages;

/**
 * 图片管理Service接口
 * 
 * @author 
 * @date 2025-10-02
 */
public interface IBlogImagesService 
{
    /**
     * 查询图片管理
     * 
     * @param id 图片管理主键
     * @return 图片管理
     */
    public BlogImages selectBlogImagesById(Long id);

    /**
     * 查询图片管理列表
     * 
     * @param blogImages 图片管理
     * @return 图片管理集合
     */
    public List<BlogImages> selectBlogImagesList(BlogImages blogImages);

    /**
     * 新增图片管理
     * 
     * @param blogImages 图片管理
     * @return 结果
     */
    public int insertBlogImages(BlogImages blogImages);

    /**
     * 修改图片管理
     * 
     * @param blogImages 图片管理
     * @return 结果
     */
    public int updateBlogImages(BlogImages blogImages);

    /**
     * 批量删除图片管理
     * 
     * @param ids 需要删除的图片管理主键集合
     * @return 结果
     */
    public int deleteBlogImagesByIds(Long[] ids);

    /**
     * 删除图片管理信息
     * 
     * @param id 图片管理主键
     * @return 结果
     */
    public int deleteBlogImagesById(Long id);
}
