package com.wisteria.cms.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.wisteria.cms.mapper.BlogEssayMapper;
import com.wisteria.cms.domain.BlogEssay;
import com.wisteria.cms.service.IBlogEssayService;

/**
 * 随笔管理Service业务层处理
 * 
 * @author 
 * @date 2025-09-15
 */
@Service
public class BlogEssayServiceImpl implements IBlogEssayService 
{
    @Autowired
    private BlogEssayMapper blogEssayMapper;

    /**
     * 查询随笔管理
     * 
     * @param id 随笔管理主键
     * @return 随笔管理
     */
    @Override
    public BlogEssay selectBlogEssayById(String id)
    {
        return blogEssayMapper.selectBlogEssayById(id);
    }

    /**
     * 查询随笔管理列表
     * 
     * @param blogEssay 随笔管理
     * @return 随笔管理
     */
    @Override
    public List<BlogEssay> selectBlogEssayList(BlogEssay blogEssay)
    {
        return blogEssayMapper.selectBlogEssayList(blogEssay);
    }

    /**
     * 新增随笔管理
     * 
     * @param blogEssay 随笔管理
     * @return 结果
     */
    @Override
    public int insertBlogEssay(BlogEssay blogEssay)
    {
        return blogEssayMapper.insertBlogEssay(blogEssay);
    }

    /**
     * 修改随笔管理
     * 
     * @param blogEssay 随笔管理
     * @return 结果
     */
    @Override
    public int updateBlogEssay(BlogEssay blogEssay)
    {
        return blogEssayMapper.updateBlogEssay(blogEssay);
    }

    /**
     * 批量删除随笔管理
     * 
     * @param ids 需要删除的随笔管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogEssayByIds(String[] ids)
    {
        return blogEssayMapper.deleteBlogEssayByIds(ids);
    }

    /**
     * 删除随笔管理信息
     * 
     * @param id 随笔管理主键
     * @return 结果
     */
    @Override
    public int deleteBlogEssayById(String id)
    {
        return blogEssayMapper.deleteBlogEssayById(id);
    }
}
