package com.wisteria.email.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import com.wisteria.common.annotation.Anonymous;
import org.apache.commons.lang3.RandomStringUtils;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.wisteria.common.annotation.Log;
import com.wisteria.common.core.controller.BaseController;
import com.wisteria.common.core.domain.AjaxResult;
import com.wisteria.common.enums.BusinessType;
import com.wisteria.email.domain.EmailCodes;
import com.wisteria.email.service.IEmailCodesService;
import com.wisteria.common.utils.poi.ExcelUtil;
import com.wisteria.common.core.page.TableDataInfo;

/**
 * 邮箱验证码管理Controller
 *
 * @author 
 * @date 2025-10-02
 */
@Anonymous
@RestController
@RequestMapping("/email/blogEmailCodes")
public class EmailCodesController extends BaseController {
    @Autowired
    private IEmailCodesService emailCodesService;

    /**
     * 用户注册获取验证码
     */
    @Anonymous
    @GetMapping("/register")
    public AjaxResult register(String email) {
        //先检查当前邮箱是否已被注册
        EmailCodes emailCodes = emailCodesService.selectEmailCodesByEmail(email);
        if (emailCodes != null) {
            return error("该邮箱已注册");
        }
        //执行发送邮箱验证码操作
        return success("验证码发送成功");
    }

    /**
     * 查询邮箱验证码管理列表
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('email:blogEmailCodes:list')")
    @GetMapping("/list")
    public TableDataInfo list(EmailCodes emailCodes) {
        startPage();
        List<EmailCodes> list = emailCodesService.selectEmailCodesList(emailCodes);
        return getDataTable(list);
    }

    /**
     * 导出邮箱验证码管理列表
     */
    @PreAuthorize("@ss.hasPermi('email:blogEmailCodes:export')")
    @Log(title = "邮箱验证码管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, EmailCodes emailCodes) {
        List<EmailCodes> list = emailCodesService.selectEmailCodesList(emailCodes);
        ExcelUtil<EmailCodes> util = new ExcelUtil<EmailCodes>(EmailCodes.class);
        util.exportExcel(response, list, "邮箱验证码管理数据");
    }

    /**
     * 获取邮箱验证码管理详细信息
     */
    @Anonymous
    //@PreAuthorize("@ss.hasPermi('email:blogEmailCodes:query')")
    @GetMapping(value = "/{email}")
    public AjaxResult getInfo(@PathVariable("email") String email) {
        return success(emailCodesService.selectEmailCodesByEmail(email));
    }

    /**
     * 新增邮箱验证码管理
     */
    @PreAuthorize("@ss.hasPermi('email:blogEmailCodes:add')")
    @Log(title = "邮箱验证码管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody EmailCodes emailCodes) {
        return toAjax(emailCodesService.insertEmailCodes(emailCodes));
    }

    /**
     * 修改邮箱验证码管理
     */
    @PreAuthorize("@ss.hasPermi('email:blogEmailCodes:edit')")
    @Log(title = "邮箱验证码管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody EmailCodes emailCodes) {
        return toAjax(emailCodesService.updateEmailCodes(emailCodes));
    }

    /**
     * 删除邮箱验证码管理
     */
    @PreAuthorize("@ss.hasPermi('email:blogEmailCodes:remove')")
    @Log(title = "邮箱验证码管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{emails}")
    public AjaxResult remove(@PathVariable String[] emails) {
        return toAjax(emailCodesService.deleteEmailCodesByEmails(emails));
    }
}
