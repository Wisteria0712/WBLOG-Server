package com.wisteria.config.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.config.mapper.BlogConfigMapper;
import com.wisteria.config.domain.BlogConfig;
import com.wisteria.config.service.IBlogConfigService;

/**
 * 全局配置Service业务层处理
 *
 * @author 
 * @date 2025-10-02
 */
@Service
public class BlogConfigServiceImpl implements IBlogConfigService {
    @Autowired
    private BlogConfigMapper blogConfigMapper;

    /**
     * 查询全局配置
     *
     * @param id 全局配置主键
     * @return 全局配置
     */
    @Override
    public BlogConfig selectBlogConfigById(Long id) {
        return blogConfigMapper.selectBlogConfigById(id);
    }

    /**
     * 查询全局配置列表
     *
     * @param blogConfig 全局配置
     * @return 全局配置
     */
    @Override
    public List<BlogConfig> selectBlogConfigList(BlogConfig blogConfig) {
        return blogConfigMapper.selectBlogConfigList(blogConfig);
    }

    /**
     * 新增全局配置
     *
     * @param blogConfig 全局配置
     * @return 结果
     */
    @Override
    public int insertBlogConfig(BlogConfig blogConfig) {
        return blogConfigMapper.insertBlogConfig(blogConfig);
    }

    /**
     * 修改全局配置
     *
     * @param blogConfig 全局配置
     * @return 结果
     */
    @Override
    public int updateBlogConfig(BlogConfig blogConfig) {
        return blogConfigMapper.updateBlogConfig(blogConfig);
    }

    /**
     * 批量删除全局配置
     *
     * @param ids 需要删除的全局配置主键
     * @return 结果
     */
    @Override
    public int deleteBlogConfigByIds(Long[] ids) {
        return blogConfigMapper.deleteBlogConfigByIds(ids);
    }

    /**
     * 删除全局配置信息
     *
     * @param id 全局配置主键
     * @return 结果
     */
    @Override
    public int deleteBlogConfigById(Long id) {
        return blogConfigMapper.deleteBlogConfigById(id);
    }
}
