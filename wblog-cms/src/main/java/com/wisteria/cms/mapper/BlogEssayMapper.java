package com.wisteria.cms.mapper;

import java.util.List;
import com.wisteria.cms.domain.BlogEssay;

/**
 * 随笔管理Mapper接口
 * 
 * @author 
 * @date 2025-09-15
 */
public interface BlogEssayMapper 
{
    /**
     * 查询随笔管理
     * 
     * @param id 随笔管理主键
     * @return 随笔管理
     */
    public BlogEssay selectBlogEssayById(String id);

    /**
     * 查询随笔管理列表
     * 
     * @param blogEssay 随笔管理
     * @return 随笔管理集合
     */
    public List<BlogEssay> selectBlogEssayList(BlogEssay blogEssay);

    /**
     * 新增随笔管理
     * 
     * @param blogEssay 随笔管理
     * @return 结果
     */
    public int insertBlogEssay(BlogEssay blogEssay);

    /**
     * 修改随笔管理
     * 
     * @param blogEssay 随笔管理
     * @return 结果
     */
    public int updateBlogEssay(BlogEssay blogEssay);

    /**
     * 删除随笔管理
     * 
     * @param id 随笔管理主键
     * @return 结果
     */
    public int deleteBlogEssayById(String id);

    /**
     * 批量删除随笔管理
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteBlogEssayByIds(String[] ids);
}
