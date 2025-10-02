-- 菜单 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('博客相册', '2061', '1', 'blogGalleryAlbum', 'gallery/blogGalleryAlbum/index', 1, 0, 'C', '0', '0', 'gallery:blogGalleryAlbum:list', '#', 'admin', sysdate(), '', null, '博客相册菜单');

-- 按钮父菜单ID
SELECT @parentId := LAST_INSERT_ID();

-- 按钮 SQL
insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('博客相册查询', @parentId, '1',  '#', '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:query',        '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('博客相册新增', @parentId, '2',  '#', '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:add',          '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('博客相册修改', @parentId, '3',  '#', '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:edit',         '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('博客相册删除', @parentId, '4',  '#', '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:remove',       '#', 'admin', sysdate(), '', null, '');

insert into sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
values('博客相册导出', @parentId, '5',  '#', '', 1, 0, 'F', '0', '0', 'gallery:blogGalleryAlbum:export',       '#', 'admin', sysdate(), '', null, '');