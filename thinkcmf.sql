/*
 Navicat Premium Data Transfer

 Source Server         : 127-rootroot
 Source Server Type    : MySQL
 Source Server Version : 50726
 Source Host           : localhost:3306
 Source Schema         : thinkcmf

 Target Server Type    : MySQL
 Target Server Version : 50726
 File Encoding         : 65001

 Date: 03/06/2025 10:17:24
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cmf_admin_menu
-- ----------------------------
DROP TABLE IF EXISTS `cmf_admin_menu`;
CREATE TABLE `cmf_admin_menu`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '父菜单id',
  `type` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '菜单类型;1:有界面可访问菜单,2:无界面可访问菜单,0:只作为菜单',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态;1:显示,0:不显示',
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `app` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '应用名',
  `controller` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '控制器名',
  `action` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '操作名称',
  `param` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '额外参数',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '菜单名称',
  `icon` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '菜单图标',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `status`(`status`) USING BTREE,
  INDEX `parent_id`(`parent_id`) USING BTREE,
  INDEX `controller`(`controller`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 193 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '后台菜单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_admin_menu
-- ----------------------------
INSERT INTO `cmf_admin_menu` VALUES (1, 0, 0, 1, 20, 'admin', 'Plugin', 'default', '', '插件中心', 'cloud', '插件中心');
INSERT INTO `cmf_admin_menu` VALUES (2, 1, 1, 1, 10000, 'admin', 'Hook', 'index', '', '钩子管理', '', '钩子管理');
INSERT INTO `cmf_admin_menu` VALUES (3, 2, 1, 0, 10000, 'admin', 'Hook', 'plugins', '', '钩子插件管理', '', '钩子插件管理');
INSERT INTO `cmf_admin_menu` VALUES (4, 2, 2, 0, 10000, 'admin', 'Hook', 'pluginListOrder', '', '钩子插件排序', '', '钩子插件排序');
INSERT INTO `cmf_admin_menu` VALUES (5, 2, 1, 0, 10000, 'admin', 'Hook', 'sync', '', '同步钩子', '', '同步钩子');
INSERT INTO `cmf_admin_menu` VALUES (6, 0, 0, 1, 0, 'admin', 'Setting', 'default', '', '设置', 'cogs', '系统设置入口');
INSERT INTO `cmf_admin_menu` VALUES (7, 6, 1, 1, 50, 'admin', 'Link', 'index', '', '友情链接', '', '友情链接管理');
INSERT INTO `cmf_admin_menu` VALUES (8, 7, 1, 0, 10000, 'admin', 'Link', 'add', '', '添加友情链接', '', '添加友情链接');
INSERT INTO `cmf_admin_menu` VALUES (9, 7, 2, 0, 10000, 'admin', 'Link', 'addPost', '', '添加友情链接提交保存', '', '添加友情链接提交保存');
INSERT INTO `cmf_admin_menu` VALUES (10, 7, 1, 0, 10000, 'admin', 'Link', 'edit', '', '编辑友情链接', '', '编辑友情链接');
INSERT INTO `cmf_admin_menu` VALUES (11, 7, 2, 0, 10000, 'admin', 'Link', 'editPost', '', '编辑友情链接提交保存', '', '编辑友情链接提交保存');
INSERT INTO `cmf_admin_menu` VALUES (12, 7, 2, 0, 10000, 'admin', 'Link', 'delete', '', '删除友情链接', '', '删除友情链接');
INSERT INTO `cmf_admin_menu` VALUES (13, 7, 2, 0, 10000, 'admin', 'Link', 'listOrder', '', '友情链接排序', '', '友情链接排序');
INSERT INTO `cmf_admin_menu` VALUES (14, 7, 2, 0, 10000, 'admin', 'Link', 'toggle', '', '友情链接显示隐藏', '', '友情链接显示隐藏');
INSERT INTO `cmf_admin_menu` VALUES (15, 6, 1, 1, 10, 'admin', 'Mailer', 'index', '', '邮箱配置', '', '邮箱配置');
INSERT INTO `cmf_admin_menu` VALUES (16, 15, 2, 0, 10000, 'admin', 'Mailer', 'indexPost', '', '邮箱配置提交保存', '', '邮箱配置提交保存');
INSERT INTO `cmf_admin_menu` VALUES (17, 15, 1, 0, 10000, 'admin', 'Mailer', 'template', '', '邮件模板', '', '邮件模板');
INSERT INTO `cmf_admin_menu` VALUES (18, 15, 2, 0, 10000, 'admin', 'Mailer', 'templatePost', '', '邮件模板提交', '', '邮件模板提交');
INSERT INTO `cmf_admin_menu` VALUES (19, 15, 1, 0, 10000, 'admin', 'Mailer', 'test', '', '邮件发送测试', '', '邮件发送测试');
INSERT INTO `cmf_admin_menu` VALUES (20, 6, 1, 0, 10000, 'admin', 'Menu', 'index', '', '后台菜单', '', '后台菜单管理');
INSERT INTO `cmf_admin_menu` VALUES (21, 20, 1, 0, 10000, 'admin', 'Menu', 'lists', '', '所有菜单', '', '后台所有菜单列表');
INSERT INTO `cmf_admin_menu` VALUES (22, 20, 1, 0, 10000, 'admin', 'Menu', 'add', '', '后台菜单添加', '', '后台菜单添加');
INSERT INTO `cmf_admin_menu` VALUES (23, 20, 2, 0, 10000, 'admin', 'Menu', 'addPost', '', '后台菜单添加提交保存', '', '后台菜单添加提交保存');
INSERT INTO `cmf_admin_menu` VALUES (24, 20, 1, 0, 10000, 'admin', 'Menu', 'edit', '', '后台菜单编辑', '', '后台菜单编辑');
INSERT INTO `cmf_admin_menu` VALUES (25, 20, 2, 0, 10000, 'admin', 'Menu', 'editPost', '', '后台菜单编辑提交保存', '', '后台菜单编辑提交保存');
INSERT INTO `cmf_admin_menu` VALUES (26, 20, 2, 0, 10000, 'admin', 'Menu', 'delete', '', '后台菜单删除', '', '后台菜单删除');
INSERT INTO `cmf_admin_menu` VALUES (27, 20, 2, 0, 10000, 'admin', 'Menu', 'listOrder', '', '后台菜单排序', '', '后台菜单排序');
INSERT INTO `cmf_admin_menu` VALUES (28, 20, 1, 0, 10000, 'admin', 'Menu', 'getActions', '', '导入新后台菜单', '', '导入新后台菜单');
INSERT INTO `cmf_admin_menu` VALUES (29, 6, 1, 1, 30, 'admin', 'Nav', 'index', '', '导航管理', '', '导航管理');
INSERT INTO `cmf_admin_menu` VALUES (30, 29, 1, 0, 10000, 'admin', 'Nav', 'add', '', '添加导航', '', '添加导航');
INSERT INTO `cmf_admin_menu` VALUES (31, 29, 2, 0, 10000, 'admin', 'Nav', 'addPost', '', '添加导航提交保存', '', '添加导航提交保存');
INSERT INTO `cmf_admin_menu` VALUES (32, 29, 1, 0, 10000, 'admin', 'Nav', 'edit', '', '编辑导航', '', '编辑导航');
INSERT INTO `cmf_admin_menu` VALUES (33, 29, 2, 0, 10000, 'admin', 'Nav', 'editPost', '', '编辑导航提交保存', '', '编辑导航提交保存');
INSERT INTO `cmf_admin_menu` VALUES (34, 29, 2, 0, 10000, 'admin', 'Nav', 'delete', '', '删除导航', '', '删除导航');
INSERT INTO `cmf_admin_menu` VALUES (35, 29, 1, 0, 10000, 'admin', 'NavMenu', 'index', '', '导航菜单', '', '导航菜单');
INSERT INTO `cmf_admin_menu` VALUES (36, 35, 1, 0, 10000, 'admin', 'NavMenu', 'add', '', '添加导航菜单', '', '添加导航菜单');
INSERT INTO `cmf_admin_menu` VALUES (37, 35, 2, 0, 10000, 'admin', 'NavMenu', 'addPost', '', '添加导航菜单提交保存', '', '添加导航菜单提交保存');
INSERT INTO `cmf_admin_menu` VALUES (38, 35, 1, 0, 10000, 'admin', 'NavMenu', 'edit', '', '编辑导航菜单', '', '编辑导航菜单');
INSERT INTO `cmf_admin_menu` VALUES (39, 35, 2, 0, 10000, 'admin', 'NavMenu', 'editPost', '', '编辑导航菜单提交保存', '', '编辑导航菜单提交保存');
INSERT INTO `cmf_admin_menu` VALUES (40, 35, 2, 0, 10000, 'admin', 'NavMenu', 'delete', '', '删除导航菜单', '', '删除导航菜单');
INSERT INTO `cmf_admin_menu` VALUES (41, 35, 2, 0, 10000, 'admin', 'NavMenu', 'listOrder', '', '导航菜单排序', '', '导航菜单排序');
INSERT INTO `cmf_admin_menu` VALUES (42, 1, 1, 1, 10000, 'admin', 'Plugin', 'index', '', '插件列表', '', '插件列表');
INSERT INTO `cmf_admin_menu` VALUES (43, 42, 2, 0, 10000, 'admin', 'Plugin', 'toggle', '', '插件启用禁用', '', '插件启用禁用');
INSERT INTO `cmf_admin_menu` VALUES (44, 42, 1, 0, 10000, 'admin', 'Plugin', 'setting', '', '插件设置', '', '插件设置');
INSERT INTO `cmf_admin_menu` VALUES (45, 42, 2, 0, 10000, 'admin', 'Plugin', 'settingPost', '', '插件设置提交', '', '插件设置提交');
INSERT INTO `cmf_admin_menu` VALUES (46, 42, 2, 0, 10000, 'admin', 'Plugin', 'install', '', '插件安装', '', '插件安装');
INSERT INTO `cmf_admin_menu` VALUES (47, 42, 2, 0, 10000, 'admin', 'Plugin', 'update', '', '插件更新', '', '插件更新');
INSERT INTO `cmf_admin_menu` VALUES (48, 42, 2, 0, 10000, 'admin', 'Plugin', 'uninstall', '', '卸载插件', '', '卸载插件');
INSERT INTO `cmf_admin_menu` VALUES (49, 110, 0, 1, 10000, 'admin', 'User', 'default', '', '管理组', '', '管理组');
INSERT INTO `cmf_admin_menu` VALUES (50, 49, 1, 1, 10000, 'admin', 'Rbac', 'index', '', '角色管理', '', '角色管理');
INSERT INTO `cmf_admin_menu` VALUES (51, 50, 1, 0, 10000, 'admin', 'Rbac', 'roleAdd', '', '添加角色', '', '添加角色');
INSERT INTO `cmf_admin_menu` VALUES (52, 50, 2, 0, 10000, 'admin', 'Rbac', 'roleAddPost', '', '添加角色提交', '', '添加角色提交');
INSERT INTO `cmf_admin_menu` VALUES (53, 50, 1, 0, 10000, 'admin', 'Rbac', 'roleEdit', '', '编辑角色', '', '编辑角色');
INSERT INTO `cmf_admin_menu` VALUES (54, 50, 2, 0, 10000, 'admin', 'Rbac', 'roleEditPost', '', '编辑角色提交', '', '编辑角色提交');
INSERT INTO `cmf_admin_menu` VALUES (55, 50, 2, 0, 10000, 'admin', 'Rbac', 'roleDelete', '', '删除角色', '', '删除角色');
INSERT INTO `cmf_admin_menu` VALUES (56, 50, 1, 0, 10000, 'admin', 'Rbac', 'authorize', '', '设置角色权限', '', '设置角色权限');
INSERT INTO `cmf_admin_menu` VALUES (57, 50, 2, 0, 10000, 'admin', 'Rbac', 'authorizePost', '', '角色授权提交', '', '角色授权提交');
INSERT INTO `cmf_admin_menu` VALUES (58, 0, 1, 0, 10000, 'admin', 'RecycleBin', 'index', '', '回收站', '', '回收站');
INSERT INTO `cmf_admin_menu` VALUES (59, 58, 2, 0, 10000, 'admin', 'RecycleBin', 'restore', '', '回收站还原', '', '回收站还原');
INSERT INTO `cmf_admin_menu` VALUES (60, 58, 2, 0, 10000, 'admin', 'RecycleBin', 'delete', '', '回收站彻底删除', '', '回收站彻底删除');
INSERT INTO `cmf_admin_menu` VALUES (61, 6, 1, 1, 10000, 'admin', 'Route', 'index', '', 'URL美化', '', 'URL规则管理');
INSERT INTO `cmf_admin_menu` VALUES (62, 61, 1, 0, 10000, 'admin', 'Route', 'add', '', '添加路由规则', '', '添加路由规则');
INSERT INTO `cmf_admin_menu` VALUES (63, 61, 2, 0, 10000, 'admin', 'Route', 'addPost', '', '添加路由规则提交', '', '添加路由规则提交');
INSERT INTO `cmf_admin_menu` VALUES (64, 61, 1, 0, 10000, 'admin', 'Route', 'edit', '', '路由规则编辑', '', '路由规则编辑');
INSERT INTO `cmf_admin_menu` VALUES (65, 61, 2, 0, 10000, 'admin', 'Route', 'editPost', '', '路由规则编辑提交', '', '路由规则编辑提交');
INSERT INTO `cmf_admin_menu` VALUES (66, 61, 2, 0, 10000, 'admin', 'Route', 'delete', '', '路由规则删除', '', '路由规则删除');
INSERT INTO `cmf_admin_menu` VALUES (67, 61, 2, 0, 10000, 'admin', 'Route', 'ban', '', '路由规则禁用', '', '路由规则禁用');
INSERT INTO `cmf_admin_menu` VALUES (68, 61, 2, 0, 10000, 'admin', 'Route', 'open', '', '路由规则启用', '', '路由规则启用');
INSERT INTO `cmf_admin_menu` VALUES (69, 61, 2, 0, 10000, 'admin', 'Route', 'listOrder', '', '路由规则排序', '', '路由规则排序');
INSERT INTO `cmf_admin_menu` VALUES (70, 61, 1, 0, 10000, 'admin', 'Route', 'select', '', '选择URL', '', '选择URL');
INSERT INTO `cmf_admin_menu` VALUES (71, 6, 1, 1, 0, 'admin', 'Setting', 'site', '', '网站信息', '', '网站信息');
INSERT INTO `cmf_admin_menu` VALUES (72, 71, 2, 0, 10000, 'admin', 'Setting', 'sitePost', '', '网站信息设置提交', '', '网站信息设置提交');
INSERT INTO `cmf_admin_menu` VALUES (73, 6, 1, 0, 10000, 'admin', 'Setting', 'password', '', '密码修改', '', '密码修改');
INSERT INTO `cmf_admin_menu` VALUES (74, 73, 2, 0, 10000, 'admin', 'Setting', 'passwordPost', '', '密码修改提交', '', '密码修改提交');
INSERT INTO `cmf_admin_menu` VALUES (75, 6, 1, 1, 10000, 'admin', 'Setting', 'upload', '', '上传设置', '', '上传设置');
INSERT INTO `cmf_admin_menu` VALUES (76, 75, 2, 0, 10000, 'admin', 'Setting', 'uploadPost', '', '上传设置提交', '', '上传设置提交');
INSERT INTO `cmf_admin_menu` VALUES (77, 6, 1, 0, 10000, 'admin', 'Setting', 'clearCache', '', '清除缓存', '', '清除缓存');
INSERT INTO `cmf_admin_menu` VALUES (78, 6, 1, 1, 40, 'admin', 'Slide', 'index', '', '幻灯片管理', '', '幻灯片管理');
INSERT INTO `cmf_admin_menu` VALUES (79, 78, 1, 0, 10000, 'admin', 'Slide', 'add', '', '添加幻灯片', '', '添加幻灯片');
INSERT INTO `cmf_admin_menu` VALUES (80, 78, 2, 0, 10000, 'admin', 'Slide', 'addPost', '', '添加幻灯片提交', '', '添加幻灯片提交');
INSERT INTO `cmf_admin_menu` VALUES (81, 78, 1, 0, 10000, 'admin', 'Slide', 'edit', '', '编辑幻灯片', '', '编辑幻灯片');
INSERT INTO `cmf_admin_menu` VALUES (82, 78, 2, 0, 10000, 'admin', 'Slide', 'editPost', '', '编辑幻灯片提交', '', '编辑幻灯片提交');
INSERT INTO `cmf_admin_menu` VALUES (83, 78, 2, 0, 10000, 'admin', 'Slide', 'delete', '', '删除幻灯片', '', '删除幻灯片');
INSERT INTO `cmf_admin_menu` VALUES (84, 78, 1, 0, 10000, 'admin', 'SlideItem', 'index', '', '幻灯片页面列表', '', '幻灯片页面列表');
INSERT INTO `cmf_admin_menu` VALUES (85, 84, 1, 0, 10000, 'admin', 'SlideItem', 'add', '', '幻灯片页面添加', '', '幻灯片页面添加');
INSERT INTO `cmf_admin_menu` VALUES (86, 84, 2, 0, 10000, 'admin', 'SlideItem', 'addPost', '', '幻灯片页面添加提交', '', '幻灯片页面添加提交');
INSERT INTO `cmf_admin_menu` VALUES (87, 84, 1, 0, 10000, 'admin', 'SlideItem', 'edit', '', '幻灯片页面编辑', '', '幻灯片页面编辑');
INSERT INTO `cmf_admin_menu` VALUES (88, 84, 2, 0, 10000, 'admin', 'SlideItem', 'editPost', '', '幻灯片页面编辑提交', '', '幻灯片页面编辑提交');
INSERT INTO `cmf_admin_menu` VALUES (89, 84, 2, 0, 10000, 'admin', 'SlideItem', 'delete', '', '幻灯片页面删除', '', '幻灯片页面删除');
INSERT INTO `cmf_admin_menu` VALUES (90, 84, 2, 0, 10000, 'admin', 'SlideItem', 'ban', '', '幻灯片页面隐藏', '', '幻灯片页面隐藏');
INSERT INTO `cmf_admin_menu` VALUES (91, 84, 2, 0, 10000, 'admin', 'SlideItem', 'cancelBan', '', '幻灯片页面显示', '', '幻灯片页面显示');
INSERT INTO `cmf_admin_menu` VALUES (92, 84, 2, 0, 10000, 'admin', 'SlideItem', 'listOrder', '', '幻灯片页面排序', '', '幻灯片页面排序');
INSERT INTO `cmf_admin_menu` VALUES (93, 6, 1, 1, 10000, 'admin', 'Storage', 'index', '', '文件存储', '', '文件存储');
INSERT INTO `cmf_admin_menu` VALUES (94, 93, 2, 0, 10000, 'admin', 'Storage', 'settingPost', '', '文件存储设置提交', '', '文件存储设置提交');
INSERT INTO `cmf_admin_menu` VALUES (95, 6, 1, 1, 20, 'admin', 'Theme', 'index', '', '模板管理', '', '模板管理');
INSERT INTO `cmf_admin_menu` VALUES (96, 95, 1, 0, 10000, 'admin', 'Theme', 'install', '', '安装模板', '', '安装模板');
INSERT INTO `cmf_admin_menu` VALUES (97, 95, 2, 0, 10000, 'admin', 'Theme', 'uninstall', '', '卸载模板', '', '卸载模板');
INSERT INTO `cmf_admin_menu` VALUES (98, 95, 2, 0, 10000, 'admin', 'Theme', 'installTheme', '', '模板安装', '', '模板安装');
INSERT INTO `cmf_admin_menu` VALUES (99, 95, 2, 0, 10000, 'admin', 'Theme', 'update', '', '模板更新', '', '模板更新');
INSERT INTO `cmf_admin_menu` VALUES (100, 95, 2, 0, 10000, 'admin', 'Theme', 'active', '', '启用模板', '', '启用模板');
INSERT INTO `cmf_admin_menu` VALUES (101, 95, 1, 0, 10000, 'admin', 'Theme', 'files', '', '模板文件列表', '', '启用模板');
INSERT INTO `cmf_admin_menu` VALUES (102, 95, 1, 0, 10000, 'admin', 'Theme', 'fileSetting', '', '模板文件设置', '', '模板文件设置');
INSERT INTO `cmf_admin_menu` VALUES (103, 95, 1, 0, 10000, 'admin', 'Theme', 'fileArrayData', '', '模板文件数组数据列表', '', '模板文件数组数据列表');
INSERT INTO `cmf_admin_menu` VALUES (104, 95, 2, 0, 10000, 'admin', 'Theme', 'fileArrayDataEdit', '', '模板文件数组数据添加编辑', '', '模板文件数组数据添加编辑');
INSERT INTO `cmf_admin_menu` VALUES (105, 95, 2, 0, 10000, 'admin', 'Theme', 'fileArrayDataEditPost', '', '模板文件数组数据添加编辑提交保存', '', '模板文件数组数据添加编辑提交保存');
INSERT INTO `cmf_admin_menu` VALUES (106, 95, 2, 0, 10000, 'admin', 'Theme', 'fileArrayDataDelete', '', '模板文件数组数据删除', '', '模板文件数组数据删除');
INSERT INTO `cmf_admin_menu` VALUES (107, 95, 2, 0, 10000, 'admin', 'Theme', 'settingPost', '', '模板文件编辑提交保存', '', '模板文件编辑提交保存');
INSERT INTO `cmf_admin_menu` VALUES (108, 95, 1, 0, 10000, 'admin', 'Theme', 'dataSource', '', '模板文件设置数据源', '', '模板文件设置数据源');
INSERT INTO `cmf_admin_menu` VALUES (109, 95, 1, 0, 10000, 'admin', 'Theme', 'design', '', '模板设计', '', '模板设计');
INSERT INTO `cmf_admin_menu` VALUES (110, 0, 0, 1, 10, 'user', 'AdminIndex', 'default', '', '用户管理', 'group', '用户管理');
INSERT INTO `cmf_admin_menu` VALUES (111, 49, 1, 1, 10000, 'admin', 'User', 'index', '', '管理员', '', '管理员管理');
INSERT INTO `cmf_admin_menu` VALUES (112, 111, 1, 0, 10000, 'admin', 'User', 'add', '', '管理员添加', '', '管理员添加');
INSERT INTO `cmf_admin_menu` VALUES (113, 111, 2, 0, 10000, 'admin', 'User', 'addPost', '', '管理员添加提交', '', '管理员添加提交');
INSERT INTO `cmf_admin_menu` VALUES (114, 111, 1, 0, 10000, 'admin', 'User', 'edit', '', '管理员编辑', '', '管理员编辑');
INSERT INTO `cmf_admin_menu` VALUES (115, 111, 2, 0, 10000, 'admin', 'User', 'editPost', '', '管理员编辑提交', '', '管理员编辑提交');
INSERT INTO `cmf_admin_menu` VALUES (116, 111, 1, 0, 10000, 'admin', 'User', 'userInfo', '', '个人信息', '', '管理员个人信息修改');
INSERT INTO `cmf_admin_menu` VALUES (117, 111, 2, 0, 10000, 'admin', 'User', 'userInfoPost', '', '管理员个人信息修改提交', '', '管理员个人信息修改提交');
INSERT INTO `cmf_admin_menu` VALUES (118, 111, 2, 0, 10000, 'admin', 'User', 'delete', '', '管理员删除', '', '管理员删除');
INSERT INTO `cmf_admin_menu` VALUES (119, 111, 2, 0, 10000, 'admin', 'User', 'ban', '', '停用管理员', '', '停用管理员');
INSERT INTO `cmf_admin_menu` VALUES (120, 111, 2, 0, 10000, 'admin', 'User', 'cancelBan', '', '启用管理员', '', '启用管理员');
INSERT INTO `cmf_admin_menu` VALUES (121, 0, 1, 0, 10000, 'user', 'AdminAsset', 'index', '', '资源管理', 'file', '资源管理列表');
INSERT INTO `cmf_admin_menu` VALUES (122, 121, 2, 0, 10000, 'user', 'AdminAsset', 'delete', '', '删除文件', '', '删除文件');
INSERT INTO `cmf_admin_menu` VALUES (123, 110, 0, 1, 10000, 'user', 'AdminIndex', 'default1', '', '用户组', '', '用户组');
INSERT INTO `cmf_admin_menu` VALUES (124, 123, 1, 1, 10000, 'user', 'AdminIndex', 'index', '', '本站用户', '', '本站用户');
INSERT INTO `cmf_admin_menu` VALUES (125, 124, 2, 0, 10000, 'user', 'AdminIndex', 'ban', '', '本站用户拉黑', '', '本站用户拉黑');
INSERT INTO `cmf_admin_menu` VALUES (126, 124, 2, 0, 10000, 'user', 'AdminIndex', 'cancelBan', '', '本站用户启用', '', '本站用户启用');
INSERT INTO `cmf_admin_menu` VALUES (127, 123, 1, 1, 10000, 'user', 'AdminOauth', 'index', '', '第三方用户', '', '第三方用户');
INSERT INTO `cmf_admin_menu` VALUES (128, 127, 2, 0, 10000, 'user', 'AdminOauth', 'delete', '', '删除第三方用户绑定', '', '删除第三方用户绑定');
INSERT INTO `cmf_admin_menu` VALUES (129, 6, 1, 1, 10000, 'user', 'AdminUserAction', 'index', '', '用户操作管理', '', '用户操作管理');
INSERT INTO `cmf_admin_menu` VALUES (130, 129, 1, 0, 10000, 'user', 'AdminUserAction', 'edit', '', '编辑用户操作', '', '编辑用户操作');
INSERT INTO `cmf_admin_menu` VALUES (131, 129, 2, 0, 10000, 'user', 'AdminUserAction', 'editPost', '', '编辑用户操作提交', '', '编辑用户操作提交');
INSERT INTO `cmf_admin_menu` VALUES (132, 129, 1, 0, 10000, 'user', 'AdminUserAction', 'sync', '', '同步用户操作', '', '同步用户操作');
INSERT INTO `cmf_admin_menu` VALUES (162, 0, 0, 1, 30, 'portal', 'AdminIndex', 'default', '', '门户管理', 'th', '门户管理');
INSERT INTO `cmf_admin_menu` VALUES (163, 162, 1, 1, 10000, 'portal', 'AdminArticle', 'index', '', '文章管理', '', '文章列表');
INSERT INTO `cmf_admin_menu` VALUES (164, 163, 1, 0, 10000, 'portal', 'AdminArticle', 'add', '', '添加文章', '', '添加文章');
INSERT INTO `cmf_admin_menu` VALUES (165, 163, 2, 0, 10000, 'portal', 'AdminArticle', 'addPost', '', '添加文章提交', '', '添加文章提交');
INSERT INTO `cmf_admin_menu` VALUES (166, 163, 1, 0, 10000, 'portal', 'AdminArticle', 'edit', '', '编辑文章', '', '编辑文章');
INSERT INTO `cmf_admin_menu` VALUES (167, 163, 2, 0, 10000, 'portal', 'AdminArticle', 'editPost', '', '编辑文章提交', '', '编辑文章提交');
INSERT INTO `cmf_admin_menu` VALUES (168, 163, 2, 0, 10000, 'portal', 'AdminArticle', 'delete', '', '文章删除', '', '文章删除');
INSERT INTO `cmf_admin_menu` VALUES (169, 163, 2, 0, 10000, 'portal', 'AdminArticle', 'publish', '', '文章发布', '', '文章发布');
INSERT INTO `cmf_admin_menu` VALUES (170, 163, 2, 0, 10000, 'portal', 'AdminArticle', 'top', '', '文章置顶', '', '文章置顶');
INSERT INTO `cmf_admin_menu` VALUES (171, 163, 2, 0, 10000, 'portal', 'AdminArticle', 'recommend', '', '文章推荐', '', '文章推荐');
INSERT INTO `cmf_admin_menu` VALUES (172, 163, 2, 0, 10000, 'portal', 'AdminArticle', 'listOrder', '', '文章排序', '', '文章排序');
INSERT INTO `cmf_admin_menu` VALUES (173, 162, 1, 1, 10000, 'portal', 'AdminCategory', 'index', '', '分类管理', '', '文章分类列表');
INSERT INTO `cmf_admin_menu` VALUES (174, 173, 1, 0, 10000, 'portal', 'AdminCategory', 'add', '', '添加文章分类', '', '添加文章分类');
INSERT INTO `cmf_admin_menu` VALUES (175, 173, 2, 0, 10000, 'portal', 'AdminCategory', 'addPost', '', '添加文章分类提交', '', '添加文章分类提交');
INSERT INTO `cmf_admin_menu` VALUES (176, 173, 1, 0, 10000, 'portal', 'AdminCategory', 'edit', '', '编辑文章分类', '', '编辑文章分类');
INSERT INTO `cmf_admin_menu` VALUES (177, 173, 2, 0, 10000, 'portal', 'AdminCategory', 'editPost', '', '编辑文章分类提交', '', '编辑文章分类提交');
INSERT INTO `cmf_admin_menu` VALUES (178, 173, 1, 0, 10000, 'portal', 'AdminCategory', 'select', '', '文章分类选择对话框', '', '文章分类选择对话框');
INSERT INTO `cmf_admin_menu` VALUES (179, 173, 2, 0, 10000, 'portal', 'AdminCategory', 'listOrder', '', '文章分类排序', '', '文章分类排序');
INSERT INTO `cmf_admin_menu` VALUES (180, 173, 2, 0, 10000, 'portal', 'AdminCategory', 'toggle', '', '文章分类显示隐藏', '', '文章分类显示隐藏');
INSERT INTO `cmf_admin_menu` VALUES (181, 173, 2, 0, 10000, 'portal', 'AdminCategory', 'delete', '', '删除文章分类', '', '删除文章分类');
INSERT INTO `cmf_admin_menu` VALUES (182, 162, 1, 1, 10000, 'portal', 'AdminPage', 'index', '', '页面管理', '', '页面管理');
INSERT INTO `cmf_admin_menu` VALUES (183, 182, 1, 0, 10000, 'portal', 'AdminPage', 'add', '', '添加页面', '', '添加页面');
INSERT INTO `cmf_admin_menu` VALUES (184, 182, 2, 0, 10000, 'portal', 'AdminPage', 'addPost', '', '添加页面提交', '', '添加页面提交');
INSERT INTO `cmf_admin_menu` VALUES (185, 182, 1, 0, 10000, 'portal', 'AdminPage', 'edit', '', '编辑页面', '', '编辑页面');
INSERT INTO `cmf_admin_menu` VALUES (186, 182, 2, 0, 10000, 'portal', 'AdminPage', 'editPost', '', '编辑页面提交', '', '编辑页面提交');
INSERT INTO `cmf_admin_menu` VALUES (187, 182, 2, 0, 10000, 'portal', 'AdminPage', 'delete', '', '删除页面', '', '删除页面');
INSERT INTO `cmf_admin_menu` VALUES (188, 162, 1, 1, 10000, 'portal', 'AdminTag', 'index', '', '文章标签', '', '文章标签');
INSERT INTO `cmf_admin_menu` VALUES (189, 188, 1, 0, 10000, 'portal', 'AdminTag', 'add', '', '添加文章标签', '', '添加文章标签');
INSERT INTO `cmf_admin_menu` VALUES (190, 188, 2, 0, 10000, 'portal', 'AdminTag', 'addPost', '', '添加文章标签提交', '', '添加文章标签提交');
INSERT INTO `cmf_admin_menu` VALUES (191, 188, 2, 0, 10000, 'portal', 'AdminTag', 'upStatus', '', '更新标签状态', '', '更新标签状态');
INSERT INTO `cmf_admin_menu` VALUES (192, 188, 2, 0, 10000, 'portal', 'AdminTag', 'delete', '', '删除文章标签', '', '删除文章标签');

-- ----------------------------
-- Table structure for cmf_asset
-- ----------------------------
DROP TABLE IF EXISTS `cmf_asset`;
CREATE TABLE `cmf_asset`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  `file_size` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '文件大小,单位B',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '上传时间',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态;1:可用,0:不可用',
  `download_times` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '下载次数',
  `file_key` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '文件惟一码',
  `filename` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文件名',
  `file_path` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '文件路径,相对于upload目录,可以为url',
  `file_md5` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '文件md5值',
  `file_sha1` varchar(40) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `suffix` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '文件后缀名,不包括点',
  `more` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '其它详细信息,JSON格式',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '资源表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_asset
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_auth_access
-- ----------------------------
DROP TABLE IF EXISTS `cmf_auth_access`;
CREATE TABLE `cmf_auth_access`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `role_id` int(10) UNSIGNED NOT NULL COMMENT '角色',
  `rule_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '规则唯一英文标识,全小写',
  `type` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '权限规则分类,请加应用前缀,如admin_',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `role_id`(`role_id`) USING BTREE,
  INDEX `rule_name`(`rule_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '权限授权表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_auth_access
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_auth_rule
-- ----------------------------
DROP TABLE IF EXISTS `cmf_auth_rule`;
CREATE TABLE `cmf_auth_rule`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '规则id,自增主键',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否有效(0:无效,1:有效)',
  `app` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '规则所属app',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '权限规则分类，请加应用前缀,如admin_',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '规则唯一英文标识,全小写',
  `param` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '额外url参数',
  `title` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '规则描述',
  `condition` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '规则附加条件',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE,
  INDEX `module`(`app`, `status`, `type`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 193 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '权限规则表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_auth_rule
-- ----------------------------
INSERT INTO `cmf_auth_rule` VALUES (1, 1, 'admin', 'admin_url', 'admin/Hook/index', '', '钩子管理', '');
INSERT INTO `cmf_auth_rule` VALUES (2, 1, 'admin', 'admin_url', 'admin/Hook/plugins', '', '钩子插件管理', '');
INSERT INTO `cmf_auth_rule` VALUES (3, 1, 'admin', 'admin_url', 'admin/Hook/pluginListOrder', '', '钩子插件排序', '');
INSERT INTO `cmf_auth_rule` VALUES (4, 1, 'admin', 'admin_url', 'admin/Hook/sync', '', '同步钩子', '');
INSERT INTO `cmf_auth_rule` VALUES (5, 1, 'admin', 'admin_url', 'admin/Link/index', '', '友情链接', '');
INSERT INTO `cmf_auth_rule` VALUES (6, 1, 'admin', 'admin_url', 'admin/Link/add', '', '添加友情链接', '');
INSERT INTO `cmf_auth_rule` VALUES (7, 1, 'admin', 'admin_url', 'admin/Link/addPost', '', '添加友情链接提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (8, 1, 'admin', 'admin_url', 'admin/Link/edit', '', '编辑友情链接', '');
INSERT INTO `cmf_auth_rule` VALUES (9, 1, 'admin', 'admin_url', 'admin/Link/editPost', '', '编辑友情链接提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (10, 1, 'admin', 'admin_url', 'admin/Link/delete', '', '删除友情链接', '');
INSERT INTO `cmf_auth_rule` VALUES (11, 1, 'admin', 'admin_url', 'admin/Link/listOrder', '', '友情链接排序', '');
INSERT INTO `cmf_auth_rule` VALUES (12, 1, 'admin', 'admin_url', 'admin/Link/toggle', '', '友情链接显示隐藏', '');
INSERT INTO `cmf_auth_rule` VALUES (13, 1, 'admin', 'admin_url', 'admin/Mailer/index', '', '邮箱配置', '');
INSERT INTO `cmf_auth_rule` VALUES (14, 1, 'admin', 'admin_url', 'admin/Mailer/indexPost', '', '邮箱配置提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (15, 1, 'admin', 'admin_url', 'admin/Mailer/template', '', '邮件模板', '');
INSERT INTO `cmf_auth_rule` VALUES (16, 1, 'admin', 'admin_url', 'admin/Mailer/templatePost', '', '邮件模板提交', '');
INSERT INTO `cmf_auth_rule` VALUES (17, 1, 'admin', 'admin_url', 'admin/Mailer/test', '', '邮件发送测试', '');
INSERT INTO `cmf_auth_rule` VALUES (18, 1, 'admin', 'admin_url', 'admin/Menu/index', '', '后台菜单', '');
INSERT INTO `cmf_auth_rule` VALUES (19, 1, 'admin', 'admin_url', 'admin/Menu/lists', '', '所有菜单', '');
INSERT INTO `cmf_auth_rule` VALUES (20, 1, 'admin', 'admin_url', 'admin/Menu/add', '', '后台菜单添加', '');
INSERT INTO `cmf_auth_rule` VALUES (21, 1, 'admin', 'admin_url', 'admin/Menu/addPost', '', '后台菜单添加提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (22, 1, 'admin', 'admin_url', 'admin/Menu/edit', '', '后台菜单编辑', '');
INSERT INTO `cmf_auth_rule` VALUES (23, 1, 'admin', 'admin_url', 'admin/Menu/editPost', '', '后台菜单编辑提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (24, 1, 'admin', 'admin_url', 'admin/Menu/delete', '', '后台菜单删除', '');
INSERT INTO `cmf_auth_rule` VALUES (25, 1, 'admin', 'admin_url', 'admin/Menu/listOrder', '', '后台菜单排序', '');
INSERT INTO `cmf_auth_rule` VALUES (26, 1, 'admin', 'admin_url', 'admin/Menu/getActions', '', '导入新后台菜单', '');
INSERT INTO `cmf_auth_rule` VALUES (27, 1, 'admin', 'admin_url', 'admin/Nav/index', '', '导航管理', '');
INSERT INTO `cmf_auth_rule` VALUES (28, 1, 'admin', 'admin_url', 'admin/Nav/add', '', '添加导航', '');
INSERT INTO `cmf_auth_rule` VALUES (29, 1, 'admin', 'admin_url', 'admin/Nav/addPost', '', '添加导航提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (30, 1, 'admin', 'admin_url', 'admin/Nav/edit', '', '编辑导航', '');
INSERT INTO `cmf_auth_rule` VALUES (31, 1, 'admin', 'admin_url', 'admin/Nav/editPost', '', '编辑导航提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (32, 1, 'admin', 'admin_url', 'admin/Nav/delete', '', '删除导航', '');
INSERT INTO `cmf_auth_rule` VALUES (33, 1, 'admin', 'admin_url', 'admin/NavMenu/index', '', '导航菜单', '');
INSERT INTO `cmf_auth_rule` VALUES (34, 1, 'admin', 'admin_url', 'admin/NavMenu/add', '', '添加导航菜单', '');
INSERT INTO `cmf_auth_rule` VALUES (35, 1, 'admin', 'admin_url', 'admin/NavMenu/addPost', '', '添加导航菜单提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (36, 1, 'admin', 'admin_url', 'admin/NavMenu/edit', '', '编辑导航菜单', '');
INSERT INTO `cmf_auth_rule` VALUES (37, 1, 'admin', 'admin_url', 'admin/NavMenu/editPost', '', '编辑导航菜单提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (38, 1, 'admin', 'admin_url', 'admin/NavMenu/delete', '', '删除导航菜单', '');
INSERT INTO `cmf_auth_rule` VALUES (39, 1, 'admin', 'admin_url', 'admin/NavMenu/listOrder', '', '导航菜单排序', '');
INSERT INTO `cmf_auth_rule` VALUES (40, 1, 'admin', 'admin_url', 'admin/Plugin/default', '', '插件中心', '');
INSERT INTO `cmf_auth_rule` VALUES (41, 1, 'admin', 'admin_url', 'admin/Plugin/index', '', '插件列表', '');
INSERT INTO `cmf_auth_rule` VALUES (42, 1, 'admin', 'admin_url', 'admin/Plugin/toggle', '', '插件启用禁用', '');
INSERT INTO `cmf_auth_rule` VALUES (43, 1, 'admin', 'admin_url', 'admin/Plugin/setting', '', '插件设置', '');
INSERT INTO `cmf_auth_rule` VALUES (44, 1, 'admin', 'admin_url', 'admin/Plugin/settingPost', '', '插件设置提交', '');
INSERT INTO `cmf_auth_rule` VALUES (45, 1, 'admin', 'admin_url', 'admin/Plugin/install', '', '插件安装', '');
INSERT INTO `cmf_auth_rule` VALUES (46, 1, 'admin', 'admin_url', 'admin/Plugin/update', '', '插件更新', '');
INSERT INTO `cmf_auth_rule` VALUES (47, 1, 'admin', 'admin_url', 'admin/Plugin/uninstall', '', '卸载插件', '');
INSERT INTO `cmf_auth_rule` VALUES (48, 1, 'admin', 'admin_url', 'admin/Rbac/index', '', '角色管理', '');
INSERT INTO `cmf_auth_rule` VALUES (49, 1, 'admin', 'admin_url', 'admin/Rbac/roleAdd', '', '添加角色', '');
INSERT INTO `cmf_auth_rule` VALUES (50, 1, 'admin', 'admin_url', 'admin/Rbac/roleAddPost', '', '添加角色提交', '');
INSERT INTO `cmf_auth_rule` VALUES (51, 1, 'admin', 'admin_url', 'admin/Rbac/roleEdit', '', '编辑角色', '');
INSERT INTO `cmf_auth_rule` VALUES (52, 1, 'admin', 'admin_url', 'admin/Rbac/roleEditPost', '', '编辑角色提交', '');
INSERT INTO `cmf_auth_rule` VALUES (53, 1, 'admin', 'admin_url', 'admin/Rbac/roleDelete', '', '删除角色', '');
INSERT INTO `cmf_auth_rule` VALUES (54, 1, 'admin', 'admin_url', 'admin/Rbac/authorize', '', '设置角色权限', '');
INSERT INTO `cmf_auth_rule` VALUES (55, 1, 'admin', 'admin_url', 'admin/Rbac/authorizePost', '', '角色授权提交', '');
INSERT INTO `cmf_auth_rule` VALUES (56, 1, 'admin', 'admin_url', 'admin/RecycleBin/index', '', '回收站', '');
INSERT INTO `cmf_auth_rule` VALUES (57, 1, 'admin', 'admin_url', 'admin/RecycleBin/restore', '', '回收站还原', '');
INSERT INTO `cmf_auth_rule` VALUES (58, 1, 'admin', 'admin_url', 'admin/RecycleBin/delete', '', '回收站彻底删除', '');
INSERT INTO `cmf_auth_rule` VALUES (59, 1, 'admin', 'admin_url', 'admin/Route/index', '', 'URL美化', '');
INSERT INTO `cmf_auth_rule` VALUES (60, 1, 'admin', 'admin_url', 'admin/Route/add', '', '添加路由规则', '');
INSERT INTO `cmf_auth_rule` VALUES (61, 1, 'admin', 'admin_url', 'admin/Route/addPost', '', '添加路由规则提交', '');
INSERT INTO `cmf_auth_rule` VALUES (62, 1, 'admin', 'admin_url', 'admin/Route/edit', '', '路由规则编辑', '');
INSERT INTO `cmf_auth_rule` VALUES (63, 1, 'admin', 'admin_url', 'admin/Route/editPost', '', '路由规则编辑提交', '');
INSERT INTO `cmf_auth_rule` VALUES (64, 1, 'admin', 'admin_url', 'admin/Route/delete', '', '路由规则删除', '');
INSERT INTO `cmf_auth_rule` VALUES (65, 1, 'admin', 'admin_url', 'admin/Route/ban', '', '路由规则禁用', '');
INSERT INTO `cmf_auth_rule` VALUES (66, 1, 'admin', 'admin_url', 'admin/Route/open', '', '路由规则启用', '');
INSERT INTO `cmf_auth_rule` VALUES (67, 1, 'admin', 'admin_url', 'admin/Route/listOrder', '', '路由规则排序', '');
INSERT INTO `cmf_auth_rule` VALUES (68, 1, 'admin', 'admin_url', 'admin/Route/select', '', '选择URL', '');
INSERT INTO `cmf_auth_rule` VALUES (69, 1, 'admin', 'admin_url', 'admin/Setting/default', '', '设置', '');
INSERT INTO `cmf_auth_rule` VALUES (70, 1, 'admin', 'admin_url', 'admin/Setting/site', '', '网站信息', '');
INSERT INTO `cmf_auth_rule` VALUES (71, 1, 'admin', 'admin_url', 'admin/Setting/sitePost', '', '网站信息设置提交', '');
INSERT INTO `cmf_auth_rule` VALUES (72, 1, 'admin', 'admin_url', 'admin/Setting/password', '', '密码修改', '');
INSERT INTO `cmf_auth_rule` VALUES (73, 1, 'admin', 'admin_url', 'admin/Setting/passwordPost', '', '密码修改提交', '');
INSERT INTO `cmf_auth_rule` VALUES (74, 1, 'admin', 'admin_url', 'admin/Setting/upload', '', '上传设置', '');
INSERT INTO `cmf_auth_rule` VALUES (75, 1, 'admin', 'admin_url', 'admin/Setting/uploadPost', '', '上传设置提交', '');
INSERT INTO `cmf_auth_rule` VALUES (76, 1, 'admin', 'admin_url', 'admin/Setting/clearCache', '', '清除缓存', '');
INSERT INTO `cmf_auth_rule` VALUES (77, 1, 'admin', 'admin_url', 'admin/Slide/index', '', '幻灯片管理', '');
INSERT INTO `cmf_auth_rule` VALUES (78, 1, 'admin', 'admin_url', 'admin/Slide/add', '', '添加幻灯片', '');
INSERT INTO `cmf_auth_rule` VALUES (79, 1, 'admin', 'admin_url', 'admin/Slide/addPost', '', '添加幻灯片提交', '');
INSERT INTO `cmf_auth_rule` VALUES (80, 1, 'admin', 'admin_url', 'admin/Slide/edit', '', '编辑幻灯片', '');
INSERT INTO `cmf_auth_rule` VALUES (81, 1, 'admin', 'admin_url', 'admin/Slide/editPost', '', '编辑幻灯片提交', '');
INSERT INTO `cmf_auth_rule` VALUES (82, 1, 'admin', 'admin_url', 'admin/Slide/delete', '', '删除幻灯片', '');
INSERT INTO `cmf_auth_rule` VALUES (83, 1, 'admin', 'admin_url', 'admin/SlideItem/index', '', '幻灯片页面列表', '');
INSERT INTO `cmf_auth_rule` VALUES (84, 1, 'admin', 'admin_url', 'admin/SlideItem/add', '', '幻灯片页面添加', '');
INSERT INTO `cmf_auth_rule` VALUES (85, 1, 'admin', 'admin_url', 'admin/SlideItem/addPost', '', '幻灯片页面添加提交', '');
INSERT INTO `cmf_auth_rule` VALUES (86, 1, 'admin', 'admin_url', 'admin/SlideItem/edit', '', '幻灯片页面编辑', '');
INSERT INTO `cmf_auth_rule` VALUES (87, 1, 'admin', 'admin_url', 'admin/SlideItem/editPost', '', '幻灯片页面编辑提交', '');
INSERT INTO `cmf_auth_rule` VALUES (88, 1, 'admin', 'admin_url', 'admin/SlideItem/delete', '', '幻灯片页面删除', '');
INSERT INTO `cmf_auth_rule` VALUES (89, 1, 'admin', 'admin_url', 'admin/SlideItem/ban', '', '幻灯片页面隐藏', '');
INSERT INTO `cmf_auth_rule` VALUES (90, 1, 'admin', 'admin_url', 'admin/SlideItem/cancelBan', '', '幻灯片页面显示', '');
INSERT INTO `cmf_auth_rule` VALUES (91, 1, 'admin', 'admin_url', 'admin/SlideItem/listOrder', '', '幻灯片页面排序', '');
INSERT INTO `cmf_auth_rule` VALUES (92, 1, 'admin', 'admin_url', 'admin/Storage/index', '', '文件存储', '');
INSERT INTO `cmf_auth_rule` VALUES (93, 1, 'admin', 'admin_url', 'admin/Storage/settingPost', '', '文件存储设置提交', '');
INSERT INTO `cmf_auth_rule` VALUES (94, 1, 'admin', 'admin_url', 'admin/Theme/index', '', '模板管理', '');
INSERT INTO `cmf_auth_rule` VALUES (95, 1, 'admin', 'admin_url', 'admin/Theme/install', '', '安装模板', '');
INSERT INTO `cmf_auth_rule` VALUES (96, 1, 'admin', 'admin_url', 'admin/Theme/uninstall', '', '卸载模板', '');
INSERT INTO `cmf_auth_rule` VALUES (97, 1, 'admin', 'admin_url', 'admin/Theme/installTheme', '', '模板安装', '');
INSERT INTO `cmf_auth_rule` VALUES (98, 1, 'admin', 'admin_url', 'admin/Theme/update', '', '模板更新', '');
INSERT INTO `cmf_auth_rule` VALUES (99, 1, 'admin', 'admin_url', 'admin/Theme/active', '', '启用模板', '');
INSERT INTO `cmf_auth_rule` VALUES (100, 1, 'admin', 'admin_url', 'admin/Theme/files', '', '模板文件列表', '');
INSERT INTO `cmf_auth_rule` VALUES (101, 1, 'admin', 'admin_url', 'admin/Theme/fileSetting', '', '模板文件设置', '');
INSERT INTO `cmf_auth_rule` VALUES (102, 1, 'admin', 'admin_url', 'admin/Theme/fileArrayData', '', '模板文件数组数据列表', '');
INSERT INTO `cmf_auth_rule` VALUES (103, 1, 'admin', 'admin_url', 'admin/Theme/fileArrayDataEdit', '', '模板文件数组数据添加编辑', '');
INSERT INTO `cmf_auth_rule` VALUES (104, 1, 'admin', 'admin_url', 'admin/Theme/fileArrayDataEditPost', '', '模板文件数组数据添加编辑提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (105, 1, 'admin', 'admin_url', 'admin/Theme/fileArrayDataDelete', '', '模板文件数组数据删除', '');
INSERT INTO `cmf_auth_rule` VALUES (106, 1, 'admin', 'admin_url', 'admin/Theme/settingPost', '', '模板文件编辑提交保存', '');
INSERT INTO `cmf_auth_rule` VALUES (107, 1, 'admin', 'admin_url', 'admin/Theme/dataSource', '', '模板文件设置数据源', '');
INSERT INTO `cmf_auth_rule` VALUES (108, 1, 'admin', 'admin_url', 'admin/Theme/design', '', '模板设计', '');
INSERT INTO `cmf_auth_rule` VALUES (109, 1, 'admin', 'admin_url', 'admin/User/default', '', '管理组', '');
INSERT INTO `cmf_auth_rule` VALUES (110, 1, 'admin', 'admin_url', 'admin/User/index', '', '管理员', '');
INSERT INTO `cmf_auth_rule` VALUES (111, 1, 'admin', 'admin_url', 'admin/User/add', '', '管理员添加', '');
INSERT INTO `cmf_auth_rule` VALUES (112, 1, 'admin', 'admin_url', 'admin/User/addPost', '', '管理员添加提交', '');
INSERT INTO `cmf_auth_rule` VALUES (113, 1, 'admin', 'admin_url', 'admin/User/edit', '', '管理员编辑', '');
INSERT INTO `cmf_auth_rule` VALUES (114, 1, 'admin', 'admin_url', 'admin/User/editPost', '', '管理员编辑提交', '');
INSERT INTO `cmf_auth_rule` VALUES (115, 1, 'admin', 'admin_url', 'admin/User/userInfo', '', '个人信息', '');
INSERT INTO `cmf_auth_rule` VALUES (116, 1, 'admin', 'admin_url', 'admin/User/userInfoPost', '', '管理员个人信息修改提交', '');
INSERT INTO `cmf_auth_rule` VALUES (117, 1, 'admin', 'admin_url', 'admin/User/delete', '', '管理员删除', '');
INSERT INTO `cmf_auth_rule` VALUES (118, 1, 'admin', 'admin_url', 'admin/User/ban', '', '停用管理员', '');
INSERT INTO `cmf_auth_rule` VALUES (119, 1, 'admin', 'admin_url', 'admin/User/cancelBan', '', '启用管理员', '');
INSERT INTO `cmf_auth_rule` VALUES (120, 1, 'user', 'admin_url', 'user/AdminAsset/index', '', '资源管理', '');
INSERT INTO `cmf_auth_rule` VALUES (121, 1, 'user', 'admin_url', 'user/AdminAsset/delete', '', '删除文件', '');
INSERT INTO `cmf_auth_rule` VALUES (122, 1, 'user', 'admin_url', 'user/AdminIndex/default', '', '用户管理', '');
INSERT INTO `cmf_auth_rule` VALUES (123, 1, 'user', 'admin_url', 'user/AdminIndex/default1', '', '用户组', '');
INSERT INTO `cmf_auth_rule` VALUES (124, 1, 'user', 'admin_url', 'user/AdminIndex/index', '', '本站用户', '');
INSERT INTO `cmf_auth_rule` VALUES (125, 1, 'user', 'admin_url', 'user/AdminIndex/ban', '', '本站用户拉黑', '');
INSERT INTO `cmf_auth_rule` VALUES (126, 1, 'user', 'admin_url', 'user/AdminIndex/cancelBan', '', '本站用户启用', '');
INSERT INTO `cmf_auth_rule` VALUES (127, 1, 'user', 'admin_url', 'user/AdminOauth/index', '', '第三方用户', '');
INSERT INTO `cmf_auth_rule` VALUES (128, 1, 'user', 'admin_url', 'user/AdminOauth/delete', '', '删除第三方用户绑定', '');
INSERT INTO `cmf_auth_rule` VALUES (129, 1, 'user', 'admin_url', 'user/AdminUserAction/index', '', '用户操作管理', '');
INSERT INTO `cmf_auth_rule` VALUES (130, 1, 'user', 'admin_url', 'user/AdminUserAction/edit', '', '编辑用户操作', '');
INSERT INTO `cmf_auth_rule` VALUES (131, 1, 'user', 'admin_url', 'user/AdminUserAction/editPost', '', '编辑用户操作提交', '');
INSERT INTO `cmf_auth_rule` VALUES (132, 1, 'user', 'admin_url', 'user/AdminUserAction/sync', '', '同步用户操作', '');
INSERT INTO `cmf_auth_rule` VALUES (162, 1, 'portal', 'admin_url', 'portal/AdminArticle/index', '', '文章管理', '');
INSERT INTO `cmf_auth_rule` VALUES (163, 1, 'portal', 'admin_url', 'portal/AdminArticle/add', '', '添加文章', '');
INSERT INTO `cmf_auth_rule` VALUES (164, 1, 'portal', 'admin_url', 'portal/AdminArticle/addPost', '', '添加文章提交', '');
INSERT INTO `cmf_auth_rule` VALUES (165, 1, 'portal', 'admin_url', 'portal/AdminArticle/edit', '', '编辑文章', '');
INSERT INTO `cmf_auth_rule` VALUES (166, 1, 'portal', 'admin_url', 'portal/AdminArticle/editPost', '', '编辑文章提交', '');
INSERT INTO `cmf_auth_rule` VALUES (167, 1, 'portal', 'admin_url', 'portal/AdminArticle/delete', '', '文章删除', '');
INSERT INTO `cmf_auth_rule` VALUES (168, 1, 'portal', 'admin_url', 'portal/AdminArticle/publish', '', '文章发布', '');
INSERT INTO `cmf_auth_rule` VALUES (169, 1, 'portal', 'admin_url', 'portal/AdminArticle/top', '', '文章置顶', '');
INSERT INTO `cmf_auth_rule` VALUES (170, 1, 'portal', 'admin_url', 'portal/AdminArticle/recommend', '', '文章推荐', '');
INSERT INTO `cmf_auth_rule` VALUES (171, 1, 'portal', 'admin_url', 'portal/AdminArticle/listOrder', '', '文章排序', '');
INSERT INTO `cmf_auth_rule` VALUES (172, 1, 'portal', 'admin_url', 'portal/AdminCategory/index', '', '分类管理', '');
INSERT INTO `cmf_auth_rule` VALUES (173, 1, 'portal', 'admin_url', 'portal/AdminCategory/add', '', '添加文章分类', '');
INSERT INTO `cmf_auth_rule` VALUES (174, 1, 'portal', 'admin_url', 'portal/AdminCategory/addPost', '', '添加文章分类提交', '');
INSERT INTO `cmf_auth_rule` VALUES (175, 1, 'portal', 'admin_url', 'portal/AdminCategory/edit', '', '编辑文章分类', '');
INSERT INTO `cmf_auth_rule` VALUES (176, 1, 'portal', 'admin_url', 'portal/AdminCategory/editPost', '', '编辑文章分类提交', '');
INSERT INTO `cmf_auth_rule` VALUES (177, 1, 'portal', 'admin_url', 'portal/AdminCategory/select', '', '文章分类选择对话框', '');
INSERT INTO `cmf_auth_rule` VALUES (178, 1, 'portal', 'admin_url', 'portal/AdminCategory/listOrder', '', '文章分类排序', '');
INSERT INTO `cmf_auth_rule` VALUES (179, 1, 'portal', 'admin_url', 'portal/AdminCategory/toggle', '', '文章分类显示隐藏', '');
INSERT INTO `cmf_auth_rule` VALUES (180, 1, 'portal', 'admin_url', 'portal/AdminCategory/delete', '', '删除文章分类', '');
INSERT INTO `cmf_auth_rule` VALUES (181, 1, 'portal', 'admin_url', 'portal/AdminIndex/default', '', '门户管理', '');
INSERT INTO `cmf_auth_rule` VALUES (182, 1, 'portal', 'admin_url', 'portal/AdminPage/index', '', '页面管理', '');
INSERT INTO `cmf_auth_rule` VALUES (183, 1, 'portal', 'admin_url', 'portal/AdminPage/add', '', '添加页面', '');
INSERT INTO `cmf_auth_rule` VALUES (184, 1, 'portal', 'admin_url', 'portal/AdminPage/addPost', '', '添加页面提交', '');
INSERT INTO `cmf_auth_rule` VALUES (185, 1, 'portal', 'admin_url', 'portal/AdminPage/edit', '', '编辑页面', '');
INSERT INTO `cmf_auth_rule` VALUES (186, 1, 'portal', 'admin_url', 'portal/AdminPage/editPost', '', '编辑页面提交', '');
INSERT INTO `cmf_auth_rule` VALUES (187, 1, 'portal', 'admin_url', 'portal/AdminPage/delete', '', '删除页面', '');
INSERT INTO `cmf_auth_rule` VALUES (188, 1, 'portal', 'admin_url', 'portal/AdminTag/index', '', '文章标签', '');
INSERT INTO `cmf_auth_rule` VALUES (189, 1, 'portal', 'admin_url', 'portal/AdminTag/add', '', '添加文章标签', '');
INSERT INTO `cmf_auth_rule` VALUES (190, 1, 'portal', 'admin_url', 'portal/AdminTag/addPost', '', '添加文章标签提交', '');
INSERT INTO `cmf_auth_rule` VALUES (191, 1, 'portal', 'admin_url', 'portal/AdminTag/upStatus', '', '更新标签状态', '');
INSERT INTO `cmf_auth_rule` VALUES (192, 1, 'portal', 'admin_url', 'portal/AdminTag/delete', '', '删除文章标签', '');

-- ----------------------------
-- Table structure for cmf_comment
-- ----------------------------
DROP TABLE IF EXISTS `cmf_comment`;
CREATE TABLE `cmf_comment`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '被回复的评论id',
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '发表评论的用户id',
  `to_user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '被评论的用户id',
  `object_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '评论内容 id',
  `like_count` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '点赞数',
  `dislike_count` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '不喜欢数',
  `floor` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '楼层数',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '评论时间',
  `delete_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态,1:已审核,0:未审核',
  `type` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '评论类型；1实名评论',
  `table_name` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '评论内容所在表，不带表前缀',
  `full_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '评论者昵称',
  `email` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '评论者邮箱',
  `path` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '层级关系',
  `url` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '原文地址',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '评论内容',
  `more` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '扩展属性',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `table_id_status`(`table_name`, `object_id`, `status`) USING BTREE,
  INDEX `object_id`(`object_id`) USING BTREE,
  INDEX `status`(`status`) USING BTREE,
  INDEX `parent_id`(`parent_id`) USING BTREE,
  INDEX `create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '评论表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_comment
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_hook
-- ----------------------------
DROP TABLE IF EXISTS `cmf_hook`;
CREATE TABLE `cmf_hook`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '钩子类型(1:系统钩子;2:应用钩子;3:模板钩子;4:后台模板钩子)',
  `once` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否只允许一个插件运行(0:多个;1:一个)',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '钩子名称',
  `hook` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '钩子',
  `app` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '应用名(只有应用钩子才用)',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 72 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统钩子表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_hook
-- ----------------------------
INSERT INTO `cmf_hook` VALUES (2, 1, 0, '应用开始', 'app_begin', 'cmf', '应用开始');
INSERT INTO `cmf_hook` VALUES (3, 1, 0, '模块初始化', 'module_init', 'cmf', '模块初始化');
INSERT INTO `cmf_hook` VALUES (4, 1, 0, '控制器开始', 'action_begin', 'cmf', '控制器开始');
INSERT INTO `cmf_hook` VALUES (5, 1, 0, '视图输出过滤', 'view_filter', 'cmf', '视图输出过滤');
INSERT INTO `cmf_hook` VALUES (6, 1, 0, '应用结束', 'app_end', 'cmf', '应用结束');
INSERT INTO `cmf_hook` VALUES (7, 1, 0, '日志write方法', 'log_write', 'cmf', '日志write方法');
INSERT INTO `cmf_hook` VALUES (8, 1, 0, '输出结束', 'response_end', 'cmf', '输出结束');
INSERT INTO `cmf_hook` VALUES (9, 1, 0, '后台控制器初始化', 'admin_init', 'cmf', '后台控制器初始化');
INSERT INTO `cmf_hook` VALUES (10, 1, 0, '前台控制器初始化', 'home_init', 'cmf', '前台控制器初始化');
INSERT INTO `cmf_hook` VALUES (11, 1, 1, '发送手机验证码', 'send_mobile_verification_code', 'cmf', '发送手机验证码');
INSERT INTO `cmf_hook` VALUES (12, 3, 0, '模板 body标签开始', 'body_start', '', '模板 body标签开始');
INSERT INTO `cmf_hook` VALUES (13, 3, 0, '模板 head标签结束前', 'before_head_end', '', '模板 head标签结束前');
INSERT INTO `cmf_hook` VALUES (14, 3, 0, '模板底部开始', 'footer_start', '', '模板底部开始');
INSERT INTO `cmf_hook` VALUES (15, 3, 0, '模板底部开始之前', 'before_footer', '', '模板底部开始之前');
INSERT INTO `cmf_hook` VALUES (16, 3, 0, '模板底部结束之前', 'before_footer_end', '', '模板底部结束之前');
INSERT INTO `cmf_hook` VALUES (17, 3, 0, '模板 body 标签结束之前', 'before_body_end', '', '模板 body 标签结束之前');
INSERT INTO `cmf_hook` VALUES (18, 3, 0, '模板左边栏开始', 'left_sidebar_start', '', '模板左边栏开始');
INSERT INTO `cmf_hook` VALUES (19, 3, 0, '模板左边栏结束之前', 'before_left_sidebar_end', '', '模板左边栏结束之前');
INSERT INTO `cmf_hook` VALUES (20, 3, 0, '模板右边栏开始', 'right_sidebar_start', '', '模板右边栏开始');
INSERT INTO `cmf_hook` VALUES (21, 3, 0, '模板右边栏结束之前', 'before_right_sidebar_end', '', '模板右边栏结束之前');
INSERT INTO `cmf_hook` VALUES (22, 3, 1, '评论区', 'comment', '', '评论区');
INSERT INTO `cmf_hook` VALUES (23, 3, 1, '留言区', 'guestbook', '', '留言区');
INSERT INTO `cmf_hook` VALUES (24, 2, 0, '后台首页仪表盘', 'admin_dashboard', 'admin', '后台首页仪表盘');
INSERT INTO `cmf_hook` VALUES (25, 4, 0, '后台模板 head标签结束前', 'admin_before_head_end', '', '后台模板 head标签结束前');
INSERT INTO `cmf_hook` VALUES (26, 4, 0, '后台模板 body 标签结束之前', 'admin_before_body_end', '', '后台模板 body 标签结束之前');
INSERT INTO `cmf_hook` VALUES (27, 2, 0, '后台登录页面', 'admin_login', 'admin', '后台登录页面');
INSERT INTO `cmf_hook` VALUES (28, 1, 1, '前台模板切换', 'switch_theme', 'cmf', '前台模板切换');
INSERT INTO `cmf_hook` VALUES (29, 3, 0, '主要内容之后', 'after_content', '', '主要内容之后');
INSERT INTO `cmf_hook` VALUES (32, 2, 1, '获取上传界面', 'fetch_upload_view', 'user', '获取上传界面');
INSERT INTO `cmf_hook` VALUES (33, 3, 0, '主要内容之前', 'before_content', 'cmf', '主要内容之前');
INSERT INTO `cmf_hook` VALUES (34, 1, 0, '日志写入完成', 'log_write_done', 'cmf', '日志写入完成');
INSERT INTO `cmf_hook` VALUES (35, 1, 1, '后台模板切换', 'switch_admin_theme', 'cmf', '后台模板切换');
INSERT INTO `cmf_hook` VALUES (36, 1, 1, '验证码图片', 'captcha_image', 'cmf', '验证码图片');
INSERT INTO `cmf_hook` VALUES (37, 2, 1, '后台模板设计界面', 'admin_theme_design_view', 'admin', '后台模板设计界面');
INSERT INTO `cmf_hook` VALUES (38, 2, 1, '后台设置网站信息界面', 'admin_setting_site_view', 'admin', '后台设置网站信息界面');
INSERT INTO `cmf_hook` VALUES (39, 2, 1, '后台清除缓存界面', 'admin_setting_clear_cache_view', 'admin', '后台清除缓存界面');
INSERT INTO `cmf_hook` VALUES (40, 2, 1, '后台导航管理界面', 'admin_nav_index_view', 'admin', '后台导航管理界面');
INSERT INTO `cmf_hook` VALUES (41, 2, 1, '后台友情链接管理界面', 'admin_link_index_view', 'admin', '后台友情链接管理界面');
INSERT INTO `cmf_hook` VALUES (42, 2, 1, '后台幻灯片管理界面', 'admin_slide_index_view', 'admin', '后台幻灯片管理界面');
INSERT INTO `cmf_hook` VALUES (43, 2, 1, '后台管理员列表界面', 'admin_user_index_view', 'admin', '后台管理员列表界面');
INSERT INTO `cmf_hook` VALUES (44, 2, 1, '后台角色管理界面', 'admin_rbac_index_view', 'admin', '后台角色管理界面');
INSERT INTO `cmf_hook` VALUES (49, 2, 1, '用户管理本站用户列表界面', 'user_admin_index_view', 'user', '用户管理本站用户列表界面');
INSERT INTO `cmf_hook` VALUES (50, 2, 1, '资源管理列表界面', 'user_admin_asset_index_view', 'user', '资源管理列表界面');
INSERT INTO `cmf_hook` VALUES (51, 2, 1, '用户管理第三方用户列表界面', 'user_admin_oauth_index_view', 'user', '用户管理第三方用户列表界面');
INSERT INTO `cmf_hook` VALUES (52, 2, 1, '后台首页界面', 'admin_index_index_view', 'admin', '后台首页界面');
INSERT INTO `cmf_hook` VALUES (53, 2, 1, '后台回收站界面', 'admin_recycle_bin_index_view', 'admin', '后台回收站界面');
INSERT INTO `cmf_hook` VALUES (54, 2, 1, '后台菜单管理界面', 'admin_menu_index_view', 'admin', '后台菜单管理界面');
INSERT INTO `cmf_hook` VALUES (55, 2, 1, '后台自定义登录是否开启钩子', 'admin_custom_login_open', 'admin', '后台自定义登录是否开启钩子');
INSERT INTO `cmf_hook` VALUES (64, 2, 1, '后台幻灯片页面列表界面', 'admin_slide_item_index_view', 'admin', '后台幻灯片页面列表界面');
INSERT INTO `cmf_hook` VALUES (65, 2, 1, '后台幻灯片页面添加界面', 'admin_slide_item_add_view', 'admin', '后台幻灯片页面添加界面');
INSERT INTO `cmf_hook` VALUES (66, 2, 1, '后台幻灯片页面编辑界面', 'admin_slide_item_edit_view', 'admin', '后台幻灯片页面编辑界面');
INSERT INTO `cmf_hook` VALUES (67, 2, 1, '后台管理员添加界面', 'admin_user_add_view', 'admin', '后台管理员添加界面');
INSERT INTO `cmf_hook` VALUES (68, 2, 1, '后台管理员编辑界面', 'admin_user_edit_view', 'admin', '后台管理员编辑界面');
INSERT INTO `cmf_hook` VALUES (69, 2, 1, '后台角色添加界面', 'admin_rbac_role_add_view', 'admin', '后台角色添加界面');
INSERT INTO `cmf_hook` VALUES (70, 2, 1, '后台角色编辑界面', 'admin_rbac_role_edit_view', 'admin', '后台角色编辑界面');
INSERT INTO `cmf_hook` VALUES (71, 2, 1, '后台角色授权界面', 'admin_rbac_authorize_view', 'admin', '后台角色授权界面');

-- ----------------------------
-- Table structure for cmf_hook_plugin
-- ----------------------------
DROP TABLE IF EXISTS `cmf_hook_plugin`;
CREATE TABLE `cmf_hook_plugin`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '状态(0:禁用,1:启用)',
  `hook` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '钩子名',
  `plugin` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '插件',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统钩子插件表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_hook_plugin
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_link
-- ----------------------------
DROP TABLE IF EXISTS `cmf_link`;
CREATE TABLE `cmf_link`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态;1:显示;0:不显示',
  `rating` int(11) NOT NULL DEFAULT 0 COMMENT '友情链接评级',
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '友情链接描述',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '友情链接地址',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '友情链接名称',
  `image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '友情链接图标',
  `target` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '友情链接打开方式',
  `rel` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '链接与网站的关系',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '友情链接表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_link
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_nav
-- ----------------------------
DROP TABLE IF EXISTS `cmf_nav`;
CREATE TABLE `cmf_nav`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `is_main` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否为主导航;1:是;0:不是',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '导航位置名称',
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '前台导航位置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_nav
-- ----------------------------
INSERT INTO `cmf_nav` VALUES (1, 1, '主导航', '主导航');
INSERT INTO `cmf_nav` VALUES (2, 0, '底部导航', '');

-- ----------------------------
-- Table structure for cmf_nav_menu
-- ----------------------------
DROP TABLE IF EXISTS `cmf_nav_menu`;
CREATE TABLE `cmf_nav_menu`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nav_id` int(11) NOT NULL COMMENT '导航 id',
  `parent_id` int(11) NOT NULL COMMENT '父 id',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态;1:显示;0:隐藏',
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '菜单名称',
  `target` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '打开方式',
  `href` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '链接',
  `icon` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '图标',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '层级关系',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '前台导航菜单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_nav_menu
-- ----------------------------
INSERT INTO `cmf_nav_menu` VALUES (1, 1, 0, 1, 0, '首页', '', 'home', '', '0-1');

-- ----------------------------
-- Table structure for cmf_option
-- ----------------------------
DROP TABLE IF EXISTS `cmf_option`;
CREATE TABLE `cmf_option`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `autoload` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '是否自动加载;1:自动加载;0:不自动加载',
  `option_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '配置名',
  `option_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '配置值',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `option_name`(`option_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '全站配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_option
-- ----------------------------
INSERT INTO `cmf_option` VALUES (1, 1, 'site_info', '{\"site_name\":\"ThinkCMF\\u5185\\u5bb9\\u7ba1\\u7406\\u6846\\u67b6\",\"site_seo_title\":\"ThinkCMF\\u5185\\u5bb9\\u7ba1\\u7406\\u6846\\u67b6\",\"site_seo_keywords\":\"ThinkCMF,php,\\u5185\\u5bb9\\u7ba1\\u7406\\u6846\\u67b6,cmf,cms,\\u7b80\\u7ea6\\u98ce, simplewind,framework\",\"site_seo_description\":\"ThinkCMF\\u662f\\u7b80\\u7ea6\\u98ce\\u7f51\\u7edc\\u79d1\\u6280\\u53d1\\u5e03\\u7684\\u4e00\\u6b3e\\u7528\\u4e8e\\u5feb\\u901f\\u5f00\\u53d1\\u7684\\u5185\\u5bb9\\u7ba1\\u7406\\u6846\\u67b6\",\"site_icp\":\"\\u4eacICP\\u590718053426\\u53f7\",\"site_gwa\":\"\\u79d1\\u6280\\u5927\\u5b66\",\"site_admin_email\":\"\",\"site_analytics\":\"\"}');
INSERT INTO `cmf_option` VALUES (2, 1, 'cmf_settings', '{\"open_registration\":\"0\",\"banned_usernames\":\"\"}');
INSERT INTO `cmf_option` VALUES (3, 1, 'cdn_settings', '{\"cdn_static_root\":\"\"}');
INSERT INTO `cmf_option` VALUES (4, 1, 'admin_settings', '{\"admin_password\":\"\",\"admin_theme\":\"admin_simpleboot3\",\"admin_style\":\"simpleadmin\"}');

-- ----------------------------
-- Table structure for cmf_plugin
-- ----------------------------
DROP TABLE IF EXISTS `cmf_plugin`;
CREATE TABLE `cmf_plugin`  (
  `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `type` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '插件类型;1:网站;8:微信',
  `has_admin` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否有后台管理,0:没有;1:有',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态;1:开启;0:禁用',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '插件安装时间',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '插件标识名,英文字母(惟一)',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '插件名称',
  `demo_url` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '演示地址，带协议',
  `hooks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '实现的钩子;以“,”分隔',
  `author` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '插件作者',
  `author_url` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '作者网站链接',
  `version` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '插件版本号',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '插件描述',
  `config` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '插件配置',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '插件表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_plugin
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_portal_category
-- ----------------------------
DROP TABLE IF EXISTS `cmf_portal_category`;
CREATE TABLE `cmf_portal_category`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `parent_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '分类父id',
  `post_count` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '分类文章数',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态,1:发布,0:不发布',
  `delete_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '分类名称',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '分类描述',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '分类层级关系路径',
  `seo_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `seo_keywords` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `seo_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `list_tpl` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '分类列表模板',
  `one_tpl` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '分类文章页模板',
  `more` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '扩展属性',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'portal应用 文章分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_portal_category
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_portal_category_post
-- ----------------------------
DROP TABLE IF EXISTS `cmf_portal_category_post`;
CREATE TABLE `cmf_portal_category_post`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `post_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '文章id',
  `category_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '分类id',
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态,1:发布;0:不发布',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `term_taxonomy_id`(`category_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'portal应用 分类文章对应表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_portal_category_post
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_portal_post
-- ----------------------------
DROP TABLE IF EXISTS `cmf_portal_post`;
CREATE TABLE `cmf_portal_post`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '父级id',
  `post_type` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '类型,1:文章;2:页面',
  `post_format` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '内容格式;1:html;2:md',
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '发表者用户id',
  `post_status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态;1:已发布;0:未发布;',
  `comment_status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '评论状态;1:允许;0:不允许',
  `is_top` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否置顶;1:置顶;0:不置顶',
  `recommended` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否推荐;1:推荐;0:不推荐',
  `post_hits` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '查看数',
  `post_favorites` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '收藏数',
  `post_like` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '点赞数',
  `comment_count` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '评论数',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `published_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '发布时间',
  `delete_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  `post_title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'post标题',
  `post_keywords` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'seo keywords',
  `post_excerpt` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'post摘要',
  `post_source` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '转载文章的来源',
  `thumbnail` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '缩略图',
  `post_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '文章内容',
  `post_content_filtered` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '处理过的文章内容',
  `more` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '扩展属性,如缩略图;格式为json',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `type_status_date`(`post_type`, `post_status`, `create_time`, `id`) USING BTREE,
  INDEX `parent_id`(`parent_id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE,
  INDEX `create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'portal应用 文章表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_portal_post
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_portal_tag
-- ----------------------------
DROP TABLE IF EXISTS `cmf_portal_tag`;
CREATE TABLE `cmf_portal_tag`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态,1:发布,0:不发布',
  `recommended` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否推荐;1:推荐;0:不推荐',
  `post_count` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '标签文章数',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '标签名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'portal应用 文章标签表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_portal_tag
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_portal_tag_post
-- ----------------------------
DROP TABLE IF EXISTS `cmf_portal_tag_post`;
CREATE TABLE `cmf_portal_tag_post`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `tag_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '标签 id',
  `post_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '文章 id',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态,1:发布;0:不发布',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `post_id`(`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'portal应用 标签文章对应表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_portal_tag_post
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_recycle_bin
-- ----------------------------
DROP TABLE IF EXISTS `cmf_recycle_bin`;
CREATE TABLE `cmf_recycle_bin`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `object_id` int(11) NULL DEFAULT 0 COMMENT '删除内容 id',
  `create_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '创建时间',
  `table_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '删除内容所在表名',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '删除内容名称',
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = ' 回收站' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_recycle_bin
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_role
-- ----------------------------
DROP TABLE IF EXISTS `cmf_role`;
CREATE TABLE `cmf_role`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '父角色ID',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态;0:禁用;1:正常',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `update_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  `list_order` float NOT NULL DEFAULT 0 COMMENT '排序',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '角色名称',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `parent_id`(`parent_id`) USING BTREE,
  INDEX `status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_role
-- ----------------------------
INSERT INTO `cmf_role` VALUES (1, 0, 1, 1329633709, 1329633709, 0, '超级管理员', '拥有网站最高管理员权限！');
INSERT INTO `cmf_role` VALUES (2, 0, 1, 1329633709, 1329633709, 0, '普通管理员', '权限由最高管理员分配！');

-- ----------------------------
-- Table structure for cmf_role_user
-- ----------------------------
DROP TABLE IF EXISTS `cmf_role_user`;
CREATE TABLE `cmf_role_user`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `role_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '角色 id',
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `role_id`(`role_id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户角色对应表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_role_user
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_route
-- ----------------------------
DROP TABLE IF EXISTS `cmf_route`;
CREATE TABLE `cmf_route`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '路由id',
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `status` tinyint(2) NOT NULL DEFAULT 1 COMMENT '状态;1:启用,0:不启用',
  `type` tinyint(4) NOT NULL DEFAULT 1 COMMENT 'URL规则类型;1:用户自定义;2:别名添加',
  `full_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '完整url',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '实际显示的url',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'url路由表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_route
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_shc_code
-- ----------------------------
DROP TABLE IF EXISTS `cmf_shc_code`;
CREATE TABLE `cmf_shc_code`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `add_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `end_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `end_time2` int(11) NULL DEFAULT NULL,
  `status` int(1) NULL DEFAULT NULL,
  `end_time3` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 139 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_shc_code
-- ----------------------------
INSERT INTO `cmf_shc_code` VALUES (1, '9609', '12312313', '1212313', 1569902400, 1, NULL);
INSERT INTO `cmf_shc_code` VALUES (134, '15513378', '2019-11-17 19:02:46', '2019-11-17 20:02:46', 1573992166, 1, NULL);
INSERT INTO `cmf_shc_code` VALUES (135, '53416880', '2021-03-05 16:42:06', '2021-03-05 17:42:06', 1614937326, 1, NULL);
INSERT INTO `cmf_shc_code` VALUES (136, '17146229', '2021-03-05 16:44:02', '2021-03-05 17:44:02', 1614937442, 1, NULL);
INSERT INTO `cmf_shc_code` VALUES (137, '13752898', '2021-03-07 18:30:45', '2021-03-07 19:30:45', 1615116645, 1, NULL);
INSERT INTO `cmf_shc_code` VALUES (138, '17603307', '2021-03-07 20:01:19', '2021-03-07 21:01:19', 1615122079, 1, NULL);

-- ----------------------------
-- Table structure for cmf_shc_disc_detail
-- ----------------------------
DROP TABLE IF EXISTS `cmf_shc_disc_detail`;
CREATE TABLE `cmf_shc_disc_detail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  `add_time` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 44 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_shc_disc_detail
-- ----------------------------
INSERT INTO `cmf_shc_disc_detail` VALUES (2, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2},\"3\":{\"m\":3,\"l\":2},\"4\":{\"m\":3,\"l\":2},\"5\":{\"m\":3,\"l\":2},\"6\":{\"m\":3,\"l\":2},\"7\":{\"m\":3,\"l\":2},\"8\":{\"m\":3,\"l\":2},\"9\":{\"m\":3,\"l\":2},\"10\":{\"m\":3,\"l\":2},\"11\":{\"m\":3,\"l\":2},\"12\":{\"m\":3,\"l\":2},\"13\":{\"m\":3,\"l\":2},\"14\":{\"m\":3,\"l\":2},\"15\":{\"m\":3,\"l\":2},\"16\":{\"m\":3,\"l\":2},\"17\":{\"m\":3,\"l\":2},\"18\":{\"m\":3,\"l\":2},\"19\":{\"m\":3,\"l\":2},\"20\":{\"m\":3,\"l\":2},\"21\":{\"m\":3,\"l\":2},\"22\":{\"m\":3,\"l\":2},\"23\":{\"m\":3,\"l\":2},\"24\":{\"m\":3,\"l\":2},\"25\":{\"m\":3,\"l\":2},\"26\":{\"m\":3,\"l\":2},\"27\":{\"m\":3,\"l\":2}}', '2019-08-06 08:41:13');
INSERT INTO `cmf_shc_disc_detail` VALUES (3, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-06 08:46:26');
INSERT INTO `cmf_shc_disc_detail` VALUES (4, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-06 08:47:10');
INSERT INTO `cmf_shc_disc_detail` VALUES (5, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-06 08:47:56');
INSERT INTO `cmf_shc_disc_detail` VALUES (6, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-06 08:55:16');
INSERT INTO `cmf_shc_disc_detail` VALUES (7, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-06 08:56:29');
INSERT INTO `cmf_shc_disc_detail` VALUES (8, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-06 21:46:42');
INSERT INTO `cmf_shc_disc_detail` VALUES (9, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-06 21:50:00');
INSERT INTO `cmf_shc_disc_detail` VALUES (10, '9609', '{\"0\":{\"m\":1,\"l\":2},\"1\":{\"m\":1,\"l\":2},\"2\":{\"m\":1,\"l\":2}}', '2019-08-06 22:33:19');
INSERT INTO `cmf_shc_disc_detail` VALUES (11, '9609', '{\"0\":{\"m\":1,\"l\":2},\"1\":{\"m\":1,\"l\":2},\"2\":{\"m\":1,\"l\":2},\"3\":{\"m\":1,\"l\":2},\"4\":{\"m\":1,\"l\":2},\"5\":{\"m\":1,\"l\":2},\"6\":{\"m\":1,\"l\":2},\"7\":{\"m\":1,\"l\":2},\"8\":{\"m\":1,\"l\":2},\"9\":{\"m\":1,\"l\":2},\"10\":{\"m\":1,\"l\":2},\"11\":{\"m\":1,\"l\":2},\"12\":{\"m\":1,\"l\":2},\"13\":{\"m\":1,\"l\":2},\"14\":{\"m\":1,\"l\":2},\"15\":{\"m\":1,\"l\":2},\"16\":{\"m\":1,\"l\":2},\"17\":{\"m\":1,\"l\":2},\"18\":{\"m\":1,\"l\":2},\"19\":{\"m\":1,\"l\":2},\"20\":{\"m\":1,\"l\":2},\"21\":{\"m\":1,\"l\":2},\"22\":{\"m\":1,\"l\":2},\"23\":{\"m\":1,\"l\":2},\"24\":{\"m\":1,\"l\":2},\"25\":{\"m\":1,\"l\":2},\"26\":{\"m\":1,\"l\":2},\"27\":{\"m\":1,\"l\":2}}', '2019-08-06 22:36:59');
INSERT INTO `cmf_shc_disc_detail` VALUES (12, '9609', '{\"0\":{\"m\":1,\"l\":2},\"1\":{\"m\":1,\"l\":2},\"2\":{\"m\":1,\"l\":2},\"3\":{\"m\":1,\"l\":2},\"4\":{\"m\":1,\"l\":2},\"5\":{\"m\":1,\"l\":2},\"6\":{\"m\":1,\"l\":2},\"7\":{\"m\":1,\"l\":2},\"8\":{\"m\":1,\"l\":2},\"9\":{\"m\":1,\"l\":2},\"10\":{\"m\":1,\"l\":2},\"11\":{\"m\":1,\"l\":2},\"12\":{\"m\":1,\"l\":2},\"13\":{\"m\":1,\"l\":2},\"14\":{\"m\":1,\"l\":2},\"15\":{\"m\":1,\"l\":2},\"16\":{\"m\":1,\"l\":2},\"17\":{\"m\":1,\"l\":2},\"18\":{\"m\":1,\"l\":2},\"19\":{\"m\":1,\"l\":2},\"20\":{\"m\":1,\"l\":2},\"21\":{\"m\":1,\"l\":2},\"22\":{\"m\":1,\"l\":2},\"23\":{\"m\":1,\"l\":2},\"24\":{\"m\":1,\"l\":2},\"25\":{\"m\":1,\"l\":2},\"26\":{\"m\":1,\"l\":2},\"27\":{\"m\":1,\"l\":2}}', '2019-08-06 22:43:31');
INSERT INTO `cmf_shc_disc_detail` VALUES (13, '9609', '{\"0\":{\"m\":1,\"l\":2},\"1\":{\"m\":1,\"l\":2},\"2\":{\"m\":1,\"l\":2},\"3\":{\"m\":1,\"l\":2},\"4\":{\"m\":1,\"l\":2},\"5\":{\"m\":1,\"l\":2},\"6\":{\"m\":1,\"l\":2},\"7\":{\"m\":1,\"l\":2},\"8\":{\"m\":1,\"l\":2},\"9\":{\"m\":1,\"l\":2},\"10\":{\"m\":1,\"l\":2},\"11\":{\"m\":1,\"l\":2},\"12\":{\"m\":1,\"l\":2},\"13\":{\"m\":1,\"l\":2},\"14\":{\"m\":1,\"l\":2},\"15\":{\"m\":1,\"l\":2},\"16\":{\"m\":1,\"l\":2},\"17\":{\"m\":1,\"l\":2},\"18\":{\"m\":1,\"l\":2},\"19\":{\"m\":1,\"l\":2},\"20\":{\"m\":1,\"l\":2},\"21\":{\"m\":1,\"l\":2},\"22\":{\"m\":1,\"l\":2},\"23\":{\"m\":1,\"l\":2},\"24\":{\"m\":1,\"l\":2},\"25\":{\"m\":1,\"l\":2},\"26\":{\"m\":1,\"l\":2},\"27\":{\"m\":1,\"l\":2}}', '2019-08-06 23:05:45');
INSERT INTO `cmf_shc_disc_detail` VALUES (14, '9609', '{\"0\":{\"m\":1,\"l\":2},\"1\":{\"m\":1,\"l\":2},\"2\":{\"m\":1,\"l\":2},\"3\":{\"m\":1,\"l\":2},\"4\":{\"m\":1,\"l\":2},\"5\":{\"m\":1,\"l\":2},\"6\":{\"m\":1,\"l\":2},\"7\":{\"m\":1,\"l\":2},\"8\":{\"m\":1,\"l\":2},\"9\":{\"m\":1,\"l\":2},\"10\":{\"m\":1,\"l\":2},\"11\":{\"m\":1,\"l\":2},\"12\":{\"m\":1,\"l\":2},\"13\":{\"m\":1,\"l\":2},\"14\":{\"m\":1,\"l\":2},\"15\":{\"m\":1,\"l\":2},\"16\":{\"m\":1,\"l\":2},\"17\":{\"m\":1,\"l\":2},\"18\":{\"m\":1,\"l\":2},\"19\":{\"m\":1,\"l\":2},\"20\":{\"m\":1,\"l\":2},\"21\":{\"m\":1,\"l\":2},\"22\":{\"m\":1,\"l\":2},\"23\":{\"m\":1,\"l\":2},\"24\":{\"m\":1,\"l\":2},\"25\":{\"m\":1,\"l\":2},\"26\":{\"m\":1,\"l\":2},\"27\":{\"m\":1,\"l\":2}}', '2019-08-06 23:14:35');
INSERT INTO `cmf_shc_disc_detail` VALUES (15, '9609', '{\"0\":{\"m\":2,\"l\":3},\"1\":{\"m\":2,\"l\":3},\"2\":{\"m\":2,\"l\":3},\"3\":{\"m\":2,\"l\":3},\"4\":{\"m\":2,\"l\":3},\"5\":{\"m\":2,\"l\":3},\"6\":{\"m\":2,\"l\":3},\"7\":{\"m\":2,\"l\":3},\"8\":{\"m\":2,\"l\":3},\"9\":{\"m\":2,\"l\":3},\"10\":{\"m\":2,\"l\":3},\"11\":{\"m\":2,\"l\":3},\"12\":{\"m\":2,\"l\":3},\"13\":{\"m\":2,\"l\":3},\"14\":{\"m\":2,\"l\":3},\"15\":{\"m\":2,\"l\":3},\"16\":{\"m\":2,\"l\":3},\"17\":{\"m\":2,\"l\":3},\"18\":{\"m\":2,\"l\":3},\"19\":{\"m\":2,\"l\":3},\"20\":{\"m\":2,\"l\":3},\"21\":{\"m\":2,\"l\":3},\"22\":{\"m\":2,\"l\":3},\"23\":{\"m\":2,\"l\":3},\"24\":{\"m\":2,\"l\":3},\"25\":{\"m\":2,\"l\":3},\"26\":{\"m\":2,\"l\":3},\"27\":{\"m\":2,\"l\":3}}', '2019-08-06 23:17:21');
INSERT INTO `cmf_shc_disc_detail` VALUES (16, '9609', '{\"0\":{\"m\":2,\"l\":1},\"1\":{\"m\":2,\"l\":1},\"2\":{\"m\":2,\"l\":1}}', '2019-08-06 23:19:36');
INSERT INTO `cmf_shc_disc_detail` VALUES (17, '9609', '{\"0\":{\"m\":4,\"l\":1},\"1\":{\"m\":4,\"l\":1},\"2\":{\"m\":4,\"l\":1},\"3\":{\"m\":4,\"l\":1},\"4\":{\"m\":4,\"l\":1},\"5\":{\"m\":4,\"l\":1},\"6\":{\"m\":4,\"l\":1},\"7\":{\"m\":4,\"l\":1},\"8\":{\"m\":4,\"l\":1},\"9\":{\"m\":4,\"l\":1},\"10\":{\"m\":4,\"l\":1},\"11\":{\"m\":4,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":4,\"l\":1},\"14\":{\"m\":4,\"l\":1},\"15\":{\"m\":4,\"l\":1},\"16\":{\"m\":4,\"l\":1},\"17\":{\"m\":4,\"l\":1},\"18\":{\"m\":4,\"l\":1},\"19\":{\"m\":4,\"l\":1},\"20\":{\"m\":4,\"l\":1},\"21\":{\"m\":4,\"l\":1},\"22\":{\"m\":4,\"l\":1},\"23\":{\"m\":4,\"l\":1},\"24\":{\"m\":4,\"l\":1},\"25\":{\"m\":4,\"l\":1},\"26\":{\"m\":4,\"l\":1},\"27\":{\"m\":4,\"l\":1}}', '2019-08-07 11:33:14');
INSERT INTO `cmf_shc_disc_detail` VALUES (18, '9609', '{\"0\":{\"m\":4,\"l\":1},\"1\":{\"m\":4,\"l\":1},\"2\":{\"m\":4,\"l\":1},\"3\":{\"m\":4,\"l\":1},\"4\":{\"m\":4,\"l\":1},\"5\":{\"m\":4,\"l\":1},\"6\":{\"m\":4,\"l\":1},\"7\":{\"m\":4,\"l\":1},\"8\":{\"m\":4,\"l\":1},\"9\":{\"m\":4,\"l\":1},\"10\":{\"m\":4,\"l\":1},\"11\":{\"m\":4,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":4,\"l\":1},\"14\":{\"m\":4,\"l\":1},\"15\":{\"m\":4,\"l\":1},\"16\":{\"m\":4,\"l\":1},\"17\":{\"m\":4,\"l\":1},\"18\":{\"m\":4,\"l\":1},\"19\":{\"m\":4,\"l\":1},\"20\":{\"m\":4,\"l\":1},\"21\":{\"m\":4,\"l\":1},\"22\":{\"m\":4,\"l\":1},\"23\":{\"m\":4,\"l\":1},\"24\":{\"m\":4,\"l\":1},\"25\":{\"m\":4,\"l\":1},\"26\":{\"m\":4,\"l\":1},\"27\":{\"m\":4,\"l\":1}}', '2019-08-07 12:43:53');
INSERT INTO `cmf_shc_disc_detail` VALUES (19, '9609', '{\"0\":{\"m\":4,\"l\":1},\"1\":{\"m\":4,\"l\":1},\"2\":{\"m\":4,\"l\":1},\"3\":{\"m\":4,\"l\":1},\"4\":{\"m\":4,\"l\":1},\"5\":{\"m\":4,\"l\":1},\"6\":{\"m\":4,\"l\":1},\"7\":{\"m\":4,\"l\":1},\"8\":{\"m\":4,\"l\":1},\"9\":{\"m\":4,\"l\":1},\"10\":{\"m\":4,\"l\":1},\"11\":{\"m\":4,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":4,\"l\":1},\"14\":{\"m\":4,\"l\":1},\"15\":{\"m\":4,\"l\":1},\"16\":{\"m\":4,\"l\":1},\"17\":{\"m\":4,\"l\":1},\"18\":{\"m\":4,\"l\":1},\"19\":{\"m\":4,\"l\":1},\"20\":{\"m\":4,\"l\":1},\"21\":{\"m\":4,\"l\":1},\"22\":{\"m\":4,\"l\":1},\"23\":{\"m\":4,\"l\":1},\"24\":{\"m\":4,\"l\":1},\"25\":{\"m\":4,\"l\":1},\"26\":{\"m\":4,\"l\":1},\"27\":{\"m\":4,\"l\":1}}', '2019-08-07 12:49:19');
INSERT INTO `cmf_shc_disc_detail` VALUES (20, '9609', '{\"0\":{\"m\":4,\"l\":1},\"1\":{\"m\":4,\"l\":1},\"2\":{\"m\":4,\"l\":1},\"3\":{\"m\":4,\"l\":1},\"4\":{\"m\":4,\"l\":1},\"5\":{\"m\":4,\"l\":1},\"6\":{\"m\":4,\"l\":1},\"7\":{\"m\":4,\"l\":1},\"8\":{\"m\":4,\"l\":1},\"9\":{\"m\":4,\"l\":1},\"10\":{\"m\":4,\"l\":1},\"11\":{\"m\":4,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":4,\"l\":1},\"14\":{\"m\":4,\"l\":1},\"15\":{\"m\":4,\"l\":1},\"16\":{\"m\":4,\"l\":1},\"17\":{\"m\":4,\"l\":1},\"18\":{\"m\":4,\"l\":1},\"19\":{\"m\":4,\"l\":1},\"20\":{\"m\":4,\"l\":1},\"21\":{\"m\":4,\"l\":1},\"22\":{\"m\":4,\"l\":1},\"23\":{\"m\":4,\"l\":1},\"24\":{\"m\":4,\"l\":1},\"25\":{\"m\":4,\"l\":1},\"26\":{\"m\":4,\"l\":1},\"27\":{\"m\":4,\"l\":1}}', '2019-08-07 12:50:20');
INSERT INTO `cmf_shc_disc_detail` VALUES (21, '9609', '{\"0\":{\"m\":4,\"l\":1},\"1\":{\"m\":4,\"l\":1},\"2\":{\"m\":4,\"l\":1},\"3\":{\"m\":4,\"l\":1},\"4\":{\"m\":4,\"l\":1},\"5\":{\"m\":4,\"l\":1},\"6\":{\"m\":4,\"l\":1},\"7\":{\"m\":4,\"l\":1},\"8\":{\"m\":4,\"l\":1},\"9\":{\"m\":4,\"l\":1},\"10\":{\"m\":4,\"l\":1},\"11\":{\"m\":4,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":4,\"l\":1},\"14\":{\"m\":4,\"l\":1},\"15\":{\"m\":4,\"l\":1},\"16\":{\"m\":4,\"l\":1},\"17\":{\"m\":4,\"l\":1},\"18\":{\"m\":4,\"l\":1},\"19\":{\"m\":4,\"l\":1},\"20\":{\"m\":4,\"l\":1},\"21\":{\"m\":4,\"l\":1},\"22\":{\"m\":4,\"l\":1},\"23\":{\"m\":4,\"l\":1},\"24\":{\"m\":4,\"l\":1},\"25\":{\"m\":4,\"l\":1},\"26\":{\"m\":4,\"l\":1},\"27\":{\"m\":4,\"l\":1}}', '2019-08-07 23:13:49');
INSERT INTO `cmf_shc_disc_detail` VALUES (22, '9609', '{\"0\":{\"m\":4,\"l\":1},\"1\":{\"m\":4,\"l\":1},\"2\":{\"m\":4,\"l\":1},\"3\":{\"m\":4,\"l\":1},\"4\":{\"m\":4,\"l\":1},\"5\":{\"m\":4,\"l\":1},\"6\":{\"m\":4,\"l\":1},\"7\":{\"m\":4,\"l\":1},\"8\":{\"m\":4,\"l\":1},\"9\":{\"m\":4,\"l\":1},\"10\":{\"m\":4,\"l\":1},\"11\":{\"m\":4,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":4,\"l\":1},\"14\":{\"m\":4,\"l\":1},\"15\":{\"m\":4,\"l\":1},\"16\":{\"m\":4,\"l\":1},\"17\":{\"m\":4,\"l\":1},\"18\":{\"m\":4,\"l\":1},\"19\":{\"m\":4,\"l\":1},\"20\":{\"m\":4,\"l\":1},\"21\":{\"m\":4,\"l\":1},\"22\":{\"m\":4,\"l\":1},\"23\":{\"m\":4,\"l\":1},\"24\":{\"m\":4,\"l\":1},\"25\":{\"m\":4,\"l\":1},\"26\":{\"m\":4,\"l\":1},\"27\":{\"m\":4,\"l\":1}}', '2019-08-07 23:14:41');
INSERT INTO `cmf_shc_disc_detail` VALUES (23, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 17:00:33');
INSERT INTO `cmf_shc_disc_detail` VALUES (24, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 17:20:15');
INSERT INTO `cmf_shc_disc_detail` VALUES (25, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 17:21:17');
INSERT INTO `cmf_shc_disc_detail` VALUES (26, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 22:42:08');
INSERT INTO `cmf_shc_disc_detail` VALUES (27, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 22:43:50');
INSERT INTO `cmf_shc_disc_detail` VALUES (28, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 22:45:32');
INSERT INTO `cmf_shc_disc_detail` VALUES (29, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 22:45:54');
INSERT INTO `cmf_shc_disc_detail` VALUES (30, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 22:46:48');
INSERT INTO `cmf_shc_disc_detail` VALUES (31, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 22:47:32');
INSERT INTO `cmf_shc_disc_detail` VALUES (32, '9609', '{\"0\":{\"m\":3,\"l\":2},\"1\":{\"m\":3,\"l\":2},\"2\":{\"m\":3,\"l\":2}}', '2019-08-12 22:51:03');
INSERT INTO `cmf_shc_disc_detail` VALUES (33, '15513378', '{\"0\":{\"m\":1,\"l\":2},\"1\":{\"m\":3,\"l\":4},\"2\":{\"m\":4,\"l\":2},\"3\":{\"m\":2,\"l\":3},\"4\":{\"m\":3,\"l\":2},\"5\":{\"m\":4,\"l\":1},\"6\":{\"m\":3,\"l\":2},\"7\":{\"m\":3,\"l\":4},\"8\":{\"m\":2,\"l\":1},\"9\":{\"m\":3,\"l\":2},\"10\":{\"m\":4,\"l\":3},\"11\":{\"m\":2,\"l\":3},\"12\":{\"m\":4,\"l\":2},\"13\":{\"m\":3,\"l\":2},\"14\":{\"m\":2,\"l\":1},\"15\":{\"m\":4,\"l\":3},\"16\":{\"m\":2,\"l\":4},\"17\":{\"m\":3,\"l\":1},\"18\":{\"m\":2,\"l\":1},\"19\":{\"m\":2,\"l\":3},\"20\":{\"m\":4,\"l\":2},\"21\":{\"m\":3,\"l\":1},\"22\":{\"m\":4,\"l\":2},\"23\":{\"m\":2,\"l\":3},\"24\":{\"m\":3,\"l\":1},\"25\":{\"m\":4,\"l\":2},\"26\":{\"m\":3,\"l\":1},\"27\":{\"m\":3,\"l\":4}}', '2019-11-17 19:04:20');
INSERT INTO `cmf_shc_disc_detail` VALUES (34, '17146229', '{\"0\":{\"m\":3,\"l\":1},\"1\":{\"m\":1,\"l\":3},\"2\":{\"m\":3,\"l\":2},\"3\":{\"m\":2,\"l\":3},\"4\":{\"m\":4,\"l\":2},\"5\":{\"m\":3,\"l\":1},\"6\":{\"m\":2,\"l\":3},\"7\":{\"m\":3,\"l\":2},\"8\":{\"m\":4,\"l\":3},\"9\":{\"m\":3,\"l\":4},\"10\":{\"m\":1,\"l\":2},\"11\":{\"m\":4,\"l\":3},\"12\":{\"m\":4,\"l\":2},\"13\":{\"m\":3,\"l\":2},\"14\":{\"m\":2,\"l\":3},\"15\":{\"m\":3,\"l\":4},\"16\":{\"m\":4,\"l\":2},\"17\":{\"m\":1,\"l\":3},\"18\":{\"m\":3,\"l\":2},\"19\":{\"m\":4,\"l\":3},\"20\":{\"m\":3,\"l\":1},\"21\":{\"m\":2,\"l\":4},\"22\":{\"m\":1,\"l\":3},\"23\":{\"m\":3,\"l\":1},\"24\":{\"m\":4,\"l\":2},\"25\":{\"m\":4,\"l\":3},\"26\":{\"m\":3,\"l\":2},\"27\":{\"m\":1,\"l\":3}}', '2021-03-05 16:45:09');
INSERT INTO `cmf_shc_disc_detail` VALUES (35, '13752898', '{\"0\":{\"m\":2,\"l\":4},\"1\":{\"m\":3,\"l\":1},\"2\":{\"m\":1,\"l\":3},\"3\":{\"m\":4,\"l\":3},\"4\":{\"m\":2,\"l\":4},\"5\":{\"m\":4,\"l\":2},\"6\":{\"m\":3,\"l\":2},\"7\":{\"m\":2,\"l\":4},\"8\":{\"m\":4,\"l\":3},\"9\":{\"m\":2,\"l\":4},\"10\":{\"m\":3,\"l\":2},\"11\":{\"m\":4,\"l\":2},\"12\":{\"m\":1,\"l\":3},\"13\":{\"m\":3,\"l\":4},\"14\":{\"m\":1,\"l\":3},\"15\":{\"m\":3,\"l\":4},\"16\":{\"m\":1,\"l\":4},\"17\":{\"m\":4,\"l\":1},\"18\":{\"m\":2,\"l\":4},\"19\":{\"m\":1,\"l\":4},\"20\":{\"m\":2,\"l\":3},\"21\":{\"m\":3,\"l\":2},\"22\":{\"m\":1,\"l\":4},\"23\":{\"m\":1,\"l\":3},\"24\":{\"m\":3,\"l\":4},\"25\":{\"m\":2,\"l\":4},\"26\":{\"m\":2,\"l\":1},\"27\":{\"m\":2,\"l\":3}}', '2021-03-07 19:03:26');
INSERT INTO `cmf_shc_disc_detail` VALUES (36, '13752898', '{\"0\":{\"m\":1,\"l\":4},\"1\":{\"m\":3,\"l\":1},\"2\":{\"m\":1,\"l\":3},\"3\":{\"m\":4,\"l\":3},\"4\":{\"m\":2,\"l\":4},\"5\":{\"m\":4,\"l\":2},\"6\":{\"m\":4,\"l\":3},\"7\":{\"m\":2,\"l\":4},\"8\":{\"m\":4,\"l\":3},\"9\":{\"m\":2,\"l\":4},\"10\":{\"m\":3,\"l\":4},\"11\":{\"m\":4,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":3,\"l\":2},\"14\":{\"m\":1,\"l\":3},\"15\":{\"m\":3,\"l\":4},\"16\":{\"m\":2,\"l\":4},\"17\":{\"m\":4,\"l\":1},\"18\":{\"m\":1,\"l\":4},\"19\":{\"m\":1,\"l\":4},\"20\":{\"m\":2,\"l\":3},\"21\":{\"m\":3,\"l\":2},\"22\":{\"m\":1,\"l\":3},\"23\":{\"m\":1,\"l\":4},\"24\":{\"m\":3,\"l\":4},\"25\":{\"m\":2,\"l\":1},\"26\":{\"m\":2,\"l\":1},\"27\":{\"m\":2,\"l\":1}}', '2021-03-07 19:09:22');
INSERT INTO `cmf_shc_disc_detail` VALUES (37, '17603307', '{\"0\":{\"m\":1,\"l\":4},\"1\":{\"m\":3,\"l\":1},\"2\":{\"m\":1,\"l\":3},\"3\":{\"m\":4,\"l\":2},\"4\":{\"m\":1,\"l\":4},\"5\":{\"m\":4,\"l\":2},\"6\":{\"m\":2,\"l\":1},\"7\":{\"m\":2,\"l\":4},\"8\":{\"m\":4,\"l\":3},\"9\":{\"m\":1,\"l\":4},\"10\":{\"m\":3,\"l\":2},\"11\":{\"m\":4,\"l\":3},\"12\":{\"m\":2,\"l\":1},\"13\":{\"m\":3,\"l\":4},\"14\":{\"m\":1,\"l\":3},\"15\":{\"m\":3,\"l\":4},\"16\":{\"m\":2,\"l\":4},\"17\":{\"m\":3,\"l\":2},\"18\":{\"m\":3,\"l\":4},\"19\":{\"m\":1,\"l\":4},\"20\":{\"m\":1,\"l\":3},\"21\":{\"m\":3,\"l\":2},\"22\":{\"m\":1,\"l\":2},\"23\":{\"m\":1,\"l\":4},\"24\":{\"m\":3,\"l\":4},\"25\":{\"m\":2,\"l\":1},\"26\":{\"m\":2,\"l\":1},\"27\":{\"m\":2,\"l\":3}}', '2021-03-07 20:06:15');
INSERT INTO `cmf_shc_disc_detail` VALUES (38, '17603307', '{\"0\":{\"m\":3,\"l\":1},\"1\":{\"m\":4,\"l\":3},\"2\":{\"m\":1,\"l\":2},\"3\":{\"m\":3,\"l\":1},\"4\":{\"m\":4,\"l\":1},\"5\":{\"m\":1,\"l\":4},\"6\":{\"m\":2,\"l\":1},\"7\":{\"m\":1,\"l\":2},\"8\":{\"m\":2,\"l\":1},\"9\":{\"m\":3,\"l\":2},\"10\":{\"m\":2,\"l\":1},\"11\":{\"m\":4,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":1,\"l\":4},\"14\":{\"m\":2,\"l\":4},\"15\":{\"m\":3,\"l\":1},\"16\":{\"m\":4,\"l\":1},\"17\":{\"m\":1,\"l\":4},\"18\":{\"m\":3,\"l\":1},\"19\":{\"m\":1,\"l\":4},\"20\":{\"m\":1,\"l\":3},\"21\":{\"m\":2,\"l\":1},\"22\":{\"m\":4,\"l\":1},\"23\":{\"m\":2,\"l\":3},\"24\":{\"m\":3,\"l\":4},\"25\":{\"m\":4,\"l\":1},\"26\":{\"m\":2,\"l\":1},\"27\":{\"m\":1,\"l\":2}}', '2021-03-07 20:08:39');
INSERT INTO `cmf_shc_disc_detail` VALUES (39, '17603307', '{\"0\":{\"m\":2,\"l\":4},\"1\":{\"m\":3,\"l\":1},\"2\":{\"m\":1,\"l\":3},\"3\":{\"m\":4,\"l\":3},\"4\":{\"m\":1,\"l\":2},\"5\":{\"m\":4,\"l\":3},\"6\":{\"m\":4,\"l\":1},\"7\":{\"m\":2,\"l\":4},\"8\":{\"m\":4,\"l\":1},\"9\":{\"m\":2,\"l\":4},\"10\":{\"m\":3,\"l\":2},\"11\":{\"m\":4,\"l\":3},\"12\":{\"m\":4,\"l\":3},\"13\":{\"m\":1,\"l\":4},\"14\":{\"m\":1,\"l\":3},\"15\":{\"m\":1,\"l\":2},\"16\":{\"m\":2,\"l\":4},\"17\":{\"m\":3,\"l\":2},\"18\":{\"m\":1,\"l\":4},\"19\":{\"m\":1,\"l\":4},\"20\":{\"m\":2,\"l\":3},\"21\":{\"m\":3,\"l\":2},\"22\":{\"m\":1,\"l\":4},\"23\":{\"m\":1,\"l\":4},\"24\":{\"m\":3,\"l\":4},\"25\":{\"m\":2,\"l\":1},\"26\":{\"m\":2,\"l\":1},\"27\":{\"m\":2,\"l\":3}}', '2021-03-07 20:10:04');
INSERT INTO `cmf_shc_disc_detail` VALUES (40, '17603307', '{\"0\":{\"m\":2,\"l\":4},\"1\":{\"m\":2,\"l\":1},\"2\":{\"m\":1,\"l\":3},\"3\":{\"m\":3,\"l\":1},\"4\":{\"m\":1,\"l\":4},\"5\":{\"m\":2,\"l\":1},\"6\":{\"m\":2,\"l\":1},\"7\":{\"m\":1,\"l\":4},\"8\":{\"m\":4,\"l\":3},\"9\":{\"m\":2,\"l\":4},\"10\":{\"m\":3,\"l\":4},\"11\":{\"m\":4,\"l\":2},\"12\":{\"m\":1,\"l\":3},\"13\":{\"m\":1,\"l\":4},\"14\":{\"m\":1,\"l\":3},\"15\":{\"m\":1,\"l\":4},\"16\":{\"m\":2,\"l\":4},\"17\":{\"m\":3,\"l\":2},\"18\":{\"m\":1,\"l\":4},\"19\":{\"m\":1,\"l\":4},\"20\":{\"m\":4,\"l\":3},\"21\":{\"m\":3,\"l\":2},\"22\":{\"m\":1,\"l\":4},\"23\":{\"m\":1,\"l\":4},\"24\":{\"m\":3,\"l\":4},\"25\":{\"m\":2,\"l\":1},\"26\":{\"m\":4,\"l\":1},\"27\":{\"m\":2,\"l\":3}}', '2021-03-07 20:14:29');
INSERT INTO `cmf_shc_disc_detail` VALUES (41, '17603307', '{\"0\":{\"m\":1,\"l\":4},\"1\":{\"m\":1,\"l\":2},\"2\":{\"m\":1,\"l\":3},\"3\":{\"m\":4,\"l\":1},\"4\":{\"m\":3,\"l\":1},\"5\":{\"m\":1,\"l\":3},\"6\":{\"m\":2,\"l\":1},\"7\":{\"m\":1,\"l\":4},\"8\":{\"m\":1,\"l\":3},\"9\":{\"m\":2,\"l\":4},\"10\":{\"m\":3,\"l\":4},\"11\":{\"m\":4,\"l\":3},\"12\":{\"m\":1,\"l\":3},\"13\":{\"m\":1,\"l\":2},\"14\":{\"m\":1,\"l\":3},\"15\":{\"m\":3,\"l\":1},\"16\":{\"m\":2,\"l\":3},\"17\":{\"m\":3,\"l\":2},\"18\":{\"m\":3,\"l\":4},\"19\":{\"m\":1,\"l\":4},\"20\":{\"m\":4,\"l\":3},\"21\":{\"m\":3,\"l\":2},\"22\":{\"m\":1,\"l\":2},\"23\":{\"m\":1,\"l\":4},\"24\":{\"m\":3,\"l\":4},\"25\":{\"m\":2,\"l\":4},\"26\":{\"m\":2,\"l\":1},\"27\":{\"m\":2,\"l\":3}}', '2021-03-07 20:18:41');
INSERT INTO `cmf_shc_disc_detail` VALUES (42, '17603307', '{\"0\":{\"m\":1,\"l\":4},\"1\":{\"m\":1,\"l\":2},\"2\":{\"m\":1,\"l\":3},\"3\":{\"m\":4,\"l\":3},\"4\":{\"m\":2,\"l\":4},\"5\":{\"m\":2,\"l\":4},\"6\":{\"m\":2,\"l\":1},\"7\":{\"m\":1,\"l\":4},\"8\":{\"m\":4,\"l\":1},\"9\":{\"m\":1,\"l\":4},\"10\":{\"m\":3,\"l\":2},\"11\":{\"m\":4,\"l\":3},\"12\":{\"m\":1,\"l\":3},\"13\":{\"m\":3,\"l\":2},\"14\":{\"m\":1,\"l\":3},\"15\":{\"m\":3,\"l\":2},\"16\":{\"m\":2,\"l\":4},\"17\":{\"m\":3,\"l\":2},\"18\":{\"m\":1,\"l\":2},\"19\":{\"m\":1,\"l\":4},\"20\":{\"m\":2,\"l\":3},\"21\":{\"m\":3,\"l\":2},\"22\":{\"m\":1,\"l\":3},\"23\":{\"m\":1,\"l\":4},\"24\":{\"m\":3,\"l\":4},\"25\":{\"m\":2,\"l\":1},\"26\":{\"m\":2,\"l\":1},\"27\":{\"m\":2,\"l\":3}}', '2021-03-07 20:22:28');
INSERT INTO `cmf_shc_disc_detail` VALUES (43, '17603307', '{\"0\":{\"m\":3,\"l\":4},\"1\":{\"m\":4,\"l\":3},\"2\":{\"m\":1,\"l\":3},\"3\":{\"m\":3,\"l\":1},\"4\":{\"m\":2,\"l\":3},\"5\":{\"m\":3,\"l\":2},\"6\":{\"m\":2,\"l\":1},\"7\":{\"m\":4,\"l\":3},\"8\":{\"m\":2,\"l\":3},\"9\":{\"m\":2,\"l\":4},\"10\":{\"m\":1,\"l\":4},\"11\":{\"m\":2,\"l\":1},\"12\":{\"m\":4,\"l\":1},\"13\":{\"m\":3,\"l\":2},\"14\":{\"m\":2,\"l\":4},\"15\":{\"m\":3,\"l\":2},\"16\":{\"m\":4,\"l\":1},\"17\":{\"m\":2,\"l\":1},\"18\":{\"m\":3,\"l\":1},\"19\":{\"m\":4,\"l\":1},\"20\":{\"m\":2,\"l\":3},\"21\":{\"m\":2,\"l\":4},\"22\":{\"m\":4,\"l\":1},\"23\":{\"m\":3,\"l\":2},\"24\":{\"m\":3,\"l\":1},\"25\":{\"m\":4,\"l\":1},\"26\":{\"m\":2,\"l\":1},\"27\":{\"m\":1,\"l\":2}}', '2021-03-07 20:36:43');

-- ----------------------------
-- Table structure for cmf_shc_disc_result
-- ----------------------------
DROP TABLE IF EXISTS `cmf_shc_disc_result`;
CREATE TABLE `cmf_shc_disc_result`  (
  `id` int(4) NULL DEFAULT NULL,
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_shc_disc_result
-- ----------------------------
INSERT INTO `cmf_shc_disc_result` VALUES (7776, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7775, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7774, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7773, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7772, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7771, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7767, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7766, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7765, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7764, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7763, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7762, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7761, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7757, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7756, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7755, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7754, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7753, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7752, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7751, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7747, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7746, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7745, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7744, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7743, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7742, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7741, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7737, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7736, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7735, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7734, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7733, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7732, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7731, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7727, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7726, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7725, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7724, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7723, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7722, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7721, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7717, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7716, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7715, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (7714, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7713, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7712, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7711, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7677, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7676, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7675, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7674, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7673, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7672, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7671, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7667, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7666, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7665, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7664, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7663, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7662, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7661, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7657, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7656, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7655, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7654, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7653, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7652, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7651, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7647, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7646, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7645, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7644, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7643, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7642, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7641, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7637, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7636, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7635, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7634, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7633, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7632, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7631, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7627, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7626, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7625, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7624, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7623, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7622, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7621, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7617, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7616, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7615, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7614, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7613, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7612, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7611, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (7577, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7576, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7575, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7574, '成就者 ');
INSERT INTO `cmf_shc_disc_result` VALUES (7573, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7572, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7571, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7567, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7566, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7565, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7564, '成就者 ');
INSERT INTO `cmf_shc_disc_result` VALUES (7563, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7562, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7561, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7557, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7556, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7555, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (7554, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7553, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7552, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7551, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7547, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7546, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7545, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7544, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7543, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7542, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7541, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7537, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7536, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7535, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7534, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7533, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7532, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7531, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7527, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7526, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7525, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7524, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7523, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7522, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7521, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7517, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7516, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7515, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7514, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7513, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7512, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7511, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7477, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7476, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7475, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7474, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7473, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7472, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7471, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7467, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7466, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7465, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7464, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7463, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7462, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7461, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7457, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7456, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7455, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7454, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7453, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7452, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7451, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7447, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7446, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7445, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7444, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7443, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7442, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7441, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7437, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7436, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7435, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7434, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7433, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7432, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7431, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7427, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7426, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7425, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7424, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7423, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7422, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7421, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7417, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7416, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7415, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7414, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7413, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7412, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7411, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (7377, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7376, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7375, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7374, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7373, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7372, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7371, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7367, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7366, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7365, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7364, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7363, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7362, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7361, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7357, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7356, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7355, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7354, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7353, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7352, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7351, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7347, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7346, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7345, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7344, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7343, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7342, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7341, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7337, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7336, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7335, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7334, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7333, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7332, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7331, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7327, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7326, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7325, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7324, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7323, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7322, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7321, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7317, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7316, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7315, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7314, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7313, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7312, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7311, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7277, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7276, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7275, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7274, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7273, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7272, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7271, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7267, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7266, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7265, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7264, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7263, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7262, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7261, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7257, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7256, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7255, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7254, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7253, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7252, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7251, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7247, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7246, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7245, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7244, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7243, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7242, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7241, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7237, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7236, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7235, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7234, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7233, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7232, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7231, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7227, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7226, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7225, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7224, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7223, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7222, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7221, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7217, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7216, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7215, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7214, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7213, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7212, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7211, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7177, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7176, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7175, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7174, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7173, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7172, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7171, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7167, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7166, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7165, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7164, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7163, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7162, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7161, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7157, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7156, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7155, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (7154, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7153, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7152, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7151, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (7147, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7146, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7145, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7144, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7143, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7142, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7141, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7137, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7136, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7135, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7134, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7133, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7132, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7131, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7127, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7126, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7125, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7124, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7123, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7122, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7121, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7117, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7116, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7115, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (7114, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7113, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7112, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (7111, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6777, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6776, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6775, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6774, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6773, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6772, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6771, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6767, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6766, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6765, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6764, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6763, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6762, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6761, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6757, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6756, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6755, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6754, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6753, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6752, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6751, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6747, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6746, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6745, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6744, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6743, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6742, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6741, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6737, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6736, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6735, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6734, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6733, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6732, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6731, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6727, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6726, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6725, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6724, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6723, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6722, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6721, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6717, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6716, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6715, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6714, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6713, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6712, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6711, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6677, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6676, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6675, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6674, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6673, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6672, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6671, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6667, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6666, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6665, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6664, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6663, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6662, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6661, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6657, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6656, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6655, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6654, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6653, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6652, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6651, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6647, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6646, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6645, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6644, '激发者 ');
INSERT INTO `cmf_shc_disc_result` VALUES (6643, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6642, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6641, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6637, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6636, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6635, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6634, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6633, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6632, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6631, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6627, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6626, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6625, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6624, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6623, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6622, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6621, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6617, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6616, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6615, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (6614, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6613, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6612, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6611, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (6577, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6576, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6575, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6574, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6573, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6572, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6571, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6567, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6566, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6565, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6564, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6563, '成就者 ');
INSERT INTO `cmf_shc_disc_result` VALUES (6562, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6561, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6557, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6556, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6555, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (6554, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6553, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6552, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6551, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6547, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6546, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6545, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6544, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6543, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6542, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6541, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6537, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6536, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6535, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6534, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6533, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6532, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6531, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6527, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6526, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6525, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6524, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6523, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6522, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6521, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6517, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6516, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6515, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6514, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6513, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6512, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6511, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6477, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6476, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6475, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6474, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6473, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6472, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6471, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6467, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6466, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6465, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6464, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6463, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6462, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6461, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6457, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6456, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6455, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6454, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6453, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6452, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6451, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6447, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6446, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6445, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6444, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6443, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6442, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6441, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6437, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6436, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6435, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6434, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6433, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6432, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6431, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6427, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6426, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6425, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6424, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6423, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6422, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6421, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6417, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6416, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6415, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6414, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6413, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6412, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6411, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (6377, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6376, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6375, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6374, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6373, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6372, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6371, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6367, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6366, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6365, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6364, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6363, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6362, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6361, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6357, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6356, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6355, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6354, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6353, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6352, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6351, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6347, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6346, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6345, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6344, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6343, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6342, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6341, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6337, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6336, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6335, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6334, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6333, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6332, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6331, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6327, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6326, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6325, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6324, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6323, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6322, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6321, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6317, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6316, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6315, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6314, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6313, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6312, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6311, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6277, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6276, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6275, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6274, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6273, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6272, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6271, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6267, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6266, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6265, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6264, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6263, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6262, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6261, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6257, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6256, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6255, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6254, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6253, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6252, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6251, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6247, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6246, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6245, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6244, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6243, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6242, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6241, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6237, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6236, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6235, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6234, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6233, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6232, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6231, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6227, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6226, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6225, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6224, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6223, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6222, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6221, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6217, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6216, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6215, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6214, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6213, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6212, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6211, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6177, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6176, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6175, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6174, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6173, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6172, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6171, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6167, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6166, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6165, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6164, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6163, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6162, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6161, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6157, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6156, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6155, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (6154, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6153, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6152, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6151, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (6147, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6146, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6145, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6144, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6143, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6142, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6141, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6137, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6136, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6135, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6134, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6133, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6132, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6131, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6127, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6126, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6125, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6124, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6123, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6122, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6121, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6117, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6116, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6115, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (6114, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6113, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6112, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (6111, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5777, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5776, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5775, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5774, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5773, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5772, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5771, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5767, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5766, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5765, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5764, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5763, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5762, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5761, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5757, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5756, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5755, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5754, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5753, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5752, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5751, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5747, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5746, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5745, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5744, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5743, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5742, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5741, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5737, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5736, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5735, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5734, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5733, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5732, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5731, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5727, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5726, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5725, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5724, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5723, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5722, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5721, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5717, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5716, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5715, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5714, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5713, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5712, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5711, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5677, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5676, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5675, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5674, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5673, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5672, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5671, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5667, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5666, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5665, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5664, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5663, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5662, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5661, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5657, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5656, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5655, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5654, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5653, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5652, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5651, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5647, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5646, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5645, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5644, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5643, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5642, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5641, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5637, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5636, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5635, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5634, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5633, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5632, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5631, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5627, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5626, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5625, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5624, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5623, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5622, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5621, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5617, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5616, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5615, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5614, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5613, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5612, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5611, '说服者');
INSERT INTO `cmf_shc_disc_result` VALUES (5577, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5576, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5575, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5574, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5573, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5572, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5571, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5567, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5566, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5565, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5564, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5563, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5562, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5561, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (5557, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5556, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5555, '过度移动');
INSERT INTO `cmf_shc_disc_result` VALUES (5554, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (5553, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5552, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5551, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (5547, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5546, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5545, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5544, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (5543, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5542, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5541, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5537, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5536, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5535, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5534, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5533, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5532, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5531, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5527, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5526, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5525, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5524, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5523, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5522, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5521, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5517, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5516, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5515, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (5514, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5513, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5512, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5511, '激发者');
INSERT INTO `cmf_shc_disc_result` VALUES (5477, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5476, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5475, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5474, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5473, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5472, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5471, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5467, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5466, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5465, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5464, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5463, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5462, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5461, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5457, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5456, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5455, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5454, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5453, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5452, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5451, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5447, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5446, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5445, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5444, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (5443, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5442, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5441, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5437, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5436, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5435, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5434, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5433, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5432, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5431, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5427, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5426, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5425, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5424, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5423, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5422, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5421, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5417, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5416, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5415, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5414, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5413, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5412, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5411, '成果导向者');
INSERT INTO `cmf_shc_disc_result` VALUES (5377, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5376, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5375, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5374, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5373, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5372, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5371, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5367, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5366, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5365, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5364, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5363, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5362, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5361, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5357, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5356, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5355, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5354, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5353, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5352, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5351, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5347, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5346, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5345, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5344, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5343, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5342, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5341, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5337, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5336, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5335, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5334, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5333, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5332, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5331, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5327, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5326, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5325, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5324, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5323, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5322, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5321, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5317, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5316, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5315, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5314, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5313, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5312, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5311, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5277, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5276, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5275, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5274, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5273, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5272, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5271, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5267, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5266, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5265, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5264, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5263, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5262, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5261, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5257, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5256, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5255, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5254, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5253, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5252, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5251, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5247, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5246, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5245, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5244, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5243, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5242, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5241, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5237, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5236, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5235, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5234, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5233, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5232, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5231, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5227, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5226, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5225, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5224, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5223, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5222, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5221, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5217, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5216, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5215, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5214, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5213, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5212, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5211, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5177, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5176, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5175, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5174, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5173, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5172, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5171, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5167, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5166, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5165, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5164, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5163, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5162, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5161, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5157, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5156, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5155, '调查者');
INSERT INTO `cmf_shc_disc_result` VALUES (5154, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5153, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5152, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5151, '成就者');
INSERT INTO `cmf_shc_disc_result` VALUES (5147, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5146, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5145, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5144, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5143, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5142, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5141, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5137, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5136, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5135, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5134, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5133, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5132, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5131, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5127, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5126, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5125, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5124, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5123, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5122, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5121, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5117, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5116, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5115, '创意者');
INSERT INTO `cmf_shc_disc_result` VALUES (5114, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5113, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5112, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (5111, '开创者');
INSERT INTO `cmf_shc_disc_result` VALUES (4777, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4776, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4775, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4774, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4773, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4772, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4771, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4767, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4766, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4765, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4764, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4763, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4762, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4761, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4757, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4756, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4755, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4754, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4753, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4752, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4751, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4747, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4746, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4745, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4744, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4743, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4742, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4741, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4737, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4736, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4735, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4734, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4733, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4732, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4731, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4727, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4726, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4725, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4724, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4723, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4722, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4721, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4717, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4716, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4715, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4714, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4713, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4712, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4711, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4677, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4676, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4675, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4674, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4673, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4672, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4671, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4667, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4666, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4665, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4664, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4663, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4662, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4661, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4657, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4656, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4655, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4654, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4653, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4652, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4651, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4647, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4646, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4645, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4644, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4643, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4642, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4641, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4637, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4636, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4635, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4634, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4633, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4632, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4631, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4627, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4626, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4625, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4624, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4623, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4622, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4621, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4617, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4616, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4615, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4614, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4613, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4612, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4611, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4577, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4576, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4575, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4574, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4573, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4572, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4571, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4567, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4566, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4565, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4564, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4563, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4562, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4561, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (4557, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4556, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4555, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4554, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4553, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4552, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4551, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4547, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4546, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4545, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (4544, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4543, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4542, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4541, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (4537, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4536, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4535, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4534, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4533, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4532, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4531, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4527, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4526, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4525, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4524, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4523, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4522, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4521, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4517, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4516, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4515, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (4514, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4513, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4512, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4511, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (4477, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4476, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4475, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4474, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4473, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4472, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4471, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4467, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4466, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4465, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4464, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4463, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4462, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4461, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4457, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4456, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4455, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4454, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4453, '真业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4452, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4451, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4447, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4446, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4445, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4444, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4443, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4442, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4441, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4437, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4436, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4435, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4434, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4433, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4432, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4431, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4427, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4426, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4425, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4424, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4423, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4422, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4421, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4417, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4416, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4415, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4414, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4413, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4412, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4411, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4377, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4376, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4375, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4374, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4373, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4372, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4371, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4367, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4366, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4365, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4364, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4363, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4362, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4361, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4357, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4356, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4355, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4354, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4353, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4352, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4351, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4347, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4346, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4345, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4344, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4343, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4342, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4341, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4337, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4336, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4335, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4334, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4333, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (4332, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4331, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4327, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4326, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4325, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4324, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4323, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4322, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4321, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4317, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4316, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4315, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4314, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4313, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4312, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4311, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4277, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4276, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4275, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4274, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4273, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4272, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4271, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4267, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4266, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4265, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4264, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4263, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4262, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4261, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4257, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4256, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4255, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4254, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4253, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4252, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4251, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4247, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4246, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4245, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4244, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4243, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4242, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4241, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4237, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4236, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4235, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4234, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4233, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4232, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4231, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4227, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4226, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4225, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4224, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4223, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4222, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4221, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4217, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4216, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4215, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4214, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4213, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4212, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4211, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4177, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4176, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4175, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4174, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4173, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4172, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4171, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4167, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4166, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4165, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4164, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4163, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4162, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4161, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4157, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4156, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4155, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (4154, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4153, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4152, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4151, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (4147, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4146, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4145, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4144, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4143, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4142, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4141, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4137, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4136, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4135, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4134, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4133, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4132, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4131, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4127, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4126, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4125, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4124, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4123, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4122, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4121, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4117, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4116, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4115, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (4114, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4113, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4112, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (4111, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3777, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3776, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3775, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3774, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3773, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3772, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3771, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3767, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3766, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3765, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3764, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3763, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3762, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3761, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3757, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3756, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3755, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3754, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3753, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3752, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3751, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3747, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3746, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3745, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3744, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3743, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3742, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3741, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3737, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3736, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3735, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3734, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3733, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3732, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3731, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3727, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3726, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3725, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3724, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3723, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3722, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3721, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3717, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3716, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3715, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3714, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3713, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3712, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3711, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3677, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3676, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3675, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3674, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3673, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3672, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3671, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3667, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3666, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3665, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3664, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3663, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3662, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3661, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3657, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3656, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3655, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3654, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3653, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3652, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3651, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3647, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3646, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3645, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3644, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3643, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3642, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3641, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3637, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3636, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3635, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3634, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3633, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3632, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3631, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3627, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3626, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3625, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3624, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3623, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3622, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3621, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3617, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3616, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3615, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3614, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3613, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3612, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3611, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3577, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3576, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3575, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3574, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3573, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3572, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3571, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3567, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3566, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3565, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3564, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3563, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3562, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3561, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (3557, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3556, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3555, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3554, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3553, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3552, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3551, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (3547, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3546, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3545, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (3544, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3543, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3542, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3541, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3537, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3536, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3535, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3534, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3533, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3532, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3531, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3527, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3526, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3525, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3524, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3523, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3522, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3521, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3517, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3516, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3515, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (3514, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3513, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3512, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3511, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (3477, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3476, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3475, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3474, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3473, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3472, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3471, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3467, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3466, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3465, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3464, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3463, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3462, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3461, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3457, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3456, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3455, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3454, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3453, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3452, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3451, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3447, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3446, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3445, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3444, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (3443, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (3442, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3441, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3437, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3436, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3435, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3434, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (3433, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (3432, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3431, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3427, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3426, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3425, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3424, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3423, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3422, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3421, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3417, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3416, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3415, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3414, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3413, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3412, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3411, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3377, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3376, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3375, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3374, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3373, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3372, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3371, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3367, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3366, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3365, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3364, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3363, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3362, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3361, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3357, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3356, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3355, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3354, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3353, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3352, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3351, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3347, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3346, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3345, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3344, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (3343, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (3342, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3441, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3337, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3336, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3335, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3334, '蓄势待发');
INSERT INTO `cmf_shc_disc_result` VALUES (3333, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3332, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3331, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3327, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3326, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3325, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3324, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3323, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3322, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3321, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3317, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3316, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3315, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3314, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3313, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3312, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3311, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3277, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3276, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3275, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3274, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3273, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3272, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3271, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3267, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3266, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3265, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3264, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3263, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3262, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3261, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3257, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3256, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3255, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3254, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3253, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3252, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3251, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3247, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3246, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3245, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3244, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3243, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3242, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3241, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3237, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3236, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3235, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3234, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3233, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3232, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3231, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3227, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3226, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3225, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3224, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3223, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3222, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3221, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3217, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3216, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3215, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3214, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3213, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3212, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3211, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3177, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3176, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3175, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3174, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3173, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3172, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3171, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3167, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3166, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3165, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3164, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3163, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3162, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3161, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3157, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3156, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3155, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (3154, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3153, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3152, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3151, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (3147, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3146, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3145, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3144, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3143, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3142, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3141, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3137, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3136, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3135, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3134, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3133, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3132, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3131, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3127, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3126, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3125, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3124, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3123, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3122, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3121, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3117, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3116, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3115, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (3114, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3113, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3112, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (3111, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2777, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2776, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2775, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2774, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2773, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2772, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2771, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2767, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2766, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2765, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2764, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2763, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2762, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2761, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2757, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2756, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2755, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2754, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2753, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2752, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2751, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2747, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2746, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2745, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2744, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2743, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2742, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2741, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2737, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2736, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2735, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2734, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2733, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2732, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2731, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2727, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2726, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2725, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2724, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2723, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2722, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2721, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2717, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2716, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2715, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2714, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2713, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2712, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2711, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2677, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2676, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2675, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2674, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2673, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2672, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2671, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2667, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2666, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2665, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2664, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2663, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2662, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2661, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2657, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2656, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2655, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2654, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2653, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2652, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2651, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2647, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2646, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2645, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2644, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2643, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2642, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2641, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2637, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2636, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2635, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2634, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2633, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2632, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2631, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2627, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2626, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2625, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2624, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2623, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2622, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2621, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2617, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2616, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2615, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2614, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2613, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2612, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2611, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2577, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2576, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2575, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2574, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2573, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2572, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2571, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2567, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2566, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2565, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2564, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2563, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2562, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2561, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (2557, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2556, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2555, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2554, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2553, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2552, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2551, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (2547, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2546, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2545, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (2544, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2543, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2542, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2541, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2537, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2536, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2535, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2534, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2533, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2532, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2531, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2527, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2526, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2525, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2524, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2523, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2522, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2521, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2517, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2516, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2515, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (2514, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2513, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2512, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2511, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (2477, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2476, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2475, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2474, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2473, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2472, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2471, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2467, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2466, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2465, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2464, '专业者 ');
INSERT INTO `cmf_shc_disc_result` VALUES (2463, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2462, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2461, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2457, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2456, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2455, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2454, '专业者 ');
INSERT INTO `cmf_shc_disc_result` VALUES (2453, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2452, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2451, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2447, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2446, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2445, '客观思考者 ');
INSERT INTO `cmf_shc_disc_result` VALUES (2444, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2443, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2442, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2441, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2437, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2436, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2435, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2434, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2433, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2432, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2431, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2427, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2426, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2425, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2424, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2423, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2422, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2421, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2417, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2416, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2415, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2414, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2413, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2412, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2411, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2377, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2376, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2375, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2374, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2373, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2372, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2371, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2367, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2366, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2365, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2364, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2363, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2362, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2361, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2357, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2356, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2355, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2354, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2353, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2352, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2351, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2347, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2346, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2345, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2344, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2343, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2342, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2341, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2337, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2336, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2335, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2334, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2333, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2332, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2331, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2327, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2326, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2325, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2324, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2323, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2322, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2321, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2317, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2316, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2315, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2314, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2313, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2312, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2311, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2277, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2276, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2275, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2274, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2273, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2272, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2271, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2267, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2266, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2265, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2264, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2263, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2262, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2261, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2257, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2256, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2255, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2254, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2253, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2252, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2251, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2247, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2246, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2245, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2244, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2243, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2242, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2241, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2237, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2236, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2235, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2234, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2233, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2232, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2231, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2227, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2226, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2225, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2224, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2223, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2222, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2221, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2217, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2216, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2215, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2214, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2213, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2212, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2211, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2177, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2176, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2175, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2174, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2173, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2172, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2171, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2167, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2166, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2165, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2164, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2163, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2162, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2161, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2157, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2156, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2155, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (2154, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2153, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2152, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2151, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (2147, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2146, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2145, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2144, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2143, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2142, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2141, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2137, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2136, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2135, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2134, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2133, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2132, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2131, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2127, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2126, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2125, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2124, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2123, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2122, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2121, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2117, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2116, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2115, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (2114, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2113, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2112, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (2111, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1777, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1776, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1775, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1774, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1773, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1772, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1771, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1767, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1766, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1765, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1764, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1763, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1762, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1761, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1757, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1756, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1755, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1754, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1753, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1752, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1751, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1747, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1746, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1745, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1744, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1743, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1742, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1741, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1737, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1736, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1735, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1734, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1733, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1732, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1731, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1727, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1726, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1725, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1724, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1723, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1722, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1721, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1717, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1716, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1715, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1714, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1713, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1712, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1711, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1677, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1676, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1675, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1674, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1673, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1672, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1671, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1667, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1666, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1665, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1664, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1663, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1662, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1661, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1657, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1656, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1655, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1654, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1653, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1652, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1651, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1647, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1646, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1645, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1644, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1643, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1642, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1641, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1637, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1636, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1635, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1634, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1633, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1632, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1631, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1627, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1626, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1625, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1624, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1623, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1622, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1621, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1617, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1616, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1615, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1614, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1613, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1612, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1611, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1577, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1576, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1575, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1574, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1573, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1572, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1571, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1567, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1566, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1565, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1564, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1563, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1562, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1561, '经纪人');
INSERT INTO `cmf_shc_disc_result` VALUES (1557, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1556, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1555, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1554, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1553, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1552, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1551, '协谈者');
INSERT INTO `cmf_shc_disc_result` VALUES (1547, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1546, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1545, '务实者');
INSERT INTO `cmf_shc_disc_result` VALUES (1544, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1543, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1542, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1541, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1537, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1536, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1535, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1534, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1533, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1532, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1531, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1527, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1526, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1525, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1524, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1523, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1522, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1521, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1517, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1516, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1515, '评估者');
INSERT INTO `cmf_shc_disc_result` VALUES (1514, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1513, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1512, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1511, '推广者');
INSERT INTO `cmf_shc_disc_result` VALUES (1477, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1476, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1475, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1474, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1473, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1472, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1471, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1467, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1466, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1465, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1464, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1463, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1462, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1461, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1457, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1456, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1455, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1454, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1453, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1452, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1451, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1447, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1446, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1445, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1444, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1443, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1442, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1441, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1437, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1436, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1435, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1434, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1433, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1432, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1431, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1427, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1426, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1425, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1424, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1423, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1422, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1421, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1417, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1416, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1415, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1414, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1413, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1412, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1411, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1377, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1376, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1375, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1374, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1373, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1372, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1371, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1367, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1366, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1365, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1364, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1363, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1362, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1361, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1357, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1356, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1355, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1354, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1353, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1352, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1351, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1347, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1346, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1345, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1344, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1343, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1342, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1341, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1337, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1336, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1335, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1334, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1333, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1332, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1331, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1327, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1326, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1325, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1324, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1323, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1322, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1321, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1317, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1316, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1315, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1314, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1313, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1312, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1311, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1277, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1276, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1275, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1274, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1273, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1272, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1271, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1267, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1266, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1265, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1264, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1263, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1262, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1261, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1257, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1256, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1255, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1254, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1253, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1252, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1251, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1247, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1246, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1245, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1244, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1243, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1242, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1241, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1237, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1236, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1235, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1234, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1233, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1232, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1231, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1227, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1226, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1225, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1224, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1223, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1222, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1221, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1217, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1216, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1215, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1214, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1213, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1212, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1211, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1177, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1176, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1175, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1174, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1173, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1172, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1171, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1167, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1166, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1165, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1164, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1163, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1162, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1161, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1151, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1156, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1155, '完美主义者');
INSERT INTO `cmf_shc_disc_result` VALUES (1154, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1153, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1152, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1151, '专业者');
INSERT INTO `cmf_shc_disc_result` VALUES (1147, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1146, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1145, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1144, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1143, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1142, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1141, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1137, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1136, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1135, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1134, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1133, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1132, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1131, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1127, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1126, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1125, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1124, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1123, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1122, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1121, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1117, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1116, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1115, '客观思考者');
INSERT INTO `cmf_shc_disc_result` VALUES (1114, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1113, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1112, '低调移动');
INSERT INTO `cmf_shc_disc_result` VALUES (1111, '低调移动');

-- ----------------------------
-- Table structure for cmf_shc_disk
-- ----------------------------
DROP TABLE IF EXISTS `cmf_shc_disk`;
CREATE TABLE `cmf_shc_disk`  (
  `id` int(11) NULL DEFAULT NULL,
  `m1` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `m2` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `m3` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `m4` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `l1` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `l2` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `l3` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `l4` varchar(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_shc_disk
-- ----------------------------
INSERT INTO `cmf_shc_disk` VALUES (1, '4', '2', '5', '3', '4', '2', '5', '3');
INSERT INTO `cmf_shc_disk` VALUES (2, '5', '2', '4', '3', '5', '2', '4', '0');
INSERT INTO `cmf_shc_disk` VALUES (3, '4', '5', '2', '0', '0', '5', '2', '3');
INSERT INTO `cmf_shc_disk` VALUES (4, '4', '5', '3', '2', '4', '5', '3', '2');
INSERT INTO `cmf_shc_disk` VALUES (5, '2', '5', '4', '3', '2', '5', '4', '3');
INSERT INTO `cmf_shc_disk` VALUES (6, '3', '4', '0', '0', '3', '0', '5', '2');
INSERT INTO `cmf_shc_disk` VALUES (7, '4', '5', '2', '0', '4', '5', '2', '3');
INSERT INTO `cmf_shc_disk` VALUES (8, '4', '5', '3', '2', '4', '0', '3', '2');
INSERT INTO `cmf_shc_disk` VALUES (9, '5', '3', '4', '2', '5', '3', '4', '2');
INSERT INTO `cmf_shc_disk` VALUES (10, '2', '4', '3', '0', '2', '4', '3', '5');
INSERT INTO `cmf_shc_disk` VALUES (11, '5', '3', '2', '4', '5', '3', '2', '4');
INSERT INTO `cmf_shc_disk` VALUES (12, '4', '3', '5', '2', '4', '3', '5', '2');
INSERT INTO `cmf_shc_disk` VALUES (13, '2', '3', '4', '5', '2', '3', '4', '5');
INSERT INTO `cmf_shc_disk` VALUES (14, '5', '3', '2', '4', '5', '3', '2', '4');
INSERT INTO `cmf_shc_disk` VALUES (15, '4', '5', '2', '3', '4', '0', '2', '3');
INSERT INTO `cmf_shc_disk` VALUES (16, '5', '2', '3', '4', '5', '2', '3', '4');
INSERT INTO `cmf_shc_disk` VALUES (17, '4', '3', '2', '5', '4', '3', '2', '5');
INSERT INTO `cmf_shc_disk` VALUES (18, '3', '2', '5', '4', '3', '0', '5', '4');
INSERT INTO `cmf_shc_disk` VALUES (19, '2', '4', '3', '0', '2', '4', '3', '5');
INSERT INTO `cmf_shc_disk` VALUES (20, '4', '3', '0', '2', '4', '3', '5', '2');
INSERT INTO `cmf_shc_disk` VALUES (21, '5', '3', '4', '2', '5', '3', '4', '2');
INSERT INTO `cmf_shc_disk` VALUES (22, '4', '5', '2', '3', '4', '5', '2', '3');
INSERT INTO `cmf_shc_disk` VALUES (23, '4', '5', '2', '3', '4', '5', '2', '3');
INSERT INTO `cmf_shc_disk` VALUES (24, '4', '3', '2', '5', '4', '3', '2', '5');
INSERT INTO `cmf_shc_disk` VALUES (25, '2', '5', '3', '4', '2', '5', '3', '4');
INSERT INTO `cmf_shc_disk` VALUES (26, '4', '5', '2', '3', '4', '5', '2', '3');
INSERT INTO `cmf_shc_disk` VALUES (27, '2', '3', '4', '5', '2', '3', '4', '5');
INSERT INTO `cmf_shc_disk` VALUES (28, '5', '2', '4', '3', '5', '2', '4', '3');

-- ----------------------------
-- Table structure for cmf_shc_quest_answer
-- ----------------------------
DROP TABLE IF EXISTS `cmf_shc_quest_answer`;
CREATE TABLE `cmf_shc_quest_answer`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `answer` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `score` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `desc` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `add_time` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_shc_quest_answer
-- ----------------------------
INSERT INTO `cmf_shc_quest_answer` VALUES (1, 'afeef', '{\"0\":{\"id\":1,\"answer\":\"顺时针\",\"score\":1},\"1\":{\"id\":2,\"answer\":\"B\",\"score\":1},\"2\":{\"id\":2,\"answer\":\"恬静的，悠闲地\",\"score\":1},\"3\":{\"id\":2,\"answer\":\"2\",\"score\":2},\"4\":{\"id\":2,\"answer\":\"2\",\"score\":3},\"5\":{\"id\":1,\"answer\":\"苹果\",\"score\":2},\"6\":{\"id\":2,\"answer\":\"男子有心事儿不知道该不该说\",\"score\":1},\"7\":{\"id\":1,\"answer\":\"一个陀螺；一个建筑物\",\"score\":2},\"8\":{\"id\":2,\"answer\":\"两个姑娘\",\"score\":1},\"9\":{\"id\":2,\"answer\":\"B\",\"score\":3}}', '17', '惯用脑：通过测试得分可以看出来，你更擅长使用右脑。你在逻辑思维方面欠缺，但是在情绪感受方面有着良好的表现，这反映了你有良好的感性思维。同时，你在事物的组织性方面也欠缺，但是在想象力方面会更加优秀，所以你有较强的艺术天赋。研究表明，人们对于右脑的开发利用度非常的低，而你却是非常难得的。', NULL);
INSERT INTO `cmf_shc_quest_answer` VALUES (2, 'awf', '{\"0\":{\"id\":2,\"answer\":\"逆时针\",\"score\":2},\"1\":{\"id\":2,\"answer\":\"B\",\"score\":1},\"2\":{\"id\":2,\"answer\":\"恬静的，悠闲地\",\"score\":1},\"3\":{\"id\":3,\"answer\":\"3\",\"score\":4},\"4\":{\"id\":4,\"answer\":\"4\",\"score\":2},\"5\":{\"id\":1,\"answer\":\"苹果\",\"score\":2},\"6\":{\"id\":2,\"answer\":\"男子有心事儿不知道该不该说\",\"score\":1},\"7\":{\"id\":2,\"answer\":\"一个戴帽子的人；一个站立的狗\",\"score\":1},\"8\":{\"id\":2,\"answer\":\"两个姑娘\",\"score\":1},\"9\":{\"id\":3,\"answer\":\"C\",\"score\":2}}', '17', '惯用脑：通过测试得分可以看出来，你更擅长使用右脑。你在逻辑思维方面欠缺，但是在情绪感受方面有着良好的表现，这反映了你有良好的感性思维。同时，你在事物的组织性方面也欠缺，但是在想象力方面会更加优秀，所以你有较强的艺术天赋。研究表明，人们对于右脑的开发利用度非常的低，而你却是非常难得的。', NULL);
INSERT INTO `cmf_shc_quest_answer` VALUES (3, 'fe', '{\"0\":{\"id\":2,\"answer\":\"逆时针\",\"score\":2},\"1\":{\"id\":2,\"answer\":\"B\",\"score\":1},\"2\":{\"id\":2,\"answer\":\"恬静的，悠闲地\",\"score\":1},\"3\":{\"id\":1,\"answer\":\"1\",\"score\":1},\"4\":{\"id\":2,\"answer\":\"2\",\"score\":3},\"5\":{\"id\":2,\"answer\":\"人脸\",\"score\":1},\"6\":{\"id\":2,\"answer\":\"男子有心事儿不知道该不该说\",\"score\":1},\"7\":{\"id\":1,\"answer\":\"一个陀螺；一个建筑物\",\"score\":2},\"8\":{\"id\":2,\"answer\":\"两个姑娘\",\"score\":1},\"9\":{\"id\":2,\"answer\":\"B\",\"score\":3}}', '16', '惯用脑：通过测试得分可以看出来，你更擅长使用右脑。你在逻辑思维方面欠缺，但是在情绪感受方面有着良好的表现，这反映了你有良好的感性思维。同时，你在事物的组织性方面也欠缺，但是在想象力方面会更加优秀，所以你有较强的艺术天赋。研究表明，人们对于右脑的开发利用度非常的低，而你却是非常难得的。', NULL);
INSERT INTO `cmf_shc_quest_answer` VALUES (4, 'eeee', '{\"0\":{\"id\":2,\"answer\":\"逆时针\",\"score\":2},\"1\":{\"id\":1,\"answer\":\"A\",\"score\":2},\"2\":{\"id\":2,\"answer\":\"恬静的，悠闲地\",\"score\":1},\"3\":{\"id\":1,\"answer\":\"1\",\"score\":1},\"4\":{\"id\":2,\"answer\":\"2\",\"score\":3},\"5\":{\"id\":2,\"answer\":\"人脸\",\"score\":1},\"6\":{\"id\":2,\"answer\":\"男子有心事儿不知道该不该说\",\"score\":1},\"7\":{\"id\":2,\"answer\":\"一个戴帽子的人；一个站立的狗\",\"score\":1},\"8\":{\"id\":2,\"answer\":\"两个姑娘\",\"score\":1},\"9\":{\"id\":2,\"answer\":\"B\",\"score\":3}}', '16', '惯用脑：通过测试得分可以看出来，你更擅长使用右脑。你在逻辑思维方面欠缺，但是在情绪感受方面有着良好的表现，这反映了你有良好的感性思维。同时，你在事物的组织性方面也欠缺，但是在想象力方面会更加优秀，所以你有较强的艺术天赋。研究表明，人们对于右脑的开发利用度非常的低，而你却是非常难得的。', NULL);
INSERT INTO `cmf_shc_quest_answer` VALUES (5, '吴志忠', '{\"0\":{\"id\":2,\"answer\":\"逆时针\",\"score\":2},\"1\":{\"id\":1,\"answer\":\"A\",\"score\":2},\"2\":{\"id\":2,\"answer\":\"恬静的，悠闲地\",\"score\":1},\"3\":{\"id\":2,\"answer\":\"2\",\"score\":2},\"4\":{\"id\":2,\"answer\":\"2\",\"score\":3},\"5\":{\"id\":2,\"answer\":\"人脸\",\"score\":1},\"6\":{\"id\":1,\"answer\":\"男子与母亲吵架了\",\"score\":2},\"7\":{\"id\":2,\"answer\":\"一个戴帽子的人；一个站立的狗\",\"score\":1},\"8\":{\"id\":2,\"answer\":\"两个姑娘\",\"score\":1},\"9\":{\"id\":3,\"answer\":\"C\",\"score\":2}}', '17', '惯用脑：通过测试得分可以看出来，你更擅长使用右脑。你在逻辑思维方面欠缺，但是在情绪感受方面有着良好的表现，这反映了你有良好的感性思维。同时，你在事物的组织性方面也欠缺，但是在想象力方面会更加优秀，所以你有较强的艺术天赋。研究表明，人们对于右脑的开发利用度非常的低，而你却是非常难得的。', NULL);
INSERT INTO `cmf_shc_quest_answer` VALUES (6, 'ef', '{\"0\":{\"id\":2,\"answer\":\"逆时针\",\"score\":2},\"1\":{\"id\":1,\"answer\":\"A\",\"score\":2},\"2\":{\"id\":2,\"answer\":\"恬静的，悠闲地\",\"score\":1},\"3\":{\"id\":2,\"answer\":\"2\",\"score\":2},\"4\":{\"id\":2,\"answer\":\"2\",\"score\":3},\"5\":{\"id\":2,\"answer\":\"人脸\",\"score\":1},\"6\":{\"id\":1,\"answer\":\"男子与母亲吵架了\",\"score\":2},\"7\":{\"id\":2,\"answer\":\"一个戴帽子的人；一个站立的狗\",\"score\":1},\"8\":{\"id\":2,\"answer\":\"两个姑娘\",\"score\":1},\"9\":{\"id\":1,\"answer\":\"A\",\"score\":4}}', '19', '惯用脑：通过测试得分可以看出来，你更擅长使用左脑。你在情绪感受方面欠缺，但是在逻辑思维方面有着良好的表现，这反映了你有良好的理性思维。同时，你在想象力方面有些欠缺，但是在事物的组织性方面更加优秀，所以你有较强的统计推理能力。', '2019/07/31 10:16:18');

-- ----------------------------
-- Table structure for cmf_slide
-- ----------------------------
DROP TABLE IF EXISTS `cmf_slide`;
CREATE TABLE `cmf_slide`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态,1:显示,0不显示',
  `delete_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '删除时间',
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '幻灯片分类',
  `remark` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '分类备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '幻灯片表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_slide
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_slide_item
-- ----------------------------
DROP TABLE IF EXISTS `cmf_slide_item`;
CREATE TABLE `cmf_slide_item`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `slide_id` int(11) NOT NULL DEFAULT 0 COMMENT '幻灯片id',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态,1:显示;0:隐藏',
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '幻灯片名称',
  `image` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '幻灯片图片',
  `url` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '幻灯片链接',
  `target` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '友情链接打开方式',
  `description` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '幻灯片描述',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '幻灯片内容',
  `more` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '扩展信息',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `slide_id`(`slide_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '幻灯片子项表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_slide_item
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_theme
-- ----------------------------
DROP TABLE IF EXISTS `cmf_theme`;
CREATE TABLE `cmf_theme`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '安装时间',
  `update_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '最后升级时间',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '模板状态,1:正在使用;0:未使用',
  `is_compiled` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否为已编译模板',
  `theme` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '主题目录名，用于主题的维一标识',
  `name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '主题名称',
  `version` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '主题版本号',
  `demo_url` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '演示地址，带协议',
  `thumbnail` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '缩略图',
  `author` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '主题作者',
  `author_url` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '作者网站链接',
  `lang` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '支持语言',
  `keywords` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '主题关键字',
  `description` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '主题描述',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_theme
-- ----------------------------
INSERT INTO `cmf_theme` VALUES (1, 0, 0, 0, 0, 'default', 'default', '1.0.0', 'http://demo.thinkcmf.com', '', 'ThinkCMF', 'http://www.thinkcmf.com', 'zh-cn', 'ThinkCMF默认模板', 'ThinkCMF默认模板');
INSERT INTO `cmf_theme` VALUES (2, 0, 0, 0, 0, 'simpleboot3', 'simpleboot3', '1.0.2', 'http://demo.thinkcmf.com', '', 'ThinkCMF', 'http://www.thinkcmf.com', 'zh-cn', 'ThinkCMF模板', 'ThinkCMF默认模板');

-- ----------------------------
-- Table structure for cmf_theme_file
-- ----------------------------
DROP TABLE IF EXISTS `cmf_theme_file`;
CREATE TABLE `cmf_theme_file`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `is_public` tinyint(4) NOT NULL DEFAULT 0 COMMENT '是否公共的模板文件',
  `list_order` float NOT NULL DEFAULT 10000 COMMENT '排序',
  `theme` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '模板名称',
  `name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '模板文件名',
  `action` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '操作',
  `file` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '模板文件，相对于模板根目录，如Portal/index.html',
  `description` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '模板文件描述',
  `more` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '模板更多配置,用户自己后台设置的',
  `config_more` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '模板更多配置,来源模板的配置文件',
  `draft_more` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '模板更多配置,用户临时保存的配置',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_theme_file
-- ----------------------------
INSERT INTO `cmf_theme_file` VALUES (1, 0, 10, 'simpleboot3', '文章页', 'portal/Article/index', 'portal/article', '文章页模板文件', '{\"vars\":{\"hot_articles_category_id\":{\"title\":\"Hot Articles\\u5206\\u7c7bID\",\"value\":\"1\",\"type\":\"text\",\"tip\":\"\",\"rule\":[]}}}', '{\"vars\":{\"hot_articles_category_id\":{\"title\":\"Hot Articles\\u5206\\u7c7bID\",\"value\":\"1\",\"type\":\"text\",\"tip\":\"\",\"rule\":[]}}}', NULL);
INSERT INTO `cmf_theme_file` VALUES (2, 0, 10, 'simpleboot3', '联系我们页', 'portal/Page/index', 'portal/contact', '联系我们页模板文件', '{\"vars\":{\"baidu_map_info_window_text\":{\"title\":\"\\u767e\\u5ea6\\u5730\\u56fe\\u6807\\u6ce8\\u6587\\u5b57\",\"name\":\"baidu_map_info_window_text\",\"value\":\"ThinkCMF<br\\/><span class=\'\'>\\u5730\\u5740\\uff1a\\u4e0a\\u6d77\\u5e02\\u5f90\\u6c47\\u533a\\u659c\\u571f\\u8def2601\\u53f7<\\/span>\",\"type\":\"text\",\"tip\":\"\\u767e\\u5ea6\\u5730\\u56fe\\u6807\\u6ce8\\u6587\\u5b57,\\u652f\\u6301\\u7b80\\u5355html\\u4ee3\\u7801\",\"rule\":[]},\"company_location\":{\"title\":\"\\u516c\\u53f8\\u5750\\u6807\",\"value\":\"\",\"type\":\"location\",\"tip\":\"\",\"rule\":{\"require\":true}},\"address_cn\":{\"title\":\"\\u516c\\u53f8\\u5730\\u5740\",\"value\":\"\\u4e0a\\u6d77\\u5e02\\u5f90\\u6c47\\u533a\\u659c\\u571f\\u8def0001\\u53f7\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"address_en\":{\"title\":\"\\u516c\\u53f8\\u5730\\u5740\\uff08\\u82f1\\u6587\\uff09\",\"value\":\"NO.0001 Xie Tu Road, Shanghai China\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"email\":{\"title\":\"\\u516c\\u53f8\\u90ae\\u7bb1\",\"value\":\"catman@thinkcmf.com\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"phone_cn\":{\"title\":\"\\u516c\\u53f8\\u7535\\u8bdd\",\"value\":\"021 1000 0001\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"phone_en\":{\"title\":\"\\u516c\\u53f8\\u7535\\u8bdd\\uff08\\u82f1\\u6587\\uff09\",\"value\":\"+8621 1000 0001\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"qq\":{\"title\":\"\\u8054\\u7cfbQQ\",\"value\":\"478519726\",\"type\":\"text\",\"tip\":\"\\u591a\\u4e2a QQ\\u4ee5\\u82f1\\u6587\\u9017\\u53f7\\u9694\\u5f00\",\"rule\":{\"require\":true}}}}', '{\"vars\":{\"baidu_map_info_window_text\":{\"title\":\"\\u767e\\u5ea6\\u5730\\u56fe\\u6807\\u6ce8\\u6587\\u5b57\",\"name\":\"baidu_map_info_window_text\",\"value\":\"ThinkCMF<br\\/><span class=\'\'>\\u5730\\u5740\\uff1a\\u4e0a\\u6d77\\u5e02\\u5f90\\u6c47\\u533a\\u659c\\u571f\\u8def2601\\u53f7<\\/span>\",\"type\":\"text\",\"tip\":\"\\u767e\\u5ea6\\u5730\\u56fe\\u6807\\u6ce8\\u6587\\u5b57,\\u652f\\u6301\\u7b80\\u5355html\\u4ee3\\u7801\",\"rule\":[]},\"company_location\":{\"title\":\"\\u516c\\u53f8\\u5750\\u6807\",\"value\":\"\",\"type\":\"location\",\"tip\":\"\",\"rule\":{\"require\":true}},\"address_cn\":{\"title\":\"\\u516c\\u53f8\\u5730\\u5740\",\"value\":\"\\u4e0a\\u6d77\\u5e02\\u5f90\\u6c47\\u533a\\u659c\\u571f\\u8def0001\\u53f7\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"address_en\":{\"title\":\"\\u516c\\u53f8\\u5730\\u5740\\uff08\\u82f1\\u6587\\uff09\",\"value\":\"NO.0001 Xie Tu Road, Shanghai China\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"email\":{\"title\":\"\\u516c\\u53f8\\u90ae\\u7bb1\",\"value\":\"catman@thinkcmf.com\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"phone_cn\":{\"title\":\"\\u516c\\u53f8\\u7535\\u8bdd\",\"value\":\"021 1000 0001\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"phone_en\":{\"title\":\"\\u516c\\u53f8\\u7535\\u8bdd\\uff08\\u82f1\\u6587\\uff09\",\"value\":\"+8621 1000 0001\",\"type\":\"text\",\"tip\":\"\",\"rule\":{\"require\":true}},\"qq\":{\"title\":\"\\u8054\\u7cfbQQ\",\"value\":\"478519726\",\"type\":\"text\",\"tip\":\"\\u591a\\u4e2a QQ\\u4ee5\\u82f1\\u6587\\u9017\\u53f7\\u9694\\u5f00\",\"rule\":{\"require\":true}}}}', NULL);
INSERT INTO `cmf_theme_file` VALUES (3, 0, 5, 'simpleboot3', '首页', 'portal/Index/index', 'portal/index', '首页模板文件', '{\"vars\":{\"top_slide\":{\"title\":\"\\u9876\\u90e8\\u5e7b\\u706f\\u7247\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"admin\\/Slide\\/index\",\"multi\":false},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u9876\\u90e8\\u5e7b\\u706f\\u7247\",\"tip\":\"\\u9876\\u90e8\\u5e7b\\u706f\\u7247\",\"rule\":{\"require\":true}}},\"widgets\":{\"features\":{\"title\":\"\\u5feb\\u901f\\u4e86\\u89e3ThinkCMF\",\"display\":\"1\",\"vars\":{\"sub_title\":{\"title\":\"\\u526f\\u6807\\u9898\",\"value\":\"Quickly understand the ThinkCMF\",\"type\":\"text\",\"placeholder\":\"\\u8bf7\\u8f93\\u5165\\u526f\\u6807\\u9898\",\"tip\":\"\",\"rule\":{\"require\":true}},\"features\":{\"title\":\"\\u7279\\u6027\\u4ecb\\u7ecd\",\"value\":[{\"title\":\"MVC\\u5206\\u5c42\\u6a21\\u5f0f\",\"icon\":\"bars\",\"content\":\"\\u4f7f\\u7528MVC\\u5e94\\u7528\\u7a0b\\u5e8f\\u88ab\\u5206\\u6210\\u4e09\\u4e2a\\u6838\\u5fc3\\u90e8\\u4ef6\\uff1a\\u6a21\\u578b\\uff08M\\uff09\\u3001\\u89c6\\u56fe\\uff08V\\uff09\\u3001\\u63a7\\u5236\\u5668\\uff08C\\uff09\\uff0c\\u4ed6\\u4e0d\\u662f\\u4e00\\u4e2a\\u65b0\\u7684\\u6982\\u5ff5\\uff0c\\u53ea\\u662fThinkCMF\\u5c06\\u5176\\u53d1\\u6325\\u5230\\u4e86\\u6781\\u81f4\\u3002\"},{\"title\":\"\\u7528\\u6237\\u7ba1\\u7406\",\"icon\":\"group\",\"content\":\"ThinkCMF\\u5185\\u7f6e\\u4e86\\u7075\\u6d3b\\u7684\\u7528\\u6237\\u7ba1\\u7406\\u65b9\\u5f0f\\uff0c\\u5e76\\u53ef\\u76f4\\u63a5\\u4e0e\\u7b2c\\u4e09\\u65b9\\u7ad9\\u70b9\\u8fdb\\u884c\\u4e92\\u8054\\u4e92\\u901a\\uff0c\\u5982\\u679c\\u4f60\\u613f\\u610f\\u751a\\u81f3\\u53ef\\u4ee5\\u5bf9\\u5355\\u4e2a\\u7528\\u6237\\u6216\\u7fa4\\u4f53\\u7528\\u6237\\u7684\\u884c\\u4e3a\\u8fdb\\u884c\\u8bb0\\u5f55\\u53ca\\u5206\\u4eab\\uff0c\\u4e3a\\u60a8\\u7684\\u8fd0\\u8425\\u51b3\\u7b56\\u63d0\\u4f9b\\u6709\\u6548\\u53c2\\u8003\\u6570\\u636e\\u3002\"},{\"title\":\"\\u4e91\\u7aef\\u90e8\\u7f72\",\"icon\":\"cloud\",\"content\":\"\\u901a\\u8fc7\\u9a71\\u52a8\\u7684\\u65b9\\u5f0f\\u53ef\\u4ee5\\u8f7b\\u677e\\u652f\\u6301\\u4e91\\u5e73\\u53f0\\u7684\\u90e8\\u7f72\\uff0c\\u8ba9\\u4f60\\u7684\\u7f51\\u7ad9\\u65e0\\u7f1d\\u8fc1\\u79fb\\uff0c\\u5185\\u7f6e\\u5df2\\u7ecf\\u652f\\u6301SAE\\u3001BAE\\uff0c\\u6b63\\u5f0f\\u7248\\u5c06\\u5bf9\\u4e91\\u7aef\\u90e8\\u7f72\\u8fdb\\u884c\\u8fdb\\u4e00\\u6b65\\u4f18\\u5316\\u3002\"},{\"title\":\"\\u5b89\\u5168\\u7b56\\u7565\",\"icon\":\"heart\",\"content\":\"\\u63d0\\u4f9b\\u7684\\u7a33\\u5065\\u7684\\u5b89\\u5168\\u7b56\\u7565\\uff0c\\u5305\\u62ec\\u5907\\u4efd\\u6062\\u590d\\uff0c\\u5bb9\\u9519\\uff0c\\u9632\\u6cbb\\u6076\\u610f\\u653b\\u51fb\\u767b\\u9646\\uff0c\\u7f51\\u9875\\u9632\\u7be1\\u6539\\u7b49\\u591a\\u9879\\u5b89\\u5168\\u7ba1\\u7406\\u529f\\u80fd\\uff0c\\u4fdd\\u8bc1\\u7cfb\\u7edf\\u5b89\\u5168\\uff0c\\u53ef\\u9760\\uff0c\\u7a33\\u5b9a\\u7684\\u8fd0\\u884c\\u3002\"},{\"title\":\"\\u5e94\\u7528\\u6a21\\u5757\\u5316\",\"icon\":\"cubes\",\"content\":\"\\u63d0\\u51fa\\u5168\\u65b0\\u7684\\u5e94\\u7528\\u6a21\\u5f0f\\u8fdb\\u884c\\u6269\\u5c55\\uff0c\\u4e0d\\u7ba1\\u662f\\u4f60\\u5f00\\u53d1\\u4e00\\u4e2a\\u5c0f\\u529f\\u80fd\\u8fd8\\u662f\\u4e00\\u4e2a\\u5168\\u65b0\\u7684\\u7ad9\\u70b9\\uff0c\\u5728ThinkCMF\\u4e2d\\u4f60\\u53ea\\u662f\\u589e\\u52a0\\u4e86\\u4e00\\u4e2aAPP\\uff0c\\u6bcf\\u4e2a\\u72ec\\u7acb\\u8fd0\\u884c\\u4e92\\u4e0d\\u5f71\\u54cd\\uff0c\\u4fbf\\u4e8e\\u7075\\u6d3b\\u6269\\u5c55\\u548c\\u4e8c\\u6b21\\u5f00\\u53d1\\u3002\"},{\"title\":\"\\u514d\\u8d39\\u5f00\\u6e90\",\"icon\":\"certificate\",\"content\":\"\\u4ee3\\u7801\\u9075\\u5faaApache2\\u5f00\\u6e90\\u534f\\u8bae\\uff0c\\u514d\\u8d39\\u4f7f\\u7528\\uff0c\\u5bf9\\u5546\\u4e1a\\u7528\\u6237\\u4e5f\\u65e0\\u4efb\\u4f55\\u9650\\u5236\\u3002\"}],\"type\":\"array\",\"item\":{\"title\":{\"title\":\"\\u6807\\u9898\",\"value\":\"\",\"type\":\"text\",\"rule\":{\"require\":true}},\"icon\":{\"title\":\"\\u56fe\\u6807\",\"value\":\"\",\"type\":\"text\"},\"content\":{\"title\":\"\\u63cf\\u8ff0\",\"value\":\"\",\"type\":\"textarea\"}},\"tip\":\"\"}}},\"last_news\":{\"title\":\"\\u6700\\u65b0\\u8d44\\u8baf\",\"display\":\"1\",\"vars\":{\"last_news_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/Category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}}}}', '{\"vars\":{\"top_slide\":{\"title\":\"\\u9876\\u90e8\\u5e7b\\u706f\\u7247\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"admin\\/Slide\\/index\",\"multi\":false},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u9876\\u90e8\\u5e7b\\u706f\\u7247\",\"tip\":\"\\u9876\\u90e8\\u5e7b\\u706f\\u7247\",\"rule\":{\"require\":true}}},\"widgets\":{\"features\":{\"title\":\"\\u5feb\\u901f\\u4e86\\u89e3ThinkCMF\",\"display\":\"1\",\"vars\":{\"sub_title\":{\"title\":\"\\u526f\\u6807\\u9898\",\"value\":\"Quickly understand the ThinkCMF\",\"type\":\"text\",\"placeholder\":\"\\u8bf7\\u8f93\\u5165\\u526f\\u6807\\u9898\",\"tip\":\"\",\"rule\":{\"require\":true}},\"features\":{\"title\":\"\\u7279\\u6027\\u4ecb\\u7ecd\",\"value\":[{\"title\":\"MVC\\u5206\\u5c42\\u6a21\\u5f0f\",\"icon\":\"bars\",\"content\":\"\\u4f7f\\u7528MVC\\u5e94\\u7528\\u7a0b\\u5e8f\\u88ab\\u5206\\u6210\\u4e09\\u4e2a\\u6838\\u5fc3\\u90e8\\u4ef6\\uff1a\\u6a21\\u578b\\uff08M\\uff09\\u3001\\u89c6\\u56fe\\uff08V\\uff09\\u3001\\u63a7\\u5236\\u5668\\uff08C\\uff09\\uff0c\\u4ed6\\u4e0d\\u662f\\u4e00\\u4e2a\\u65b0\\u7684\\u6982\\u5ff5\\uff0c\\u53ea\\u662fThinkCMF\\u5c06\\u5176\\u53d1\\u6325\\u5230\\u4e86\\u6781\\u81f4\\u3002\"},{\"title\":\"\\u7528\\u6237\\u7ba1\\u7406\",\"icon\":\"group\",\"content\":\"ThinkCMF\\u5185\\u7f6e\\u4e86\\u7075\\u6d3b\\u7684\\u7528\\u6237\\u7ba1\\u7406\\u65b9\\u5f0f\\uff0c\\u5e76\\u53ef\\u76f4\\u63a5\\u4e0e\\u7b2c\\u4e09\\u65b9\\u7ad9\\u70b9\\u8fdb\\u884c\\u4e92\\u8054\\u4e92\\u901a\\uff0c\\u5982\\u679c\\u4f60\\u613f\\u610f\\u751a\\u81f3\\u53ef\\u4ee5\\u5bf9\\u5355\\u4e2a\\u7528\\u6237\\u6216\\u7fa4\\u4f53\\u7528\\u6237\\u7684\\u884c\\u4e3a\\u8fdb\\u884c\\u8bb0\\u5f55\\u53ca\\u5206\\u4eab\\uff0c\\u4e3a\\u60a8\\u7684\\u8fd0\\u8425\\u51b3\\u7b56\\u63d0\\u4f9b\\u6709\\u6548\\u53c2\\u8003\\u6570\\u636e\\u3002\"},{\"title\":\"\\u4e91\\u7aef\\u90e8\\u7f72\",\"icon\":\"cloud\",\"content\":\"\\u901a\\u8fc7\\u9a71\\u52a8\\u7684\\u65b9\\u5f0f\\u53ef\\u4ee5\\u8f7b\\u677e\\u652f\\u6301\\u4e91\\u5e73\\u53f0\\u7684\\u90e8\\u7f72\\uff0c\\u8ba9\\u4f60\\u7684\\u7f51\\u7ad9\\u65e0\\u7f1d\\u8fc1\\u79fb\\uff0c\\u5185\\u7f6e\\u5df2\\u7ecf\\u652f\\u6301SAE\\u3001BAE\\uff0c\\u6b63\\u5f0f\\u7248\\u5c06\\u5bf9\\u4e91\\u7aef\\u90e8\\u7f72\\u8fdb\\u884c\\u8fdb\\u4e00\\u6b65\\u4f18\\u5316\\u3002\"},{\"title\":\"\\u5b89\\u5168\\u7b56\\u7565\",\"icon\":\"heart\",\"content\":\"\\u63d0\\u4f9b\\u7684\\u7a33\\u5065\\u7684\\u5b89\\u5168\\u7b56\\u7565\\uff0c\\u5305\\u62ec\\u5907\\u4efd\\u6062\\u590d\\uff0c\\u5bb9\\u9519\\uff0c\\u9632\\u6cbb\\u6076\\u610f\\u653b\\u51fb\\u767b\\u9646\\uff0c\\u7f51\\u9875\\u9632\\u7be1\\u6539\\u7b49\\u591a\\u9879\\u5b89\\u5168\\u7ba1\\u7406\\u529f\\u80fd\\uff0c\\u4fdd\\u8bc1\\u7cfb\\u7edf\\u5b89\\u5168\\uff0c\\u53ef\\u9760\\uff0c\\u7a33\\u5b9a\\u7684\\u8fd0\\u884c\\u3002\"},{\"title\":\"\\u5e94\\u7528\\u6a21\\u5757\\u5316\",\"icon\":\"cubes\",\"content\":\"\\u63d0\\u51fa\\u5168\\u65b0\\u7684\\u5e94\\u7528\\u6a21\\u5f0f\\u8fdb\\u884c\\u6269\\u5c55\\uff0c\\u4e0d\\u7ba1\\u662f\\u4f60\\u5f00\\u53d1\\u4e00\\u4e2a\\u5c0f\\u529f\\u80fd\\u8fd8\\u662f\\u4e00\\u4e2a\\u5168\\u65b0\\u7684\\u7ad9\\u70b9\\uff0c\\u5728ThinkCMF\\u4e2d\\u4f60\\u53ea\\u662f\\u589e\\u52a0\\u4e86\\u4e00\\u4e2aAPP\\uff0c\\u6bcf\\u4e2a\\u72ec\\u7acb\\u8fd0\\u884c\\u4e92\\u4e0d\\u5f71\\u54cd\\uff0c\\u4fbf\\u4e8e\\u7075\\u6d3b\\u6269\\u5c55\\u548c\\u4e8c\\u6b21\\u5f00\\u53d1\\u3002\"},{\"title\":\"\\u514d\\u8d39\\u5f00\\u6e90\",\"icon\":\"certificate\",\"content\":\"\\u4ee3\\u7801\\u9075\\u5faaApache2\\u5f00\\u6e90\\u534f\\u8bae\\uff0c\\u514d\\u8d39\\u4f7f\\u7528\\uff0c\\u5bf9\\u5546\\u4e1a\\u7528\\u6237\\u4e5f\\u65e0\\u4efb\\u4f55\\u9650\\u5236\\u3002\"}],\"type\":\"array\",\"item\":{\"title\":{\"title\":\"\\u6807\\u9898\",\"value\":\"\",\"type\":\"text\",\"rule\":{\"require\":true}},\"icon\":{\"title\":\"\\u56fe\\u6807\",\"value\":\"\",\"type\":\"text\"},\"content\":{\"title\":\"\\u63cf\\u8ff0\",\"value\":\"\",\"type\":\"textarea\"}},\"tip\":\"\"}}},\"last_news\":{\"title\":\"\\u6700\\u65b0\\u8d44\\u8baf\",\"display\":\"1\",\"vars\":{\"last_news_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/Category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}}}}', NULL);
INSERT INTO `cmf_theme_file` VALUES (4, 0, 10, 'simpleboot3', '文章列表页', 'portal/List/index', 'portal/list', '文章列表模板文件', '{\"vars\":[],\"widgets\":{\"hottest_articles\":{\"title\":\"\\u70ed\\u95e8\\u6587\\u7ae0\",\"display\":\"1\",\"vars\":{\"hottest_articles_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}},\"last_articles\":{\"title\":\"\\u6700\\u65b0\\u53d1\\u5e03\",\"display\":\"1\",\"vars\":{\"last_articles_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}}}}', '{\"vars\":[],\"widgets\":{\"hottest_articles\":{\"title\":\"\\u70ed\\u95e8\\u6587\\u7ae0\",\"display\":\"1\",\"vars\":{\"hottest_articles_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}},\"last_articles\":{\"title\":\"\\u6700\\u65b0\\u53d1\\u5e03\",\"display\":\"1\",\"vars\":{\"last_articles_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}}}}', NULL);
INSERT INTO `cmf_theme_file` VALUES (5, 0, 10, 'simpleboot3', '单页面', 'portal/Page/index', 'portal/page', '单页面模板文件', '{\"widgets\":{\"hottest_articles\":{\"title\":\"\\u70ed\\u95e8\\u6587\\u7ae0\",\"display\":\"1\",\"vars\":{\"hottest_articles_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}},\"last_articles\":{\"title\":\"\\u6700\\u65b0\\u53d1\\u5e03\",\"display\":\"1\",\"vars\":{\"last_articles_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}}}}', '{\"widgets\":{\"hottest_articles\":{\"title\":\"\\u70ed\\u95e8\\u6587\\u7ae0\",\"display\":\"1\",\"vars\":{\"hottest_articles_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}},\"last_articles\":{\"title\":\"\\u6700\\u65b0\\u53d1\\u5e03\",\"display\":\"1\",\"vars\":{\"last_articles_category_id\":{\"title\":\"\\u6587\\u7ae0\\u5206\\u7c7bID\",\"value\":\"\",\"type\":\"text\",\"dataSource\":{\"api\":\"portal\\/category\\/index\",\"multi\":true},\"placeholder\":\"\\u8bf7\\u9009\\u62e9\\u5206\\u7c7b\",\"tip\":\"\",\"rule\":{\"require\":true}}}}}}', NULL);
INSERT INTO `cmf_theme_file` VALUES (6, 0, 10, 'simpleboot3', '搜索页面', 'portal/search/index', 'portal/search', '搜索模板文件', '{\"vars\":{\"varName1\":{\"title\":\"\\u70ed\\u95e8\\u641c\\u7d22\",\"value\":\"1\",\"type\":\"text\",\"tip\":\"\\u8fd9\\u662f\\u4e00\\u4e2atext\",\"rule\":{\"require\":true}}}}', '{\"vars\":{\"varName1\":{\"title\":\"\\u70ed\\u95e8\\u641c\\u7d22\",\"value\":\"1\",\"type\":\"text\",\"tip\":\"\\u8fd9\\u662f\\u4e00\\u4e2atext\",\"rule\":{\"require\":true}}}}', NULL);
INSERT INTO `cmf_theme_file` VALUES (7, 1, 0, 'simpleboot3', '模板全局配置', 'public/Config', 'public/config', '模板全局配置文件', '{\"vars\":{\"enable_mobile\":{\"title\":\"\\u624b\\u673a\\u6ce8\\u518c\",\"value\":1,\"type\":\"select\",\"options\":{\"1\":\"\\u5f00\\u542f\",\"0\":\"\\u5173\\u95ed\"},\"tip\":\"\"}}}', '{\"vars\":{\"enable_mobile\":{\"title\":\"\\u624b\\u673a\\u6ce8\\u518c\",\"value\":1,\"type\":\"select\",\"options\":{\"1\":\"\\u5f00\\u542f\",\"0\":\"\\u5173\\u95ed\"},\"tip\":\"\"}}}', NULL);
INSERT INTO `cmf_theme_file` VALUES (8, 1, 1, 'simpleboot3', '导航条', 'public/Nav', 'public/nav', '导航条模板文件', '{\"vars\":{\"company_name\":{\"title\":\"\\u516c\\u53f8\\u540d\\u79f0\",\"name\":\"company_name\",\"value\":\"ThinkCMF\",\"type\":\"text\",\"tip\":\"\",\"rule\":[]}}}', '{\"vars\":{\"company_name\":{\"title\":\"\\u516c\\u53f8\\u540d\\u79f0\",\"name\":\"company_name\",\"value\":\"ThinkCMF\",\"type\":\"text\",\"tip\":\"\",\"rule\":[]}}}', NULL);

-- ----------------------------
-- Table structure for cmf_third_party_user
-- ----------------------------
DROP TABLE IF EXISTS `cmf_third_party_user`;
CREATE TABLE `cmf_third_party_user`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '本站用户id',
  `last_login_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '最后登录时间',
  `expire_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'access_token过期时间',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '绑定时间',
  `login_times` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '登录次数',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '状态;1:正常;0:禁用',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户昵称',
  `third_party` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '第三方唯一码',
  `app_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '第三方应用 id',
  `last_login_ip` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '最后登录ip',
  `access_token` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '第三方授权码',
  `openid` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '第三方用户id',
  `union_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '第三方用户多个产品中的惟一 id,(如:微信平台)',
  `more` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '扩展信息',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '第三方用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_third_party_user
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_user
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user`;
CREATE TABLE `cmf_user`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_type` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '用户类型;1:admin;2:会员',
  `sex` tinyint(2) NOT NULL DEFAULT 0 COMMENT '性别;0:保密,1:男,2:女',
  `birthday` int(11) NOT NULL DEFAULT 0 COMMENT '生日',
  `last_login_time` int(11) NOT NULL DEFAULT 0 COMMENT '最后登录时间',
  `score` int(11) NOT NULL DEFAULT 0 COMMENT '用户积分',
  `coin` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '金币',
  `balance` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '余额',
  `create_time` int(11) NOT NULL DEFAULT 0 COMMENT '注册时间',
  `user_status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '用户状态;0:禁用,1:正常,2:未验证',
  `user_login` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户名',
  `user_pass` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '登录密码;cmf_password加密',
  `user_nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '用户昵称',
  `user_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户登录邮箱',
  `user_url` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户个人网址',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户头像',
  `signature` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '个性签名',
  `last_login_ip` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '最后登录ip',
  `user_activation_key` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '激活码',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '中国手机不带国家代码，国际手机号格式为：国家代码-手机号',
  `more` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '扩展属性',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_login`(`user_login`) USING BTREE,
  INDEX `user_nickname`(`user_nickname`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user
-- ----------------------------
INSERT INTO `cmf_user` VALUES (1, 1, 0, 0, 1594026981, 1, 1, 0.00, 1564453366, 1, 'admin', '###0837e13f148e3cf06e3d37e4547e4278', 'admin', '405149071@qq.com', '', '', '', '60.21.127.104', '', '', NULL);

-- ----------------------------
-- Table structure for cmf_user_action
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user_action`;
CREATE TABLE `cmf_user_action`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `score` int(11) NOT NULL DEFAULT 0 COMMENT '更改积分，可以为负',
  `coin` int(11) NOT NULL DEFAULT 0 COMMENT '更改金币，可以为负',
  `reward_number` int(11) NOT NULL DEFAULT 0 COMMENT '奖励次数',
  `cycle_type` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '周期类型;0:不限;1:按天;2:按小时;3:永久',
  `cycle_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '周期时间值',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户操作名称',
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户操作名称',
  `app` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '操作所在应用名或插件名等',
  `url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '执行操作的url',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户操作表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user_action
-- ----------------------------
INSERT INTO `cmf_user_action` VALUES (1, 1, 1, 1, 2, 1, '用户登录', 'login', 'user', '');

-- ----------------------------
-- Table structure for cmf_user_action_log
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user_action_log`;
CREATE TABLE `cmf_user_action_log`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户id',
  `count` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '访问次数',
  `last_visit_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '最后访问时间',
  `object` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '访问对象的id,格式:不带前缀的表名+id;如posts1表示xx_posts表里id为1的记录',
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '操作名称;格式:应用名+控制器+操作名,也可自己定义格式只要不发生冲突且惟一;',
  `ip` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户ip',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_object_action`(`user_id`, `object`, `action`) USING BTREE,
  INDEX `user_object_action_ip`(`user_id`, `object`, `action`, `ip`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '访问记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user_action_log
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_user_balance_log
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user_balance_log`;
CREATE TABLE `cmf_user_balance_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '用户 id',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `change` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '更改余额',
  `balance` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '更改后余额',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '描述',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户余额变更日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user_balance_log
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_user_favorite
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user_favorite`;
CREATE TABLE `cmf_user_favorite`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户 id',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '收藏内容的标题',
  `thumbnail` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '缩略图',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收藏内容的原文地址，JSON格式',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '收藏内容的描述',
  `table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '收藏实体以前所在表,不带前缀',
  `object_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '收藏内容原来的主键id',
  `create_time` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '收藏时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `uid`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户收藏表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user_favorite
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_user_like
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user_like`;
CREATE TABLE `cmf_user_like`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT '用户 id',
  `object_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '内容原来的主键id',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '内容以前所在表,不带前缀',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '内容的原文地址，不带域名',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '内容的标题',
  `thumbnail` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '缩略图',
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容的描述',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `uid`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户点赞表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user_like
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_user_login_attempt
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user_login_attempt`;
CREATE TABLE `cmf_user_login_attempt`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `login_attempts` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '尝试次数',
  `attempt_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '尝试登录时间',
  `locked_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '锁定时间',
  `ip` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户 ip',
  `account` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户账号,手机号,邮箱或用户名',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户登录尝试表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user_login_attempt
-- ----------------------------

-- ----------------------------
-- Table structure for cmf_user_score_log
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user_score_log`;
CREATE TABLE `cmf_user_score_log`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '用户 id',
  `create_time` int(11) NOT NULL DEFAULT 0 COMMENT '创建时间',
  `action` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '用户操作名称',
  `score` int(11) NOT NULL DEFAULT 0 COMMENT '更改积分，可以为负',
  `coin` int(11) NOT NULL DEFAULT 0 COMMENT '更改金币，可以为负',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户操作积分等奖励日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user_score_log
-- ----------------------------
INSERT INTO `cmf_user_score_log` VALUES (1, 1, 1594024668, 'login', 1, 1);

-- ----------------------------
-- Table structure for cmf_user_token
-- ----------------------------
DROP TABLE IF EXISTS `cmf_user_token`;
CREATE TABLE `cmf_user_token`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL DEFAULT 0 COMMENT '用户id',
  `expire_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT ' 过期时间',
  `create_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '创建时间',
  `token` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'token',
  `device_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备类型;mobile,android,iphone,ipad,web,pc,mac,wxapp',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户客户端登录 token 表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_user_token
-- ----------------------------
INSERT INTO `cmf_user_token` VALUES (1, 1, 1609576668, 1594024668, '5d973024696ae5b16d41be13deb895014a08af62ba61c2f46df95c2a8d1e5654', 'web');

-- ----------------------------
-- Table structure for cmf_verification_code
-- ----------------------------
DROP TABLE IF EXISTS `cmf_verification_code`;
CREATE TABLE `cmf_verification_code`  (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '表id',
  `count` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '当天已经发送成功的次数',
  `send_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '最后发送成功时间',
  `expire_time` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '验证码过期时间',
  `code` varchar(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '最后发送成功的验证码',
  `account` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '手机号或者邮箱',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '手机邮箱数字验证码表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cmf_verification_code
-- ----------------------------

-- ----------------------------
-- Table structure for pattern_map
-- ----------------------------
DROP TABLE IF EXISTS `pattern_map`;
CREATE TABLE `pattern_map`  (
  `d` tinyint(1) NOT NULL,
  `i` tinyint(1) NOT NULL,
  `s` tinyint(1) NOT NULL,
  `c` tinyint(1) NOT NULL,
  `pattern` tinyint(1) NOT NULL
) ENGINE = MyISAM CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of pattern_map
-- ----------------------------
INSERT INTO `pattern_map` VALUES (7, 7, 7, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 7, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 7, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 7, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 7, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 7, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 7, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 6, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 6, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 6, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 6, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 6, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 6, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 6, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 5, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 5, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 5, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 5, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 5, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 5, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 5, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 4, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 4, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 4, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 4, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 4, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 4, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 4, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 3, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 3, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 3, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 3, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 3, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 3, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 3, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 2, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 2, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 2, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 2, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 2, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 2, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 2, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 1, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 1, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 1, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 1, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 1, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 1, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 7, 1, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 6, 7, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 7, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 7, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 7, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 7, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 7, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 7, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 6, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 6, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 6, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 6, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 6, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 6, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 6, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 5, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 5, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 5, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 5, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 5, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 5, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 5, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 4, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 4, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 4, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 4, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 4, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 4, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 4, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 3, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 3, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 3, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 3, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 3, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 3, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 3, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 2, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 2, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 2, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 2, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 2, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 2, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 2, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 1, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 1, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 1, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 1, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 1, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 1, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 6, 1, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 5, 7, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 7, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 7, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 7, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 7, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 7, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 7, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 6, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 6, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 6, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 6, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 6, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 6, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 6, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 5, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 5, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 5, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 5, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 5, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 5, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 5, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 4, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 4, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 4, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 4, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 4, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 4, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 4, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 3, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 3, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 3, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 3, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 3, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 3, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 3, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 2, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 2, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 2, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 2, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 2, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 2, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 2, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 1, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 1, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 1, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 1, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 1, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 1, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 5, 1, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 4, 7, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 7, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 7, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 7, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 7, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 7, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 7, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 6, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 6, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 6, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 6, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 6, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 6, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 6, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 5, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 5, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 5, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 5, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 5, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 5, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 5, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 4, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 4, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 4, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 4, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 4, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 4, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 4, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 3, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 3, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 3, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 3, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 3, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 3, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 3, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 2, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 2, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 2, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 2, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 2, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 2, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 2, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 1, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 1, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 1, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 1, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 1, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 1, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 4, 1, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 3, 7, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 7, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 7, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 7, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 7, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 7, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 7, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 6, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 6, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 6, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 6, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 6, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 6, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 6, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 5, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 5, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 5, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 5, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 5, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 5, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 5, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 4, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 4, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 4, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 4, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 4, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 4, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 4, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 3, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 3, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 3, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 3, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 3, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 3, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 3, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 2, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 2, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 2, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 2, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 2, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 2, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 2, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 1, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 1, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 1, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 1, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 1, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 1, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 3, 1, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 2, 7, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 7, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 7, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 7, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 7, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 7, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 7, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 6, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 6, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 6, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 6, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 6, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 6, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 6, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 5, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 5, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 5, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 5, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 5, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 5, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 5, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 4, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 4, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 4, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 4, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 4, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 4, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 4, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 3, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 3, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 3, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 3, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 3, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 3, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 3, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 2, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 2, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 2, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 2, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 2, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 2, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 2, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 1, 7, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 1, 6, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 1, 5, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 1, 4, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 1, 3, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 1, 2, 7);
INSERT INTO `pattern_map` VALUES (7, 2, 1, 1, 7);
INSERT INTO `pattern_map` VALUES (7, 1, 7, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 7, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 7, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 7, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 7, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 7, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 7, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 6, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 6, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 6, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 6, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 6, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 6, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 6, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 5, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 5, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 5, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 5, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 5, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 5, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 5, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 4, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 4, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 4, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 4, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 4, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 4, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 4, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 3, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 3, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 3, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 3, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 3, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 3, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 3, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 2, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 2, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 2, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 2, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 2, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 2, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 2, 1, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 1, 7, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 1, 6, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 1, 5, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 1, 4, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 1, 3, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 1, 2, 14);
INSERT INTO `pattern_map` VALUES (7, 1, 1, 1, 14);
INSERT INTO `pattern_map` VALUES (6, 7, 7, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 7, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 7, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 7, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 7, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 7, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 7, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 6, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 6, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 6, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 6, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 6, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 6, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 6, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 5, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 5, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 5, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 5, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 5, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 5, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 5, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 4, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 4, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 4, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 4, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 4, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 4, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 4, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 3, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 3, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 3, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 3, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 3, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 3, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 3, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 2, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 2, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 2, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 2, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 2, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 2, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 2, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 1, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 1, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 1, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 1, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 1, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 1, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 7, 1, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 6, 7, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 7, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 7, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 7, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 7, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 7, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 7, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 6, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 6, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 6, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 6, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 6, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 6, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 6, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 5, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 5, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 5, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 5, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 5, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 5, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 5, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 4, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 4, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 4, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 4, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 4, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 4, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 4, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 3, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 3, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 3, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 3, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 3, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 3, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 3, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 2, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 2, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 2, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 2, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 2, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 2, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 2, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 1, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 1, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 1, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 1, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 1, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 1, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 6, 1, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 5, 7, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 7, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 7, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 7, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 7, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 7, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 7, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 6, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 6, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 6, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 6, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 6, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 6, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 6, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 5, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 5, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 5, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 5, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 5, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 5, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 5, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 4, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 4, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 4, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 4, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 4, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 4, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 4, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 3, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 3, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 3, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 3, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 3, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 3, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 3, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 2, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 2, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 2, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 2, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 2, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 2, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 2, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 1, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 1, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 1, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 1, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 1, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 1, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 5, 1, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 4, 7, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 7, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 7, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 7, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 7, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 7, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 7, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 6, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 6, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 6, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 6, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 6, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 6, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 6, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 5, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 5, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 5, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 5, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 5, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 5, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 5, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 4, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 4, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 4, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 4, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 4, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 4, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 4, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 3, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 3, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 3, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 3, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 3, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 3, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 3, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 2, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 2, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 2, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 2, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 2, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 2, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 2, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 1, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 1, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 1, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 1, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 1, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 1, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 4, 1, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 3, 7, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 7, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 7, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 7, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 7, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 7, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 7, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 6, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 6, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 6, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 6, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 6, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 6, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 6, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 5, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 5, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 5, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 5, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 5, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 5, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 5, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 4, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 4, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 4, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 4, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 4, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 4, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 4, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 3, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 3, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 3, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 3, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 3, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 3, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 3, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 2, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 2, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 2, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 2, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 2, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 2, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 2, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 1, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 1, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 1, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 1, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 1, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 1, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 3, 1, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 2, 7, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 7, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 7, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 7, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 7, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 7, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 7, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 6, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 6, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 6, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 6, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 6, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 6, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 6, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 5, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 5, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 5, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 5, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 5, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 5, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 5, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 4, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 4, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 4, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 4, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 4, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 4, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 4, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 3, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 3, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 3, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 3, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 3, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 3, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 3, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 2, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 2, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 2, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 2, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 2, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 2, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 2, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 1, 7, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 1, 6, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 1, 5, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 1, 4, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 1, 3, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 1, 2, 6);
INSERT INTO `pattern_map` VALUES (6, 2, 1, 1, 6);
INSERT INTO `pattern_map` VALUES (6, 1, 7, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 7, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 7, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 7, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 7, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 7, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 7, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 6, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 6, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 6, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 6, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 6, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 6, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 6, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 5, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 5, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 5, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 5, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 5, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 5, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 5, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 4, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 4, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 4, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 4, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 4, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 4, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 4, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 3, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 3, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 3, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 3, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 3, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 3, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 3, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 2, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 2, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 2, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 2, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 2, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 2, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 2, 1, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 1, 7, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 1, 6, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 1, 5, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 1, 4, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 1, 3, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 1, 2, 13);
INSERT INTO `pattern_map` VALUES (6, 1, 1, 1, 13);
INSERT INTO `pattern_map` VALUES (5, 7, 7, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 7, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 7, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 7, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 7, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 7, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 7, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 6, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 6, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 6, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 6, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 6, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 6, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 6, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 5, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 5, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 5, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 5, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 5, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 5, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 5, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 4, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 4, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 4, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 4, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 4, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 4, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 4, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 3, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 3, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 3, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 3, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 3, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 3, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 3, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 2, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 2, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 2, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 2, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 2, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 2, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 2, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 1, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 1, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 1, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 1, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 1, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 1, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 7, 1, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 6, 7, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 7, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 7, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 7, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 7, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 7, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 7, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 6, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 6, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 6, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 6, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 6, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 6, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 6, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 5, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 5, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 5, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 5, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 5, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 5, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 5, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 4, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 4, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 4, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 4, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 4, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 4, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 4, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 3, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 3, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 3, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 3, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 3, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 3, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 3, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 2, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 2, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 2, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 2, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 2, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 2, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 2, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 1, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 1, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 1, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 1, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 1, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 1, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 6, 1, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 5, 7, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 7, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 7, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 7, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 7, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 7, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 7, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 6, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 6, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 6, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 6, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 6, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 6, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 6, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 5, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 5, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 5, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 5, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 5, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 5, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 5, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 4, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 4, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 4, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 4, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 4, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 4, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 4, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 3, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 3, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 3, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 3, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 3, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 3, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 3, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 2, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 2, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 2, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 2, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 2, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 2, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 2, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 1, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 1, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 1, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 1, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 1, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 1, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 5, 1, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 4, 7, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 7, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 7, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 7, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 7, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 7, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 7, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 6, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 6, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 6, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 6, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 6, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 6, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 6, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 5, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 5, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 5, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 5, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 5, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 5, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 5, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 4, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 4, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 4, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 4, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 4, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 4, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 4, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 3, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 3, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 3, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 3, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 3, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 3, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 3, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 2, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 2, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 2, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 2, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 2, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 2, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 2, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 1, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 1, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 1, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 1, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 1, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 1, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 4, 1, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 3, 7, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 7, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 7, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 7, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 7, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 7, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 7, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 6, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 6, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 6, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 6, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 6, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 6, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 6, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 5, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 5, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 5, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 5, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 5, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 5, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 5, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 4, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 4, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 4, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 4, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 4, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 4, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 4, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 3, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 3, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 3, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 3, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 3, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 3, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 3, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 2, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 2, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 2, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 2, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 2, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 2, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 2, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 1, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 1, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 1, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 1, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 1, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 1, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 3, 1, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 2, 7, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 7, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 7, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 7, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 7, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 7, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 7, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 6, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 6, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 6, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 6, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 6, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 6, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 6, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 5, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 5, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 5, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 5, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 5, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 5, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 5, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 4, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 4, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 4, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 4, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 4, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 4, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 4, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 3, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 3, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 3, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 3, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 3, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 3, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 3, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 2, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 2, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 2, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 2, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 2, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 2, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 2, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 1, 7, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 1, 6, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 1, 5, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 1, 4, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 1, 3, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 1, 2, 5);
INSERT INTO `pattern_map` VALUES (5, 2, 1, 1, 5);
INSERT INTO `pattern_map` VALUES (5, 1, 7, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 7, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 7, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 7, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 7, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 7, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 7, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 6, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 6, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 6, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 6, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 6, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 6, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 6, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 5, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 5, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 5, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 5, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 5, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 5, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 5, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 4, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 4, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 4, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 4, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 4, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 4, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 4, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 3, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 3, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 3, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 3, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 3, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 3, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 3, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 2, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 2, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 2, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 2, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 2, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 2, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 2, 1, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 1, 7, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 1, 6, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 1, 5, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 1, 4, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 1, 3, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 1, 2, 12);
INSERT INTO `pattern_map` VALUES (5, 1, 1, 1, 12);
INSERT INTO `pattern_map` VALUES (4, 7, 7, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 7, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 7, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 7, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 7, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 7, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 7, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 6, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 6, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 6, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 6, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 6, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 6, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 6, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 5, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 5, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 5, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 5, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 5, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 5, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 5, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 4, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 4, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 4, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 4, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 4, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 4, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 4, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 3, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 3, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 3, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 3, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 3, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 3, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 3, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 2, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 2, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 2, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 2, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 2, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 2, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 2, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 1, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 1, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 1, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 1, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 1, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 1, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 7, 1, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 6, 7, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 7, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 7, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 7, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 7, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 7, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 7, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 6, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 6, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 6, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 6, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 6, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 6, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 6, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 5, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 5, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 5, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 5, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 5, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 5, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 5, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 4, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 4, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 4, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 4, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 4, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 4, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 4, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 3, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 3, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 3, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 3, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 3, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 3, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 3, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 2, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 2, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 2, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 2, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 2, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 2, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 2, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 1, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 1, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 1, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 1, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 1, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 1, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 6, 1, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 5, 7, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 7, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 7, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 7, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 7, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 7, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 7, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 6, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 6, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 6, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 6, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 6, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 6, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 6, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 5, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 5, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 5, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 5, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 5, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 5, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 5, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 4, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 4, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 4, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 4, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 4, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 4, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 4, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 3, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 3, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 3, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 3, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 3, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 3, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 3, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 2, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 2, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 2, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 2, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 2, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 2, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 2, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 1, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 1, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 1, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 1, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 1, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 1, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 5, 1, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 4, 7, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 7, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 7, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 7, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 7, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 7, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 7, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 6, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 6, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 6, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 6, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 6, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 6, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 6, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 5, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 5, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 5, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 5, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 5, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 5, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 5, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 4, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 4, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 4, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 4, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 4, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 4, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 4, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 3, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 3, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 3, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 3, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 3, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 3, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 3, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 2, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 2, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 2, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 2, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 2, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 2, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 2, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 1, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 1, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 1, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 1, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 1, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 1, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 4, 1, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 3, 7, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 7, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 7, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 7, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 7, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 7, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 7, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 6, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 6, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 6, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 6, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 6, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 6, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 6, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 5, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 5, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 5, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 5, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 5, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 5, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 5, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 4, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 4, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 4, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 4, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 4, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 4, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 4, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 3, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 3, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 3, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 3, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 3, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 3, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 3, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 2, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 2, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 2, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 2, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 2, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 2, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 2, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 1, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 1, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 1, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 1, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 1, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 1, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 3, 1, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 2, 7, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 7, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 7, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 7, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 7, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 7, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 7, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 6, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 6, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 6, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 6, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 6, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 6, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 6, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 5, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 5, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 5, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 5, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 5, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 5, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 5, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 4, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 4, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 4, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 4, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 4, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 4, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 4, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 3, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 3, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 3, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 3, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 3, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 3, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 3, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 2, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 2, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 2, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 2, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 2, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 2, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 2, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 1, 7, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 1, 6, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 1, 5, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 1, 4, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 1, 3, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 1, 2, 4);
INSERT INTO `pattern_map` VALUES (4, 2, 1, 1, 4);
INSERT INTO `pattern_map` VALUES (4, 1, 7, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 7, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 7, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 7, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 7, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 7, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 7, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 6, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 6, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 6, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 6, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 6, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 6, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 6, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 5, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 5, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 5, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 5, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 5, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 5, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 5, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 4, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 4, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 4, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 4, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 4, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 4, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 4, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 3, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 3, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 3, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 3, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 3, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 3, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 3, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 2, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 2, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 2, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 2, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 2, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 2, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 2, 1, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 1, 7, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 1, 6, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 1, 5, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 1, 4, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 1, 3, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 1, 2, 11);
INSERT INTO `pattern_map` VALUES (4, 1, 1, 1, 11);
INSERT INTO `pattern_map` VALUES (3, 7, 7, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 7, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 7, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 7, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 7, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 7, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 7, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 6, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 6, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 6, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 6, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 6, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 6, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 6, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 5, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 5, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 5, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 5, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 5, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 5, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 5, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 4, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 4, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 4, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 4, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 4, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 4, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 4, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 3, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 3, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 3, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 3, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 3, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 3, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 3, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 2, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 2, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 2, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 2, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 2, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 2, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 2, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 1, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 1, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 1, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 1, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 1, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 1, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 7, 1, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 6, 7, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 7, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 7, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 7, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 7, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 7, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 7, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 6, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 6, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 6, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 6, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 6, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 6, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 6, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 5, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 5, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 5, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 5, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 5, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 5, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 5, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 4, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 4, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 4, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 4, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 4, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 4, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 4, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 3, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 3, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 3, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 3, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 3, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 3, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 3, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 2, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 2, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 2, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 2, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 2, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 2, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 2, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 1, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 1, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 1, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 1, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 1, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 1, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 6, 1, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 5, 7, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 7, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 7, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 7, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 7, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 7, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 7, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 6, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 6, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 6, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 6, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 6, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 6, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 6, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 5, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 5, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 5, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 5, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 5, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 5, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 5, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 4, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 4, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 4, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 4, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 4, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 4, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 4, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 3, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 3, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 3, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 3, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 3, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 3, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 3, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 2, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 2, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 2, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 2, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 2, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 2, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 2, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 1, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 1, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 1, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 1, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 1, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 1, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 5, 1, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 4, 7, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 7, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 7, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 7, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 7, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 7, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 7, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 6, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 6, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 6, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 6, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 6, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 6, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 6, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 5, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 5, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 5, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 5, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 5, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 5, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 5, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 4, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 4, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 4, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 4, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 4, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 4, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 4, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 3, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 3, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 3, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 3, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 3, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 3, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 3, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 2, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 2, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 2, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 2, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 2, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 2, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 2, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 1, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 1, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 1, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 1, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 1, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 1, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 4, 1, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 3, 7, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 7, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 7, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 7, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 7, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 7, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 7, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 6, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 6, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 6, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 6, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 6, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 6, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 6, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 5, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 5, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 5, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 5, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 5, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 5, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 5, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 4, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 4, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 4, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 4, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 4, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 4, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 4, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 3, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 3, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 3, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 3, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 3, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 3, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 3, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 2, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 2, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 2, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 2, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 2, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 2, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 2, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 1, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 1, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 1, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 1, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 1, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 1, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 3, 1, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 2, 7, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 7, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 7, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 7, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 7, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 7, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 7, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 6, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 6, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 6, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 6, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 6, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 6, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 6, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 5, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 5, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 5, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 5, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 5, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 5, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 5, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 4, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 4, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 4, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 4, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 4, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 4, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 4, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 3, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 3, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 3, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 3, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 3, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 3, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 3, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 2, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 2, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 2, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 2, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 2, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 2, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 2, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 1, 7, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 1, 6, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 1, 5, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 1, 4, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 1, 3, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 1, 2, 3);
INSERT INTO `pattern_map` VALUES (3, 2, 1, 1, 3);
INSERT INTO `pattern_map` VALUES (3, 1, 7, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 7, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 7, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 7, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 7, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 7, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 7, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 6, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 6, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 6, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 6, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 6, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 6, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 6, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 5, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 5, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 5, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 5, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 5, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 5, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 5, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 4, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 4, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 4, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 4, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 4, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 4, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 4, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 3, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 3, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 3, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 3, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 3, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 3, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 3, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 2, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 2, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 2, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 2, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 2, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 2, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 2, 1, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 1, 7, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 1, 6, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 1, 5, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 1, 4, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 1, 3, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 1, 2, 10);
INSERT INTO `pattern_map` VALUES (3, 1, 1, 1, 10);
INSERT INTO `pattern_map` VALUES (2, 7, 7, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 7, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 7, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 7, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 7, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 7, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 7, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 6, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 6, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 6, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 6, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 6, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 6, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 6, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 5, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 5, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 5, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 5, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 5, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 5, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 5, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 4, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 4, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 4, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 4, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 4, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 4, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 4, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 3, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 3, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 3, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 3, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 3, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 3, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 3, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 2, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 2, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 2, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 2, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 2, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 2, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 2, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 1, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 1, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 1, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 1, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 1, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 1, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 7, 1, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 6, 7, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 7, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 7, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 7, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 7, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 7, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 7, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 6, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 6, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 6, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 6, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 6, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 6, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 6, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 5, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 5, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 5, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 5, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 5, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 5, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 5, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 4, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 4, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 4, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 4, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 4, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 4, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 4, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 3, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 3, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 3, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 3, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 3, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 3, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 3, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 2, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 2, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 2, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 2, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 2, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 2, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 2, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 1, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 1, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 1, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 1, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 1, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 1, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 6, 1, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 5, 7, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 7, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 7, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 7, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 7, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 7, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 7, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 6, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 6, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 6, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 6, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 6, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 6, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 6, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 5, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 5, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 5, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 5, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 5, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 5, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 5, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 4, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 4, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 4, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 4, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 4, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 4, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 4, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 3, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 3, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 3, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 3, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 3, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 3, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 3, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 2, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 2, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 2, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 2, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 2, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 2, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 2, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 1, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 1, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 1, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 1, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 1, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 1, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 5, 1, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 4, 7, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 7, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 7, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 7, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 7, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 7, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 7, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 6, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 6, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 6, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 6, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 6, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 6, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 6, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 5, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 5, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 5, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 5, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 5, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 5, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 5, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 4, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 4, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 4, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 4, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 4, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 4, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 4, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 3, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 3, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 3, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 3, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 3, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 3, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 3, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 2, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 2, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 2, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 2, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 2, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 2, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 2, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 1, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 1, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 1, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 1, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 1, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 1, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 4, 1, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 3, 7, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 7, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 7, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 7, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 7, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 7, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 7, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 6, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 6, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 6, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 6, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 6, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 6, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 6, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 5, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 5, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 5, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 5, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 5, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 5, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 5, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 4, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 4, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 4, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 4, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 4, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 4, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 4, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 3, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 3, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 3, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 3, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 3, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 3, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 3, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 2, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 2, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 2, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 2, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 2, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 2, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 2, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 1, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 1, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 1, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 1, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 1, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 1, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 3, 1, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 2, 7, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 7, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 7, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 7, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 7, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 7, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 7, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 6, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 6, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 6, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 6, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 6, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 6, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 6, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 5, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 5, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 5, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 5, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 5, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 5, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 5, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 4, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 4, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 4, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 4, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 4, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 4, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 4, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 3, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 3, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 3, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 3, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 3, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 3, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 3, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 2, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 2, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 2, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 2, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 2, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 2, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 2, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 1, 7, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 1, 6, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 1, 5, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 1, 4, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 1, 3, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 1, 2, 2);
INSERT INTO `pattern_map` VALUES (2, 2, 1, 1, 2);
INSERT INTO `pattern_map` VALUES (2, 1, 7, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 7, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 7, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 7, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 7, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 7, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 7, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 6, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 6, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 6, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 6, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 6, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 6, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 6, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 5, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 5, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 5, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 5, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 5, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 5, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 5, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 4, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 4, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 4, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 4, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 4, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 4, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 4, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 3, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 3, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 3, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 3, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 3, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 3, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 3, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 2, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 2, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 2, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 2, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 2, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 2, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 2, 1, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 1, 7, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 1, 6, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 1, 5, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 1, 4, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 1, 3, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 1, 2, 9);
INSERT INTO `pattern_map` VALUES (2, 1, 1, 1, 9);
INSERT INTO `pattern_map` VALUES (1, 7, 7, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 7, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 7, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 7, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 7, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 7, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 7, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 6, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 6, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 6, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 6, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 6, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 6, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 6, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 5, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 5, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 5, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 5, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 5, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 5, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 5, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 4, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 4, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 4, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 4, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 4, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 4, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 4, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 3, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 3, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 3, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 3, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 3, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 3, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 3, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 2, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 2, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 2, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 2, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 2, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 2, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 2, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 1, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 1, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 1, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 1, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 1, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 1, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 7, 1, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 6, 7, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 7, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 7, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 7, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 7, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 7, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 7, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 6, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 6, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 6, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 6, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 6, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 6, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 6, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 5, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 5, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 5, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 5, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 5, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 5, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 5, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 4, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 4, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 4, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 4, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 4, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 4, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 4, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 3, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 3, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 3, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 3, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 3, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 3, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 3, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 2, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 2, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 2, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 2, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 2, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 2, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 2, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 1, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 1, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 1, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 1, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 1, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 1, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 6, 1, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 5, 7, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 7, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 7, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 7, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 7, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 7, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 7, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 6, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 6, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 6, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 6, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 6, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 6, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 6, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 5, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 5, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 5, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 5, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 5, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 5, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 5, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 4, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 4, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 4, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 4, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 4, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 4, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 4, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 3, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 3, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 3, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 3, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 3, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 3, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 3, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 2, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 2, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 2, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 2, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 2, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 2, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 2, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 1, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 1, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 1, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 1, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 1, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 1, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 5, 1, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 4, 7, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 7, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 7, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 7, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 7, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 7, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 7, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 6, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 6, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 6, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 6, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 6, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 6, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 6, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 5, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 5, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 5, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 5, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 5, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 5, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 5, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 4, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 4, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 4, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 4, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 4, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 4, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 4, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 3, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 3, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 3, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 3, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 3, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 3, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 3, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 2, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 2, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 2, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 2, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 2, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 2, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 2, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 1, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 1, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 1, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 1, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 1, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 1, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 4, 1, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 3, 7, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 7, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 7, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 7, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 7, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 7, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 7, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 6, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 6, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 6, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 6, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 6, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 6, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 6, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 5, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 5, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 5, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 5, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 5, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 5, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 5, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 4, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 4, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 4, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 4, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 4, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 4, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 4, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 3, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 3, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 3, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 3, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 3, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 3, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 3, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 2, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 2, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 2, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 2, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 2, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 2, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 2, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 1, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 1, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 1, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 1, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 1, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 1, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 3, 1, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 2, 7, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 7, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 7, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 7, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 7, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 7, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 7, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 6, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 6, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 6, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 6, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 6, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 6, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 6, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 5, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 5, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 5, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 5, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 5, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 5, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 5, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 4, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 4, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 4, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 4, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 4, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 4, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 4, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 3, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 3, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 3, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 3, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 3, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 3, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 3, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 2, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 2, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 2, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 2, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 2, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 2, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 2, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 1, 7, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 1, 6, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 1, 5, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 1, 4, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 1, 3, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 1, 2, 1);
INSERT INTO `pattern_map` VALUES (1, 2, 1, 1, 1);
INSERT INTO `pattern_map` VALUES (1, 1, 7, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 7, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 7, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 7, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 7, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 7, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 7, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 6, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 6, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 6, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 6, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 6, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 6, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 6, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 5, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 5, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 5, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 5, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 5, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 5, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 5, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 4, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 4, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 4, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 4, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 4, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 4, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 4, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 3, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 3, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 3, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 3, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 3, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 3, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 3, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 2, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 2, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 2, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 2, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 2, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 2, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 2, 1, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 1, 7, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 1, 6, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 1, 5, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 1, 4, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 1, 3, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 1, 2, 8);
INSERT INTO `pattern_map` VALUES (1, 1, 1, 1, 8);

-- ----------------------------
-- Table structure for patterns
-- ----------------------------
DROP TABLE IF EXISTS `patterns`;
CREATE TABLE `patterns`  (
  `id` tinyint(4) NOT NULL,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `emotions` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `goal` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `judges_others` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `influences_others` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `organization_value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `overuses` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `under_pressure` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `fear` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `effectiveness` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of patterns
-- ----------------------------
INSERT INTO `patterns` VALUES (1, 'name1', 'emotions1', 'goal1', 'judges_others1', 'influences_others1', 'organization_value1', 'overuses1', 'under_pressure1', 'fear1', 'effectiveness1', 'description1');
INSERT INTO `patterns` VALUES (2, 'name2', 'emotions2', 'goal2', 'judges_others2', 'influences_others2', 'organization_value2', 'overuses2', 'under_pressure2', 'fear2', 'effectiveness2', 'description2');
INSERT INTO `patterns` VALUES (3, 'name3', 'emotions3', 'goal3', 'judges_others3', 'influences_others3', 'organization_value3', 'overuses3', 'under_pressure3', 'fear3', 'effectiveness3', 'description3');
INSERT INTO `patterns` VALUES (4, 'name4', 'emotions4', 'goal4', 'judges_others4', 'influences_others4', 'organization_value4', 'overuses4', 'under_pressure4', 'fear4', 'effectiveness4', 'description4');
INSERT INTO `patterns` VALUES (5, 'name5', 'emotions5', 'goal5', 'judges_others5', 'influences_others5', 'organization_value5', 'overuses5', 'under_pressure5', 'fear5', 'effectiveness5', 'description5');
INSERT INTO `patterns` VALUES (6, 'name6', 'emotions6', 'goal6', 'judges_others6', 'influences_others6', 'organization_value6', 'overuses6', 'under_pressure6', 'fear6', 'effectiveness6', 'description6');
INSERT INTO `patterns` VALUES (7, 'name7', 'emotions7', 'goal7', 'judges_others7', 'influences_others7', 'organization_value7', 'overuses7', 'under_pressure7', 'fear7', 'effectiveness7', 'description7');
INSERT INTO `patterns` VALUES (8, 'name8', 'emotions8', 'goal8', 'judges_others8', 'influences_others8', 'organization_value8', 'overuses8', 'under_pressure8', 'fear8', 'effectiveness8', 'description8');
INSERT INTO `patterns` VALUES (9, 'name9', 'emotions9', 'goal9', 'judges_others9', 'influences_others9', 'organization_value9', 'overuses9', 'under_pressure9', 'fear9', 'effectiveness9', 'description9');
INSERT INTO `patterns` VALUES (10, 'name10', 'emotions10', 'goal10', 'judges_others10', 'influences_others10', 'organization_value10', 'overuses10', 'under_pressure10', 'fear10', 'effectiveness10', 'description10');
INSERT INTO `patterns` VALUES (11, 'name11', 'emotions11', 'goal11', 'judges_others11', 'influences_others11', 'organization_value11', 'overuses11', 'under_pressure11', 'fear11', 'effectiveness11', 'description11');
INSERT INTO `patterns` VALUES (12, 'name12', 'emotions12', 'goal12', 'judges_others12', 'influences_others12', 'organization_value12', 'overuses12', 'under_pressure12', 'fear12', 'effectiveness12', 'description12');
INSERT INTO `patterns` VALUES (13, 'name13', 'emotions13', 'goal13', 'judges_others13', 'influences_others13', 'organization_value13', 'overuses13', 'under_pressure13', 'fear13', 'effectiveness13', 'description13');
INSERT INTO `patterns` VALUES (14, 'name14', 'emotions14', 'goal14', 'judges_others14', 'influences_others14', 'organization_value14', 'overuses14', 'under_pressure14', 'fear14', 'effectiveness14', 'description14');

-- ----------------------------
-- Table structure for personalities
-- ----------------------------
DROP TABLE IF EXISTS `personalities`;
CREATE TABLE `personalities`  (
  `id` tinyint(2) NOT NULL AUTO_INCREMENT,
  `no` tinyint(2) NOT NULL,
  `term` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `most` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `least` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 113 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of personalities
-- ----------------------------
INSERT INTO `personalities` VALUES (1, 1, 'term1', 'C', 'C');
INSERT INTO `personalities` VALUES (2, 1, 'term2', 'D', 'D');
INSERT INTO `personalities` VALUES (3, 1, 'term3', 'S', 'S');
INSERT INTO `personalities` VALUES (4, 1, 'term4', 'I', 'I');
INSERT INTO `personalities` VALUES (5, 2, 'term5', 'S', 'S');
INSERT INTO `personalities` VALUES (6, 2, 'term6', 'D', 'D');
INSERT INTO `personalities` VALUES (7, 2, 'term7', 'C', 'C');
INSERT INTO `personalities` VALUES (8, 2, 'term8', 'I', '#');
INSERT INTO `personalities` VALUES (9, 3, 'term9', 'C', '#');
INSERT INTO `personalities` VALUES (10, 3, 'term10', 'S', 'S');
INSERT INTO `personalities` VALUES (11, 3, 'term11', 'D', 'D');
INSERT INTO `personalities` VALUES (12, 3, 'term12', '#', 'I');
INSERT INTO `personalities` VALUES (13, 4, 'term13', 'C', 'C');
INSERT INTO `personalities` VALUES (14, 4, 'term14', 'S', 'S');
INSERT INTO `personalities` VALUES (15, 4, 'term15', 'I', 'I');
INSERT INTO `personalities` VALUES (16, 4, 'term16', 'D', 'D');
INSERT INTO `personalities` VALUES (17, 5, 'term17', 'D', 'D');
INSERT INTO `personalities` VALUES (18, 5, 'term18', 'S', 'S');
INSERT INTO `personalities` VALUES (19, 5, 'term19', 'C', 'C');
INSERT INTO `personalities` VALUES (20, 5, 'term20', 'I', 'I');
INSERT INTO `personalities` VALUES (21, 6, 'term21', 'I', 'I');
INSERT INTO `personalities` VALUES (22, 6, 'term22', 'C', '#');
INSERT INTO `personalities` VALUES (23, 6, 'term23', '#', 'S');
INSERT INTO `personalities` VALUES (24, 6, 'term24', '#', 'D');
INSERT INTO `personalities` VALUES (25, 7, 'term25', 'C', 'C');
INSERT INTO `personalities` VALUES (26, 7, 'term26', 'S', 'S');
INSERT INTO `personalities` VALUES (27, 7, 'term27', 'D', 'D');
INSERT INTO `personalities` VALUES (28, 7, 'term28', '#', 'I');
INSERT INTO `personalities` VALUES (29, 8, 'term29', 'C', 'C');
INSERT INTO `personalities` VALUES (30, 8, 'term30', 'S', '#');
INSERT INTO `personalities` VALUES (31, 8, 'term31', 'I', 'I');
INSERT INTO `personalities` VALUES (32, 8, 'term32', 'D', 'D');
INSERT INTO `personalities` VALUES (33, 9, 'term33', 'S', 'S');
INSERT INTO `personalities` VALUES (34, 9, 'term34', 'I', 'I');
INSERT INTO `personalities` VALUES (35, 9, 'term35', 'C', 'C');
INSERT INTO `personalities` VALUES (36, 9, 'term36', 'D', 'D');
INSERT INTO `personalities` VALUES (37, 10, 'term37', 'D', 'D');
INSERT INTO `personalities` VALUES (38, 10, 'term38', 'C', 'C');
INSERT INTO `personalities` VALUES (39, 10, 'term39', 'I', 'I');
INSERT INTO `personalities` VALUES (40, 10, 'term40', '#', 'S');
INSERT INTO `personalities` VALUES (41, 11, 'term41', 'S', 'S');
INSERT INTO `personalities` VALUES (42, 11, 'term42', 'I', 'I');
INSERT INTO `personalities` VALUES (43, 11, 'term43', 'D', 'D');
INSERT INTO `personalities` VALUES (44, 11, 'term44', 'C', 'C');
INSERT INTO `personalities` VALUES (45, 12, 'term45', 'C', 'C');
INSERT INTO `personalities` VALUES (46, 12, 'term46', 'I', 'I');
INSERT INTO `personalities` VALUES (47, 12, 'term47', 'S', 'S');
INSERT INTO `personalities` VALUES (48, 12, 'term48', 'D', 'D');
INSERT INTO `personalities` VALUES (49, 13, 'term49', 'D', 'D');
INSERT INTO `personalities` VALUES (50, 13, 'term50', 'I', 'I');
INSERT INTO `personalities` VALUES (51, 13, 'term51', 'C', 'C');
INSERT INTO `personalities` VALUES (52, 13, 'term52', 'S', 'S');
INSERT INTO `personalities` VALUES (53, 14, 'term53', 'S', 'S');
INSERT INTO `personalities` VALUES (54, 14, 'term54', 'I', 'I');
INSERT INTO `personalities` VALUES (55, 14, 'term55', 'D', 'D');
INSERT INTO `personalities` VALUES (56, 14, 'term56', 'C', 'C');
INSERT INTO `personalities` VALUES (57, 15, 'term57', 'C', 'C');
INSERT INTO `personalities` VALUES (58, 15, 'term58', 'S', '#');
INSERT INTO `personalities` VALUES (59, 15, 'term59', 'D', 'D');
INSERT INTO `personalities` VALUES (60, 15, 'term60', 'I', 'I');
INSERT INTO `personalities` VALUES (61, 16, 'term61', 'S', 'S');
INSERT INTO `personalities` VALUES (62, 16, 'term62', 'D', 'D');
INSERT INTO `personalities` VALUES (63, 16, 'term63', 'I', 'I');
INSERT INTO `personalities` VALUES (64, 16, 'term64', 'C', 'C');
INSERT INTO `personalities` VALUES (65, 17, 'term65', 'C', 'C');
INSERT INTO `personalities` VALUES (66, 17, 'term66', 'I', 'I');
INSERT INTO `personalities` VALUES (67, 17, 'term67', 'D', 'D');
INSERT INTO `personalities` VALUES (68, 17, 'term68', 'S', 'S');
INSERT INTO `personalities` VALUES (69, 18, 'term69', 'I', 'I');
INSERT INTO `personalities` VALUES (70, 18, 'term70', 'D', '#');
INSERT INTO `personalities` VALUES (71, 18, 'term71', 'S', 'S');
INSERT INTO `personalities` VALUES (72, 18, 'term72', 'C', 'C');
INSERT INTO `personalities` VALUES (73, 19, 'term73', 'D', 'D');
INSERT INTO `personalities` VALUES (74, 19, 'term74', 'C', 'C');
INSERT INTO `personalities` VALUES (75, 19, 'term75', 'I', 'I');
INSERT INTO `personalities` VALUES (76, 19, 'term76', '#', 'S');
INSERT INTO `personalities` VALUES (77, 20, 'term77', 'C', 'C');
INSERT INTO `personalities` VALUES (78, 20, 'term78', 'I', 'I');
INSERT INTO `personalities` VALUES (79, 20, 'term79', '#', 'S');
INSERT INTO `personalities` VALUES (80, 20, 'term80', 'D', 'D');
INSERT INTO `personalities` VALUES (81, 21, 'term81', 'S', 'S');
INSERT INTO `personalities` VALUES (82, 21, 'term82', 'I', 'I');
INSERT INTO `personalities` VALUES (83, 21, 'term83', 'C', 'C');
INSERT INTO `personalities` VALUES (84, 21, 'term84', 'D', 'D');
INSERT INTO `personalities` VALUES (85, 22, 'term85', 'C', 'C');
INSERT INTO `personalities` VALUES (86, 22, 'term86', 'S', 'S');
INSERT INTO `personalities` VALUES (87, 22, 'term87', 'D', 'D');
INSERT INTO `personalities` VALUES (88, 22, 'term88', 'I', 'I');
INSERT INTO `personalities` VALUES (89, 23, 'term89', 'C', 'C');
INSERT INTO `personalities` VALUES (90, 23, 'term90', 'S', 'S');
INSERT INTO `personalities` VALUES (91, 23, 'term91', 'D', 'D');
INSERT INTO `personalities` VALUES (92, 23, 'term92', 'I', 'I');
INSERT INTO `personalities` VALUES (93, 24, 'term93', 'C', 'C');
INSERT INTO `personalities` VALUES (94, 24, 'term94', 'I', 'I');
INSERT INTO `personalities` VALUES (95, 24, 'term95', 'D', 'D');
INSERT INTO `personalities` VALUES (96, 24, 'term96', 'S', 'S');
INSERT INTO `personalities` VALUES (97, 25, 'term97', 'D', 'D');
INSERT INTO `personalities` VALUES (98, 25, 'term98', 'S', 'S');
INSERT INTO `personalities` VALUES (99, 25, 'term99', 'I', 'I');
INSERT INTO `personalities` VALUES (100, 25, 'term100', 'C', 'C');
INSERT INTO `personalities` VALUES (101, 26, 'term101', 'C', 'C');
INSERT INTO `personalities` VALUES (102, 26, 'term102', 'S', 'S');
INSERT INTO `personalities` VALUES (103, 26, 'term103', 'D', 'D');
INSERT INTO `personalities` VALUES (104, 26, 'term104', 'I', 'I');
INSERT INTO `personalities` VALUES (105, 27, 'term105', 'D', 'D');
INSERT INTO `personalities` VALUES (106, 27, 'term106', 'I', 'I');
INSERT INTO `personalities` VALUES (107, 27, 'term107', 'C', 'C');
INSERT INTO `personalities` VALUES (108, 27, 'term108', 'S', 'S');
INSERT INTO `personalities` VALUES (109, 28, 'term109', 'S', 'S');
INSERT INTO `personalities` VALUES (110, 28, 'term110', 'D', 'D');
INSERT INTO `personalities` VALUES (111, 28, 'term111', 'C', 'C');
INSERT INTO `personalities` VALUES (112, 28, 'term112', 'I', 'I');

-- ----------------------------
-- Table structure for results
-- ----------------------------
DROP TABLE IF EXISTS `results`;
CREATE TABLE `results`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `dimension` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `intensity` int(11) NOT NULL,
  `value` int(11) NOT NULL,
  `segment` int(11) NOT NULL,
  `graph` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 203 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of results
-- ----------------------------
INSERT INTO `results` VALUES (1, 'D', 28, 27, 7, 1);
INSERT INTO `results` VALUES (2, 'D', 26, 12, 7, 1);
INSERT INTO `results` VALUES (3, 'D', 25, 11, 7, 1);
INSERT INTO `results` VALUES (4, 'D', 24, 10, 6, 1);
INSERT INTO `results` VALUES (5, 'D', 23, 9, 6, 1);
INSERT INTO `results` VALUES (6, 'D', 22, 8, 6, 1);
INSERT INTO `results` VALUES (7, 'D', 20, 7, 5, 1);
INSERT INTO `results` VALUES (8, 'D', 19, 6, 5, 1);
INSERT INTO `results` VALUES (9, 'D', 16, 5, 4, 1);
INSERT INTO `results` VALUES (10, 'D', 14, 4, 4, 1);
INSERT INTO `results` VALUES (11, 'D', 12, 3, 3, 1);
INSERT INTO `results` VALUES (12, 'D', 9, 2, 3, 1);
INSERT INTO `results` VALUES (13, 'D', 6, 1, 2, 1);
INSERT INTO `results` VALUES (14, 'D', 3, 0, 1, 1);
INSERT INTO `results` VALUES (15, 'C', 28, 28, 7, 1);
INSERT INTO `results` VALUES (16, 'C', 26, 12, 7, 1);
INSERT INTO `results` VALUES (17, 'C', 25, 11, 7, 1);
INSERT INTO `results` VALUES (18, 'C', 23, 10, 6, 1);
INSERT INTO `results` VALUES (19, 'C', 22, 9, 6, 1);
INSERT INTO `results` VALUES (20, 'C', 20, 8, 5, 1);
INSERT INTO `results` VALUES (21, 'C', 16, 7, 4, 1);
INSERT INTO `results` VALUES (22, 'C', 14, 6, 4, 1);
INSERT INTO `results` VALUES (23, 'C', 12, 5, 3, 1);
INSERT INTO `results` VALUES (24, 'C', 9, 4, 3, 1);
INSERT INTO `results` VALUES (25, 'C', 6, 3, 2, 1);
INSERT INTO `results` VALUES (26, 'C', 4, 2, 1, 1);
INSERT INTO `results` VALUES (27, 'C', 2, 1, 1, 1);
INSERT INTO `results` VALUES (28, 'C', 1, 0, 1, 1);
INSERT INTO `results` VALUES (29, 'I', 28, 26, 7, 1);
INSERT INTO `results` VALUES (30, 'I', 26, 14, 7, 1);
INSERT INTO `results` VALUES (31, 'I', 25, 13, 7, 1);
INSERT INTO `results` VALUES (32, 'I', 23, 12, 6, 1);
INSERT INTO `results` VALUES (33, 'I', 21, 11, 6, 1);
INSERT INTO `results` VALUES (34, 'I', 19, 10, 5, 1);
INSERT INTO `results` VALUES (35, 'I', 17, 9, 5, 1);
INSERT INTO `results` VALUES (36, 'I', 15, 8, 4, 1);
INSERT INTO `results` VALUES (37, 'I', 13, 7, 4, 1);
INSERT INTO `results` VALUES (38, 'I', 11, 6, 3, 1);
INSERT INTO `results` VALUES (39, 'I', 10, 5, 3, 1);
INSERT INTO `results` VALUES (40, 'I', 7, 4, 2, 1);
INSERT INTO `results` VALUES (41, 'I', 4, 3, 1, 1);
INSERT INTO `results` VALUES (42, 'I', 3, 2, 1, 1);
INSERT INTO `results` VALUES (43, 'I', 2, 1, 1, 1);
INSERT INTO `results` VALUES (44, 'I', 1, 0, 1, 1);
INSERT INTO `results` VALUES (45, 'S', 28, 24, 7, 1);
INSERT INTO `results` VALUES (46, 'S', 27, 12, 7, 1);
INSERT INTO `results` VALUES (47, 'S', 26, 11, 7, 1);
INSERT INTO `results` VALUES (48, 'S', 24, 10, 6, 1);
INSERT INTO `results` VALUES (49, 'S', 23, 9, 6, 1);
INSERT INTO `results` VALUES (50, 'S', 21, 8, 6, 1);
INSERT INTO `results` VALUES (51, 'S', 19, 7, 5, 1);
INSERT INTO `results` VALUES (52, 'S', 16, 6, 4, 1);
INSERT INTO `results` VALUES (53, 'S', 13, 5, 4, 1);
INSERT INTO `results` VALUES (54, 'S', 10, 4, 3, 1);
INSERT INTO `results` VALUES (55, 'S', 7, 3, 2, 1);
INSERT INTO `results` VALUES (56, 'S', 4, 2, 1, 1);
INSERT INTO `results` VALUES (57, 'S', 2, 1, 1, 1);
INSERT INTO `results` VALUES (58, 'S', 1, 0, 1, 1);
INSERT INTO `results` VALUES (59, 'D', 28, 0, 7, 2);
INSERT INTO `results` VALUES (60, 'D', 27, 1, 7, 2);
INSERT INTO `results` VALUES (61, 'D', 27, 2, 7, 2);
INSERT INTO `results` VALUES (62, 'D', 26, 3, 7, 2);
INSERT INTO `results` VALUES (63, 'D', 25, 4, 7, 2);
INSERT INTO `results` VALUES (64, 'D', 24, 5, 6, 2);
INSERT INTO `results` VALUES (65, 'D', 22, 6, 6, 2);
INSERT INTO `results` VALUES (66, 'D', 21, 7, 6, 2);
INSERT INTO `results` VALUES (67, 'D', 19, 8, 5, 2);
INSERT INTO `results` VALUES (68, 'D', 18, 9, 5, 2);
INSERT INTO `results` VALUES (69, 'D', 14, 10, 4, 2);
INSERT INTO `results` VALUES (70, 'D', 12, 11, 3, 2);
INSERT INTO `results` VALUES (71, 'D', 11, 12, 3, 2);
INSERT INTO `results` VALUES (72, 'D', 9, 13, 3, 2);
INSERT INTO `results` VALUES (73, 'D', 7, 14, 2, 2);
INSERT INTO `results` VALUES (74, 'D', 5, 15, 2, 2);
INSERT INTO `results` VALUES (75, 'D', 4, 16, 1, 2);
INSERT INTO `results` VALUES (76, 'D', 3, 17, 1, 2);
INSERT INTO `results` VALUES (77, 'D', 1, 27, 1, 2);
INSERT INTO `results` VALUES (78, 'C', 28, 0, 7, 2);
INSERT INTO `results` VALUES (79, 'C', 26, 1, 7, 2);
INSERT INTO `results` VALUES (80, 'C', 25, 2, 7, 2);
INSERT INTO `results` VALUES (81, 'C', 23, 3, 6, 2);
INSERT INTO `results` VALUES (82, 'C', 20, 4, 5, 2);
INSERT INTO `results` VALUES (83, 'C', 16, 5, 4, 2);
INSERT INTO `results` VALUES (84, 'C', 12, 6, 3, 2);
INSERT INTO `results` VALUES (85, 'C', 10, 7, 3, 2);
INSERT INTO `results` VALUES (86, 'C', 7, 8, 2, 2);
INSERT INTO `results` VALUES (87, 'C', 4, 9, 1, 2);
INSERT INTO `results` VALUES (88, 'C', 3, 10, 1, 2);
INSERT INTO `results` VALUES (89, 'C', 1, 26, 1, 2);
INSERT INTO `results` VALUES (90, 'I', 28, 0, 7, 2);
INSERT INTO `results` VALUES (91, 'I', 26, 1, 7, 2);
INSERT INTO `results` VALUES (92, 'I', 22, 2, 6, 2);
INSERT INTO `results` VALUES (93, 'I', 19, 3, 5, 2);
INSERT INTO `results` VALUES (94, 'I', 15, 4, 4, 2);
INSERT INTO `results` VALUES (95, 'I', 12, 5, 3, 2);
INSERT INTO `results` VALUES (96, 'I', 9, 6, 3, 2);
INSERT INTO `results` VALUES (97, 'I', 7, 7, 2, 2);
INSERT INTO `results` VALUES (98, 'I', 5, 8, 2, 2);
INSERT INTO `results` VALUES (99, 'I', 4, 9, 1, 2);
INSERT INTO `results` VALUES (100, 'I', 3, 10, 1, 2);
INSERT INTO `results` VALUES (101, 'I', 1, 27, 1, 2);
INSERT INTO `results` VALUES (102, 'S', 28, 0, 7, 2);
INSERT INTO `results` VALUES (103, 'S', 27, 1, 7, 2);
INSERT INTO `results` VALUES (104, 'S', 26, 2, 7, 2);
INSERT INTO `results` VALUES (105, 'S', 25, 3, 7, 2);
INSERT INTO `results` VALUES (106, 'S', 24, 4, 6, 2);
INSERT INTO `results` VALUES (107, 'S', 22, 5, 6, 2);
INSERT INTO `results` VALUES (108, 'S', 20, 6, 5, 2);
INSERT INTO `results` VALUES (109, 'S', 16, 7, 4, 2);
INSERT INTO `results` VALUES (110, 'S', 14, 8, 4, 2);
INSERT INTO `results` VALUES (111, 'S', 11, 9, 3, 2);
INSERT INTO `results` VALUES (112, 'S', 8, 10, 2, 2);
INSERT INTO `results` VALUES (113, 'S', 6, 11, 2, 2);
INSERT INTO `results` VALUES (114, 'S', 4, 12, 1, 2);
INSERT INTO `results` VALUES (115, 'S', 3, 13, 1, 2);
INSERT INTO `results` VALUES (116, 'S', 1, 26, 1, 2);
INSERT INTO `results` VALUES (117, 'D', 28, 27, 7, 3);
INSERT INTO `results` VALUES (118, 'D', 26, 9, 7, 3);
INSERT INTO `results` VALUES (119, 'D', 25, 6, 7, 3);
INSERT INTO `results` VALUES (120, 'D', 24, 5, 6, 3);
INSERT INTO `results` VALUES (121, 'D', 23, 3, 6, 3);
INSERT INTO `results` VALUES (122, 'D', 23, 2, 6, 3);
INSERT INTO `results` VALUES (123, 'D', 22, 1, 6, 3);
INSERT INTO `results` VALUES (124, 'D', 21, 0, 6, 3);
INSERT INTO `results` VALUES (125, 'D', 20, -1, 5, 3);
INSERT INTO `results` VALUES (126, 'D', 19, -2, 5, 3);
INSERT INTO `results` VALUES (127, 'D', 18, -3, 5, 3);
INSERT INTO `results` VALUES (128, 'D', 17, -4, 5, 3);
INSERT INTO `results` VALUES (129, 'D', 16, -5, 4, 3);
INSERT INTO `results` VALUES (130, 'D', 15, -6, 4, 3);
INSERT INTO `results` VALUES (131, 'D', 14, -7, 4, 3);
INSERT INTO `results` VALUES (132, 'D', 12, -8, 3, 3);
INSERT INTO `results` VALUES (133, 'D', 11, -9, 3, 3);
INSERT INTO `results` VALUES (134, 'D', 10, -10, 3, 3);
INSERT INTO `results` VALUES (135, 'D', 9, -11, 3, 3);
INSERT INTO `results` VALUES (136, 'D', 8, -12, 2, 3);
INSERT INTO `results` VALUES (137, 'D', 7, -13, 2, 3);
INSERT INTO `results` VALUES (138, 'D', 6, -14, 2, 3);
INSERT INTO `results` VALUES (139, 'D', 4, -15, 1, 3);
INSERT INTO `results` VALUES (140, 'D', 3, -16, 1, 3);
INSERT INTO `results` VALUES (141, 'D', 1, -27, 1, 3);
INSERT INTO `results` VALUES (142, 'C', 28, 28, 7, 3);
INSERT INTO `results` VALUES (143, 'C', 26, 9, 7, 3);
INSERT INTO `results` VALUES (144, 'C', 25, 8, 7, 3);
INSERT INTO `results` VALUES (145, 'C', 24, 7, 6, 3);
INSERT INTO `results` VALUES (146, 'C', 22, 6, 6, 3);
INSERT INTO `results` VALUES (147, 'C', 20, 5, 5, 3);
INSERT INTO `results` VALUES (148, 'C', 19, 4, 5, 3);
INSERT INTO `results` VALUES (149, 'C', 17, 3, 5, 3);
INSERT INTO `results` VALUES (150, 'C', 16, 2, 4, 3);
INSERT INTO `results` VALUES (151, 'C', 14, 1, 4, 3);
INSERT INTO `results` VALUES (152, 'C', 12, 0, 3, 3);
INSERT INTO `results` VALUES (153, 'C', 11, -1, 3, 3);
INSERT INTO `results` VALUES (154, 'C', 9, -2, 3, 3);
INSERT INTO `results` VALUES (155, 'C', 8, -3, 2, 3);
INSERT INTO `results` VALUES (156, 'C', 7, -4, 2, 3);
INSERT INTO `results` VALUES (157, 'C', 6, -5, 2, 3);
INSERT INTO `results` VALUES (158, 'C', 4, -6, 1, 3);
INSERT INTO `results` VALUES (159, 'C', 3, -8, 1, 3);
INSERT INTO `results` VALUES (160, 'C', 1, -26, 1, 3);
INSERT INTO `results` VALUES (161, 'I', 28, 26, 7, 3);
INSERT INTO `results` VALUES (162, 'I', 27, 14, 7, 3);
INSERT INTO `results` VALUES (163, 'I', 25, 12, 7, 3);
INSERT INTO `results` VALUES (164, 'I', 24, 11, 6, 3);
INSERT INTO `results` VALUES (165, 'I', 23, 10, 6, 3);
INSERT INTO `results` VALUES (166, 'I', 21, 9, 6, 3);
INSERT INTO `results` VALUES (167, 'I', 20, 8, 5, 3);
INSERT INTO `results` VALUES (168, 'I', 19, 7, 5, 3);
INSERT INTO `results` VALUES (169, 'I', 17, 6, 5, 3);
INSERT INTO `results` VALUES (170, 'I', 15, 5, 4, 3);
INSERT INTO `results` VALUES (171, 'I', 14, 4, 4, 3);
INSERT INTO `results` VALUES (172, 'I', 13, 3, 4, 3);
INSERT INTO `results` VALUES (173, 'I', 12, 2, 3, 3);
INSERT INTO `results` VALUES (174, 'I', 11, 1, 3, 3);
INSERT INTO `results` VALUES (175, 'I', 9, 0, 3, 3);
INSERT INTO `results` VALUES (176, 'I', 8, -1, 2, 3);
INSERT INTO `results` VALUES (177, 'I', 7, -2, 2, 3);
INSERT INTO `results` VALUES (178, 'I', 6, -3, 2, 3);
INSERT INTO `results` VALUES (179, 'I', 5, -4, 2, 3);
INSERT INTO `results` VALUES (180, 'I', 4, -5, 1, 3);
INSERT INTO `results` VALUES (181, 'I', 3, -7, 1, 3);
INSERT INTO `results` VALUES (182, 'I', 1, -27, 1, 3);
INSERT INTO `results` VALUES (183, 'S', 28, 24, 7, 3);
INSERT INTO `results` VALUES (184, 'S', 27, 18, 7, 3);
INSERT INTO `results` VALUES (185, 'S', 25, 6, 7, 3);
INSERT INTO `results` VALUES (186, 'S', 24, 5, 6, 3);
INSERT INTO `results` VALUES (187, 'S', 23, 4, 6, 3);
INSERT INTO `results` VALUES (188, 'S', 21, 3, 6, 3);
INSERT INTO `results` VALUES (189, 'S', 20, 2, 5, 3);
INSERT INTO `results` VALUES (190, 'S', 19, 1, 5, 3);
INSERT INTO `results` VALUES (191, 'S', 18, 0, 5, 3);
INSERT INTO `results` VALUES (192, 'S', 16, -1, 4, 3);
INSERT INTO `results` VALUES (193, 'S', 15, -2, 4, 3);
INSERT INTO `results` VALUES (194, 'S', 12, -3, 3, 3);
INSERT INTO `results` VALUES (195, 'S', 11, -4, 3, 3);
INSERT INTO `results` VALUES (196, 'S', 9, -5, 3, 3);
INSERT INTO `results` VALUES (197, 'S', 8, -6, 2, 3);
INSERT INTO `results` VALUES (198, 'S', 7, -7, 2, 3);
INSERT INTO `results` VALUES (199, 'S', 5, -8, 2, 3);
INSERT INTO `results` VALUES (200, 'S', 4, -9, 1, 3);
INSERT INTO `results` VALUES (201, 'S', 2, -11, 1, 3);
INSERT INTO `results` VALUES (202, 'S', 1, -26, 1, 3);

SET FOREIGN_KEY_CHECKS = 1;
