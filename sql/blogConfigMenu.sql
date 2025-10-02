-- 菜单 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('全局配置', '0', '1', 'blogConfig', 'config/blogConfig/index', 1, 0, 'C', '0', '0', 'config:blogConfig:list', '#', 'admin', sysdate(), '', null, '全局配置菜单');

-- 按钮父菜单ID
SELECT @parentId := LAST_INSERT_ID();

-- 按钮 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('全局配置查询', @parentId, '1',  '#', '', 1, 0, 'F', '0', '0', 'config:blogConfig:query',        '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('全局配置新增', @parentId, '2',  '#', '', 1, 0, 'F', '0', '0', 'config:blogConfig:add',          '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('全局配置修改', @parentId, '3',  '#', '', 1, 0, 'F', '0', '0', 'config:blogConfig:edit',         '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('全局配置删除', @parentId, '4',  '#', '', 1, 0, 'F', '0', '0', 'config:blogConfig:remove',       '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('全局配置导出', @parentId, '5',  '#', '', 1, 0, 'F', '0', '0', 'config:blogConfig:export',       '#', 'admin', sysdate(), '', null, '');