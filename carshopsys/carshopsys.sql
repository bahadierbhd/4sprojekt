/*
 Navicat MySQL Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 50562
 Source Host           : localhost:3306
 Source Schema         : carshopsys

 Target Server Type    : MySQL
 Target Server Version : 50562
 File Encoding         : 65001

 Date: 21/02/2025 19:47:11
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
                          `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '自增id',
                          `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '管理员账号',
                          `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '管理员密码',
                          `create_time` datetime NOT NULL COMMENT '创建时间',
                          PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of admin
-- ----------------------------
INSERT INTO `admin` VALUES (1, 'zou', '123456', '2025-01-15 00:00:00');
INSERT INTO `admin` VALUES (2, 'huang', '123456', '2025-02-18 19:41:14');
INSERT INTO `admin` VALUES (3, 'wang', '123456', '2025-03-14 20:06:29');
INSERT INTO `admin` VALUES (4, 'director', 'manager123', '2025-04-22 20:08:46');
INSERT INTO `admin` VALUES (5, 'dba', 'dbpassword', '2025-05-29 20:10:10');
INSERT INTO `admin` VALUES (6, 'salesadmin', 'sales1234', '2025-06-01 20:11:03');

-- ----------------------------
-- Table structure for afterorder
-- ----------------------------
DROP TABLE IF EXISTS `afterorder`;
CREATE TABLE `afterorder`  (
                               `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '自增id',
                               `afterordernum` bigint(255) NOT NULL COMMENT '订单号',
                               `carno` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车牌号',
                               `carid` bigint(255) NOT NULL COMMENT '汽车id',
                               `service` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '服务',
                               `price` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '价钱',
                               `empid` bigint(20) NOT NULL COMMENT '负责员工',
                               `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
                               `create_time` date NOT NULL COMMENT '创建时间',
                               `update_time` date NOT NULL COMMENT '更新时间',
                               `afterremarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                               PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of afterorder
-- ----------------------------
INSERT INTO `afterorder` VALUES (1, 2025120916126, '京A367520', 1, '车身清洁', '80', 6, '已完成', '2025-05-24', '2025-05-26', '清洁外部即可');
INSERT INTO `afterorder` VALUES (3, 20251210410123, '沪B22Q15', 4, '漆面修复', '799', 10, '已完成', '2025-04-10', '2025-04-10', '左前门修复');
INSERT INTO `afterorder` VALUES (5, 202512101810123, '粤C12R56', 18, '玻璃更换', '899', 10, '已完成', '2025-03-10', '2025-03-10', '前挡风玻璃');
INSERT INTO `afterorder` VALUES (6, 20251226264114, '浙B2T20Y', 26, '玻璃更换', '18000', 4, '已完成', '2025-06-26', '2025-06-26', '防爆玻璃');
INSERT INTO `afterorder` VALUES (7, 20251226334147, '苏A25V1E', 33, '轮胎更换', '14500', 4, '已完成', '2025-07-05', '2025-07-05', '四季胎');

-- ----------------------------
-- Table structure for carorder
-- ----------------------------
DROP TABLE IF EXISTS `carorder`;
CREATE TABLE `carorder`  (
                             `id` bigint(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
                             `ordernum` bigint(11) NOT NULL COMMENT '订单编号',
                             `carid` bigint(11) NOT NULL COMMENT '汽车编号',
                             `empid` bigint(11) NOT NULL COMMENT '员工编号',
                             `custid` bigint(255) NOT NULL COMMENT '客户编号',
                             `quantity` bigint(11) NOT NULL COMMENT '数量',
                             `create_time` date NOT NULL COMMENT '创建时间',
                             `update_time` date NOT NULL COMMENT '更新时间',
                             `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '支付情况',
                             `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 34 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of carorder
-- ----------------------------
INSERT INTO `carorder` VALUES (1, 20251121311125, 3, 1, 1, 1, '2025-02-21', '2025-02-21', '已支付', '全款购买');
INSERT INTO `carorder` VALUES (2, 20251125533125, 5, 3, 3, 1, '2025-03-25', '2025-03-25', '待支付', '已付定金');
INSERT INTO `carorder` VALUES (3, 20251124716136, 7, 1, 6, 2, '2025-01-24', '2025-01-24', '已取消', '客户取消');
INSERT INTO `carorder` VALUES (4, 20250806433158, 4, 3, 3, 1, '2025-01-06', '2025-03-25', '待支付', '贷款购车');
INSERT INTO `carorder` VALUES (5, 20251125612815, 6, 1, 2, 1, '2025-04-25', '2025-04-25', '已支付', '公司采购');
INSERT INTO `carorder` VALUES (6, 20251112115236, 1, 1, 5, 1, '2025-02-12', '2025-02-17', '已取消', '无');
INSERT INTO `carorder` VALUES (18, 20251201636200, 6, 3, 6, 1, '2025-05-01', '2025-05-01', '已取消', '型号不符');
INSERT INTO `carorder` VALUES (19, 202512011232437, 12, 3, 2, 2, '2025-06-01', '2025-06-01', '待支付', '已付30%定金');
INSERT INTO `carorder` VALUES (22, 2025120291183, 9, 1, 1, 2, '2025-07-02', '2025-07-02', '已支付', '企业采购');
INSERT INTO `carorder` VALUES (23, 202512051106302, 1, 10, 6, 1, '2025-03-05', '2025-03-05', '已支付', '无');
INSERT INTO `carorder` VALUES (24, 2025120521010552, 2, 10, 10, 2, '2025-04-05', '2025-04-05', '已支付', '无');
INSERT INTO `carorder` VALUES (25, 20251214101215661, 10, 12, 15, 2, '2025-05-14', '2025-05-14', '已支付', '无');
INSERT INTO `carorder` VALUES (26, 202512161103315, 1, 10, 3, 2, '2025-06-16', '2025-06-26', '已支付', '无');
INSERT INTO `carorder` VALUES (27, 20251216144536, 1, 4, 4, 1, '2025-07-16', '2025-07-27', '待支付', '无');
INSERT INTO `carorder` VALUES (28, 20251216345507, 3, 4, 5, 1, '2025-05-16', '2025-05-16', '已支付', '无');
INSERT INTO `carorder` VALUES (29, 20251216141121966, 14, 11, 21, 2, '2025-04-16', '2025-04-16', '已支付', '无');
INSERT INTO `carorder` VALUES (30, 2025121681216815, 8, 12, 16, 1, '2025-03-16', '2025-03-16', '已支付', '无');
INSERT INTO `carorder` VALUES (31, 202512165414336, 5, 4, 14, 1, '2025-02-16', '2025-02-16', '已支付', '无');
INSERT INTO `carorder` VALUES (32, 20251216121210636, 12, 12, 10, 3, '2025-01-16', '2025-01-16', '已支付', '无');
INSERT INTO `carorder` VALUES (33, 2025122621114140, 2, 11, 14, 1, '2025-07-26', '2025-07-26', '待支付', '无');

-- ----------------------------
-- Table structure for carstock
-- ----------------------------
DROP TABLE IF EXISTS `carstock`;
CREATE TABLE `carstock`  (
                             `id` bigint(11) NOT NULL AUTO_INCREMENT COMMENT '唯一id',
                             `brand` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '汽车品牌',
                             `carname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '汽车型号',
                             `price` bigint(20) NOT NULL COMMENT '价格',
                             `color` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '颜色',
                             `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '挡位类型',
                             `quantity` bigint(255) NOT NULL COMMENT '数量',
                             `configuration` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配置',
                             PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of carstock
-- ----------------------------
INSERT INTO `carstock` VALUES (1, '北京现代', '索纳塔', 210000, '银色', '自动挡', 47, '2025款 2.0T 豪华版');
INSERT INTO `carstock` VALUES (2, '一汽大众', '速腾', 165500, '白色', '手动挡', 15, '2025款 1.4T 舒适版');
INSERT INTO `carstock` VALUES (3, '吉利汽车', '帝豪', 95000, '白色', '自动挡', 32, '2025款 1.5L 尊贵版');
INSERT INTO `carstock` VALUES (4, '广汽丰田', '汉兰达', 225000, '黑色', '自动挡', 22, '2025款 2.0T 四驱尊贵版');
INSERT INTO `carstock` VALUES (5, '长安汽车', 'UNI-T', 135000, '灰色', '自动挡', 49, '2025款 1.5T 尊贵型');
INSERT INTO `carstock` VALUES (6, '长城汽车', 'H9', 108000, '白色', '自动挡', 25, '2025款 2.0T 四驱豪华型');
INSERT INTO `carstock` VALUES (7, '东风日产', '天籁', 125000, '蓝色', '自动挡', 122, '2025款 2.0L XL舒适版');
INSERT INTO `carstock` VALUES (8, '上汽通用', '五菱宏光', 35000, '红色', '手动挡', 151, '2025款 1.5L 标准型');
INSERT INTO `carstock` VALUES (9, '特斯拉', 'Model Y', 310000, '黑色', '自动挡', 1, '2025款 长续航全轮驱动版');
INSERT INTO `carstock` VALUES (10, '华晨宝马', '宝马5系', 450000, '白色', '自动挡', 60, '2025款 530Li 领先型');
INSERT INTO `carstock` VALUES (11, '广汽本田', '缤智', 95300, '橙色', '手动挡', 16, '2025款 1.5L CVT先锋版');
INSERT INTO `carstock` VALUES (12, '上汽大众', '帕萨特', 15500, '黑色', '自动挡', 23, '2025款 330TSI 精英版');
INSERT INTO `carstock` VALUES (14, '一汽奥迪', 'A4L', 250000, '灰色', '自动挡', 24, '2025款 40 TFSI 豪华动感型');

-- ----------------------------
-- Table structure for custmer
-- ----------------------------
DROP TABLE IF EXISTS `custmer`;
CREATE TABLE `custmer`  (
                            `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '客户唯一id',
                            `cust_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '客户名字',
                            `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '客户性别',
                            `job` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工作',
                            `telphone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '电话',
                            `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '地址',
                            PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of custmer
-- ----------------------------
INSERT INTO `custmer` VALUES (1, '张伟', '男', '建筑设计师', '13812345678', '北京朝阳');
INSERT INTO `custmer` VALUES (2, '李娜', '女', '软件工程师', '13987654321', '上海浦东');
INSERT INTO `custmer` VALUES (3, '王芳', '女', '教师', '13678901234', '广州天河');
INSERT INTO `custmer` VALUES (4, '赵强', '男', '医生', '13567890123', '深圳南山');
INSERT INTO `custmer` VALUES (5, '刘洋', '男', '销售经理', '13456789012', '杭州西湖');
INSERT INTO `custmer` VALUES (6, '陈晨', '男', '自由职业', '13345678901', '成都武侯');
INSERT INTO `custmer` VALUES (10, '杨雪', '女', '项目经理', '13234567890', '武汉光谷');
INSERT INTO `custmer` VALUES (14, '周杰', '男', '会计师', '13123456789', '南京鼓楼');
INSERT INTO `custmer` VALUES (15, '吴倩', '女', '学生', '13012345678', '西安雁塔');
INSERT INTO `custmer` VALUES (16, '郑凯', '男', '警察', '12901234567', '重庆渝中');
INSERT INTO `custmer` VALUES (17, '孙丽', '女', '设计师', '12890123456', '苏州园区');
INSERT INTO `custmer` VALUES (18, '朱军', '男', '司机', '12789012345', '天津和平');
INSERT INTO `custmer` VALUES (19, '胡歌', '男', '演员', '12678901234', '长沙芙蓉');
INSERT INTO `custmer` VALUES (20, '林心如', '女', '制片人', '12567890123', '厦门思明');
INSERT INTO `custmer` VALUES (21, '郭德纲', '男', '相声演员', '12456789012', '沈阳沈河');
INSERT INTO `custmer` VALUES (22, '谢娜', '女', '主持人', '12345678901', '青岛市南');
INSERT INTO `custmer` VALUES (23, '邓超', '男', '导演', '12234567890', '大连中山');
INSERT INTO `custmer` VALUES (24, '杨幂', '女', '影视明星', '12123456789', '宁波鄞州');

-- ----------------------------
-- Table structure for emp
-- ----------------------------
DROP TABLE IF EXISTS `emp`;
CREATE TABLE `emp`  (
                        `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '员工id',
                        `empno` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '员工编号',
                        `ename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '员工姓名',
                        `sex` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '员工性别',
                        `job` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '工作',
                        `dname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '部门名称',
                        `hiredate` date NOT NULL COMMENT '入职时间',
                        `telphone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '手机号',
                        `sal` int(255) NOT NULL COMMENT '工资',
                        `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
                        `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '888888' COMMENT '密码',
                        PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 17 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of emp
-- ----------------------------
INSERT INTO `emp` VALUES (1, 'XS2025123', '张明', '男', '销售主管', '销售部', '2025-01-15', '13800138001', 8500, '在职', '888888');
INSERT INTO `emp` VALUES (3, 'XS2025412', '李强', '男', '销售顾问', '销售部', '2025-02-03', '13800138002', 3500, '在职', '888888');
INSERT INTO `emp` VALUES (4, 'WX2025832', '王刚', '男', '维修主管', '维修部', '2025-03-03', '13800138003', 8000, '在职', '888888');
INSERT INTO `emp` VALUES (5, 'CW2025745', '刘芳', '女', '会计', '财务部', '2025-01-05', '13800138004', 5000, '请假', '888888');
INSERT INTO `emp` VALUES (6, 'WX2025254', '肖军', '男', '技师', '维修部', '2025-04-05', '13800138005', 3000, '在职', '888888');
INSERT INTO `emp` VALUES (7, 'RS2025321', '黄伟', '男', '人事主管', '人事部', '2025-05-01', '13800138006', 9000, '在职', '888888');
INSERT INTO `emp` VALUES (8, 'RS2025321', '陈浩', '男', '招聘专员', '人事部', '2025-06-20', '13800138007', 4000, '离职', '888888');
INSERT INTO `emp` VALUES (9, 'CW2025132', '王军', '男', '财务经理', '财务部', '2025-07-01', '13800138008', 8500, '在职', '888888');
INSERT INTO `emp` VALUES (10, 'XS2025515', '吴峰', '男', '销售顾问', '销售部', '2025-03-15', '13800138009', 6000, '在职', '888888');
INSERT INTO `emp` VALUES (11, 'XS2025112', '萧炎', '男', '销售顾问', '销售部', '2025-02-01', '13800138010', 4500, '离职', '888888');
INSERT INTO `emp` VALUES (12, 'XS2025156', '赵鹏', '男', '销售顾问', '销售部', '2025-01-01', '13800138011', 3800, '在职', '888888');
INSERT INTO `emp` VALUES (13, 'WX2025452', '黄逸', '男', '技师', '维修部', '2025-04-14', '13800138012', 2500, '在职', '888888');
INSERT INTO `emp` VALUES (14, 'CW2025123', '李梅', '女', '出纳', '财务部', '2025-05-24', '13800138013', 3000, '在职', '888888');
INSERT INTO `emp` VALUES (15, 'XS2025153', '李杰', '男', '销售顾问', '销售部', '2025-06-01', '13800138014', 4000, '请假', 'ljj12345');
INSERT INTO `emp` VALUES (16, 'WX2025666', '莫凡', '男', '技师', '维修部', '2025-07-05', '13800138015', 4200, '在职', '888888');

-- ----------------------------
-- Table structure for partorder
-- ----------------------------
DROP TABLE IF EXISTS `partorder`;
CREATE TABLE `partorder`  (
                              `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
                              `ordernum` bigint(11) NULL DEFAULT NULL COMMENT '订单编号',
                              `partid` bigint(20) NULL DEFAULT NULL COMMENT '配件编号',
                              `empid` bigint(20) NULL DEFAULT NULL COMMENT '员工编号',
                              `custid` int(11) NULL DEFAULT NULL COMMENT '客户编号',
                              `quantity` bigint(20) NULL DEFAULT NULL COMMENT '数量',
                              `create_time` date NULL DEFAULT NULL COMMENT '创建时间',
                              `update_time` date NULL DEFAULT NULL COMMENT '更新时间',
                              `state` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付情况',
                              `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of partorder
-- ----------------------------
INSERT INTO `partorder` VALUES (1, 202512061109225, 6, 10, 2, 1, '2025-01-06', '2025-01-06', '已取消', '无');
INSERT INTO `partorder` VALUES (3, 202512075103578, 5, 10, 3, 2, '2025-02-07', '2025-02-26', '已支付', '无');
INSERT INTO `partorder` VALUES (4, 202512079104251, 9, 10, 4, 3, '2025-03-07', '2025-03-07', '已取消', '无');
INSERT INTO `partorder` VALUES (5, 202512072310789, 2, 3, 10, 6, '2025-04-07', '2025-04-07', '已支付', '批量采购');
INSERT INTO `partorder` VALUES (7, 202512075103187, 5, 10, 3, 2, '2025-05-07', '2025-05-07', '已支付', '无');
INSERT INTO `partorder` VALUES (8, 202512079106928, 9, 10, 6, 3, '2025-06-07', '2025-06-07', '待支付', '');
INSERT INTO `partorder` VALUES (9, 202512265101495, 5, 10, 14, 2, '2025-07-06', '2025-07-06', '已支付', '无');
INSERT INTO `partorder` VALUES (10, 2025122651014199, 5, 10, 14, 1, '2025-07-16', '2025-07-16', '已支付', '无');

-- ----------------------------
-- Table structure for partstock
-- ----------------------------
DROP TABLE IF EXISTS `partstock`;
CREATE TABLE `partstock`  (
                              `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
                              `pname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '配件名字',
                              `quantity` int(255) NOT NULL COMMENT '库存',
                              `unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '单位',
                              `price` double(10, 2) NOT NULL COMMENT '价钱',
                              `factory` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '生存厂家',
                              `source` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '来源，进口或者国产',
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 18 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of partstock
-- ----------------------------
INSERT INTO `partstock` VALUES (1, '米其林轮胎', 55, '条', 3500.00, '米其林', '进口');
INSERT INTO `partstock` VALUES (2, 'LED大灯', 100, '台', 1500.00, '欧司朗', '进口');
INSERT INTO `partstock` VALUES (3, '前挡风玻璃', 10, '个', 6000.00, '福耀', '国产');
INSERT INTO `partstock` VALUES (4, '金属漆', 550, '瓶', 88.99, 'PPG', '进口');
INSERT INTO `partstock` VALUES (5, '氙气大灯', 15, '台', 3500.00, '飞利浦', '进口');
INSERT INTO `partstock` VALUES (6, '玻璃清洁剂', 250, '瓶', 40.88, '3M', '国产');
INSERT INTO `partstock` VALUES (7, '主驾驶气囊', 55, '个', 6500.00, '奥托立夫', '进口');
INSERT INTO `partstock` VALUES (8, '陶瓷刹车片', 70, '个', 799.00, '博世', '进口');
INSERT INTO `partstock` VALUES (9, '真皮方向盘', 5, '个', 3000.00, 'TRW', '进口');
INSERT INTO `partstock` VALUES (10, '发动机活塞', 650, '个', 600.00, '马勒', '进口');
INSERT INTO `partstock` VALUES (11, '数字仪表盘', 25, '个', 300.00, '大陆', '进口');
INSERT INTO `partstock` VALUES (12, '全合成机油', 60, '瓶', 250.00, '美孚', '进口');
INSERT INTO `partstock` VALUES (13, '防冻冷却液', 15, '瓶', 88.99, '壳牌', '进口');
INSERT INTO `partstock` VALUES (14, '前保险杠', 25, '个', 9000.00, '奔驰原厂', '进口');
INSERT INTO `partstock` VALUES (15, '四季轮胎', 70, '条', 2500.00, '固特异', '进口');
INSERT INTO `partstock` VALUES (16, '补漆笔', 60, '支', 10.22, '车仆', '国产');
INSERT INTO `partstock` VALUES (17, '车载空调', 65, '台', 5500.00, '电装', '进口');

-- ----------------------------
-- Table structure for sys_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_log`;
CREATE TABLE `sys_log`  (
                            `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
                            `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '用户名',
                            `operation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '描述',
                            `time` decimal(10, 0) NULL DEFAULT NULL COMMENT '时间',
                            `method` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '调用方法',
                            `params` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '参数',
                            `ip` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'IP地址',
                            `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
                            PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 84 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of sys_log
-- ----------------------------
INSERT INTO `sys_log` VALUES (27, 'sysadmin', '查询汽车库存', 8, 'com.gk.carshopsys.controller.CarController.queryCar()', '  params: {color=, configuration=, hight_price=, carname=, id=, type=, low_price=, brand=}', '127.0.0.1', '2025-01-01 23:01:53');
INSERT INTO `sys_log` VALUES (28, 'sysadmin', '查询配件库存', 19, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=, low_price=}', '127.0.0.1', '2025-01-01 23:01:54');
INSERT INTO `sys_log` VALUES (29, 'sysadmin', '查询汽车订单', 43, 'com.gk.carshopsys.controller.CarOrderController.quryCarOrderList()', '  params: {start_time=, car=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-01 23:01:55');
INSERT INTO `sys_log` VALUES (30, 'sysadmin', '查询配件订单', 24, 'com.gk.carshopsys.controller.PartOrderController.quryPartOrderList()', '  params: {start_time=, part=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-01 23:01:56');
INSERT INTO `sys_log` VALUES (31, 'sysadmin', '查询售后订单', 9, 'com.gk.carshopsys.controller.AfterOrderController.quryCarOrderList()', '  params: {start_time=, carno=, service=, afterordernum=, end_time=, emp=, ordernum=, state=}', '127.0.0.1', '2025-01-01 23:01:56');
INSERT INTO `sys_log` VALUES (32, 'sysadmin', '查询员工', 7, 'com.gk.carshopsys.controller.EmpController.findemp()', '  params: {ename=, empno=, dname=, job=, hiredate=}', '127.0.0.1', '2025-01-01 23:01:57');
INSERT INTO `sys_log` VALUES (33, 'sysadmin', '查询管理员', 27, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-01 23:02:01');
INSERT INTO `sys_log` VALUES (34, 'sysadmin', '查询管理员', 111, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-02 22:18:58');
INSERT INTO `sys_log` VALUES (35, 'sysadmin', '查询管理员', 2, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-02 22:21:18');
INSERT INTO `sys_log` VALUES (36, 'sysadmin', '查询管理员', 13, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-02 22:31:13');
INSERT INTO `sys_log` VALUES (37, 'sysadmin', '查询管理员', 20, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-02 22:32:09');
INSERT INTO `sys_log` VALUES (38, 'sysadmin', '查询管理员', 4, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-02 22:33:40');
INSERT INTO `sys_log` VALUES (39, 'sysadmin', '查询管理员', 4, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-02 22:34:59');
INSERT INTO `sys_log` VALUES (40, 'supervisor', '查询客户', 21, 'com.gk.carshopsys.controller.CustController.findcust()', '  params: {address=, custid=, job=, custname=}', '127.0.0.1', '2025-01-02 22:41:30');
INSERT INTO `sys_log` VALUES (41, 'supervisor', '查询管理员', 5, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-02 22:41:32');
INSERT INTO `sys_log` VALUES (42, 'XS2025123', '查询汽车库存', 37, 'com.gk.carshopsys.controller.CarController.queryCar()', '  params: {color=, configuration=, hight_price=, carname=, id=, type=, low_price=, brand=}', '127.0.0.1', '2025-01-02 22:41:55');
INSERT INTO `sys_log` VALUES (43, 'XS2025123', '查询配件库存', 11, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=, low_price=}', '127.0.0.1', '2025-01-02 22:41:56');
INSERT INTO `sys_log` VALUES (44, 'XS2025123', '查询汽车订单', 37, 'com.gk.carshopsys.controller.CarOrderController.quryCarOrderList()', '  params: {start_time=, car=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-02 22:41:57');
INSERT INTO `sys_log` VALUES (45, 'XS2025123', '查询配件订单', 17, 'com.gk.carshopsys.controller.PartOrderController.quryPartOrderList()', '  params: {start_time=, part=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-02 22:41:58');
INSERT INTO `sys_log` VALUES (46, 'XS2025123', '查询售后订单', 14, 'com.gk.carshopsys.controller.AfterOrderController.quryCarOrderList()', '  params: {start_time=, carno=, service=, afterordernum=, end_time=, emp=, ordernum=, state=}', '127.0.0.1', '2025-01-02 22:41:59');
INSERT INTO `sys_log` VALUES (47, 'sysadmin', '查询管理员', 5, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-02 22:42:58');
INSERT INTO `sys_log` VALUES (48, 'sysadmin', '查询员工', 3, 'com.gk.carshopsys.controller.EmpController.findemp()', '  params: {ename=, empno=, dname=, job=, hiredate=}', '127.0.0.1', '2025-01-02 22:47:37');
INSERT INTO `sys_log` VALUES (49, 'sysadmin', '查询员工', 13, 'com.gk.carshopsys.controller.EmpController.findemp()', '  params: {ename=, empno=, dname=, job=, hiredate=}', '127.0.0.1', '2025-01-02 23:00:16');
INSERT INTO `sys_log` VALUES (50, 'sysadmin', '查询客户', 5, 'com.gk.carshopsys.controller.CustController.findcust()', '  params: {address=, custid=, job=, custname=}', '127.0.0.1', '2025-01-02 23:00:41');
INSERT INTO `sys_log` VALUES (51, 'sysadmin', '查询客户', 2, 'com.gk.carshopsys.controller.CustController.findcust()', '  params: {address=, custid=0, job=, custname=}', '127.0.0.1', '2025-01-02 23:00:51');
INSERT INTO `sys_log` VALUES (52, 'sysadmin', '查询客户', 11, 'com.gk.carshopsys.controller.CustController.findcust()', '  params: {address=, custid=, job=, custname=理}', '127.0.0.1', '2025-01-02 23:01:01');
INSERT INTO `sys_log` VALUES (53, 'sysadmin', '导出客户', 1927, 'com.gk.carshopsys.controller.CustController.excelexport()', '  response: com.alibaba.druid.support.http.WebStatFilter$StatHttpServletResponseWrapper@1fb61a5f', '127.0.0.1', '2025-01-02 23:01:05');
INSERT INTO `sys_log` VALUES (54, 'sysadmin', '查询汽车库存', 3, 'com.gk.carshopsys.controller.CarController.queryCar()', '  params: {color=, configuration=, hight_price=, carname=, id=, type=, low_price=, brand=}', '127.0.0.1', '2025-01-02 23:01:13');
INSERT INTO `sys_log` VALUES (55, 'sysadmin', '查询汽车库存', 18, 'com.gk.carshopsys.controller.CarController.queryCar()', '  params: {color=, configuration=, hight_price=, carname=, id=, type=, low_price=200000000000000, brand=}', '127.0.0.1', '2025-01-02 23:01:19');
INSERT INTO `sys_log` VALUES (56, 'sysadmin', '导出汽车库存', 72, 'com.gk.carshopsys.controller.CarController.excelexport()', '  response: com.alibaba.druid.support.http.WebStatFilter$StatHttpServletResponseWrapper@595773b0', '127.0.0.1', '2025-01-02 23:01:20');
INSERT INTO `sys_log` VALUES (57, 'sysadmin', '查询配件库存', 5, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=, low_price=}', '127.0.0.1', '2025-01-02 23:01:23');
INSERT INTO `sys_log` VALUES (58, 'sysadmin', '查询配件库存', 2, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=, low_price=222222222222222222222222}', '127.0.0.1', '2025-01-02 23:01:28');
INSERT INTO `sys_log` VALUES (59, 'sysadmin', '导出配件库存', 2, 'com.gk.carshopsys.controller.PartController.excelexport()', '  response: com.alibaba.druid.support.http.WebStatFilter$StatHttpServletResponseWrapper@77339e33', '127.0.0.1', '2025-01-02 23:01:29');
INSERT INTO `sys_log` VALUES (60, 'sysadmin', '导出配件库存', 1, 'com.gk.carshopsys.controller.PartController.excelexport()', '  response: com.alibaba.druid.support.http.WebStatFilter$StatHttpServletResponseWrapper@4f413897', '127.0.0.1', '2025-01-02 23:03:03');
INSERT INTO `sys_log` VALUES (61, 'sysadmin', '查询配件库存', 2, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=, low_price=}', '127.0.0.1', '2025-01-02 23:03:11');
INSERT INTO `sys_log` VALUES (62, 'sysadmin', '查询配件库存', 11, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=国产, low_price=}', '127.0.0.1', '2025-01-02 23:03:15');
INSERT INTO `sys_log` VALUES (63, 'sysadmin', '查询配件库存', 2, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=进口, low_price=}', '127.0.0.1', '2025-01-02 23:03:17');
INSERT INTO `sys_log` VALUES (64, 'sysadmin', '查询配件库存', 2, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=2, source=进口, low_price=}', '127.0.0.1', '2025-01-02 23:03:19');
INSERT INTO `sys_log` VALUES (65, 'sysadmin', '导出配件库存', 314, 'com.gk.carshopsys.controller.PartController.excelexport()', '  response: com.alibaba.druid.support.http.WebStatFilter$StatHttpServletResponseWrapper@29f5387', '127.0.0.1', '2025-01-02 23:03:21');
INSERT INTO `sys_log` VALUES (66, 'sysadmin', '查询管理员', 25, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-03 11:22:02');
INSERT INTO `sys_log` VALUES (67, 'sysadmin', '查询汽车订单', 48, 'com.gk.carshopsys.controller.CarOrderController.quryCarOrderList()', '  params: {start_time=, car=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-03 11:27:30');
INSERT INTO `sys_log` VALUES (68, 'sysadmin', '查询配件订单', 23, 'com.gk.carshopsys.controller.PartOrderController.quryPartOrderList()', '  params: {start_time=, part=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-03 11:27:31');
INSERT INTO `sys_log` VALUES (69, 'sysadmin', '查询售后订单', 16, 'com.gk.carshopsys.controller.AfterOrderController.quryCarOrderList()', '  params: {start_time=, carno=, service=, afterordernum=, end_time=, emp=, ordernum=, state=}', '127.0.0.1', '2025-01-03 11:27:32');
INSERT INTO `sys_log` VALUES (70, 'sysadmin', '查询汽车库存', 35, 'com.gk.carshopsys.controller.CarController.queryCar()', '  params: {color=, configuration=, hight_price=, carname=, id=, type=, low_price=, brand=}', '127.0.0.1', '2025-01-03 11:27:34');
INSERT INTO `sys_log` VALUES (71, 'sysadmin', '查询配件库存', 14, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=, low_price=}', '127.0.0.1', '2025-01-03 11:27:35');
INSERT INTO `sys_log` VALUES (72, 'sysadmin', '查询客户', 3, 'com.gk.carshopsys.controller.CustController.findcust()', '  params: {address=, custid=, job=, custname=}', '127.0.0.1', '2025-01-03 11:27:36');
INSERT INTO `sys_log` VALUES (73, 'sysadmin', '查询汽车订单', 115, 'com.gk.carshopsys.controller.CarOrderController.quryCarOrderList()', '  params: {start_time=, car=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-03 11:45:21');
INSERT INTO `sys_log` VALUES (74, 'sysadmin', '查询配件订单', 30, 'com.gk.carshopsys.controller.PartOrderController.quryPartOrderList()', '  params: {start_time=, part=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-03 11:45:22');
INSERT INTO `sys_log` VALUES (75, 'sysadmin', '查询售后订单', 16, 'com.gk.carshopsys.controller.AfterOrderController.quryCarOrderList()', '  params: {start_time=, carno=, service=, afterordernum=, end_time=, emp=, ordernum=, state=}', '127.0.0.1', '2025-01-03 11:45:24');
INSERT INTO `sys_log` VALUES (76, 'sysadmin', '查询汽车库存', 35, 'com.gk.carshopsys.controller.CarController.queryCar()', '  params: {color=, configuration=, hight_price=, carname=, id=, type=, low_price=, brand=}', '127.0.0.1', '2025-01-03 11:45:27');
INSERT INTO `sys_log` VALUES (77, 'sysadmin', '查询配件库存', 12, 'com.gk.carshopsys.controller.PartController.queryPart()', '  params: {factory=, hight_price=, pname=, id=, source=, low_price=}', '127.0.0.1', '2025-01-03 11:45:29');
INSERT INTO `sys_log` VALUES (78, 'sysadmin', '查询客户', 10, 'com.gk.carshopsys.controller.CustController.findcust()', '  params: {address=, custid=, job=, custname=}', '127.0.0.1', '2025-01-03 11:45:30');
INSERT INTO `sys_log` VALUES (79, 'sysadmin', '查询员工', 9, 'com.gk.carshopsys.controller.EmpController.findemp()', '  params: {ename=, empno=, dname=, job=, hiredate=}', '127.0.0.1', '2025-01-03 11:45:31');
INSERT INTO `sys_log` VALUES (80, 'sysadmin', '查询管理员', 25, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-03 11:45:34');
INSERT INTO `sys_log` VALUES (81, 'sysadmin', '查询汽车订单', 50, 'com.gk.carshopsys.controller.CarOrderController.quryCarOrderList()', '  params: {start_time=, car=, end_time=, emp=, ordernum=, state=, cust=}', '127.0.0.1', '2025-01-03 20:27:42');
INSERT INTO `sys_log` VALUES (82, 'sysadmin', '查询员工', 32, 'com.gk.carshopsys.controller.EmpController.findemp()', '  params: {ename=, empno=, dname=, job=, hiredate=}', '127.0.0.1', '2025-01-03 20:27:55');
INSERT INTO `sys_log` VALUES (83, 'sysadmin', '查询管理员', 17, 'com.gk.carshopsys.controller.AdminController.findAdmin()', '  param: {username=, id=null}', '127.0.0.1', '2025-01-03 20:28:06');

SET FOREIGN_KEY_CHECKS = 1;