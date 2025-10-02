package com.wisteria.config.service;

import java.util.List;

import com.wisteria.config.domain.BlogConfig;

/**
 * 全局配置Service接口
 *
 * @author 
 * @date 2025-10-02
 */
public interface IBlogConfigService {
    /**
     * 查询全局配置
     *
     * @param id 全局配置主键
     * @return 全局配置
     */
    public BlogConfig selectBlogConfigById(Long id);

    /**
     * 查询全局配置列表
     *
     * @param blogConfig 全局配置
     * @return 全局配置集合
     */
    public List<BlogConfig> selectBlogConfigList(BlogConfig blogConfig);

    /**
     * 新增全局配置
     *
     * @param blogConfig 全局配置
     * @return 结果
     */
    public int insertBlogConfig(BlogConfig blogConfig);

    /**
     * 修改全局配置
     *
     * @param blogConfig 全局配置
     * @return 结果
     */
    public int updateBlogConfig(BlogConfig blogConfig);

    /**
     * 批量删除全局配置
     *
     * @param ids 需要删除的全局配置主键集合
     * @return 结果
     */
    public int deleteBlogConfigByIds(Long[] ids);

    /**
     * 删除全局配置信息
     *
     * @param id 全局配置主键
     * @return 结果
     */
    public int deleteBlogConfigById(Long id);
}
