package com.wisteria.cms.mapper;

import java.util.List;
import com.wisteria.cms.domain.BlogClassify;

/**
 * 分类管理Mapper接口
 * 
 * @author 
 * @date 2025-09-15
 */
public interface BlogClassifyMapper 
{
    /**
     * 查询分类管理
     * 
     * @param id 分类管理主键
     * @return 分类管理
     */
    public BlogClassify selectBlogClassifyById(String id);

    /**
     * 查询分类管理列表
     * 
     * @param blogClassify 分类管理
     * @return 分类管理集合
     */
    public List<BlogClassify> selectBlogClassifyList(BlogClassify blogClassify);

    /**
     * 新增分类管理
     * 
     * @param blogClassify 分类管理
     * @return 结果
     */
    public int insertBlogClassify(BlogClassify blogClassify);

    /**
     * 修改分类管理
     * 
     * @param blogClassify 分类管理
     * @return 结果
     */
    public int updateBlogClassify(BlogClassify blogClassify);

    /**
     * 删除分类管理
     * 
     * @param id 分类管理主键
     * @return 结果
     */
    public int deleteBlogClassifyById(String id);

    /**
     * 批量删除分类管理
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteBlogClassifyByIds(String[] ids);
}
