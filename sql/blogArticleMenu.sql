-- 菜单 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('文章管理', '2000', '1', 'blogArticle', 'cms/blogArticle/index', 1, 0, 'C', '0', '0', 'cms:blogArticle:list', '#', 'admin', sysdate(), '', null, '文章管理菜单');

-- 按钮父菜单ID
SELECT @parentId := LAST_INSERT_ID();

-- 按钮 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('文章管理查询', @parentId, '1',  '#', '', 1, 0, 'F', '0', '0', 'cms:blogArticle:query',        '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('文章管理新增', @parentId, '2',  '#', '', 1, 0, 'F', '0', '0', 'cms:blogArticle:add',          '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('文章管理修改', @parentId, '3',  '#', '', 1, 0, 'F', '0', '0', 'cms:blogArticle:edit',         '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('文章管理删除', @parentId, '4',  '#', '', 1, 0, 'F', '0', '0', 'cms:blogArticle:remove',       '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('文章管理导出', @parentId, '5',  '#', '', 1, 0, 'F', '0', '0', 'cms:blogArticle:export',       '#', 'admin', sysdate(), '', null, '');