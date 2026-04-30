-- ========================================
-- 汽车官网数据库初始化脚本
-- 数据库: car_website
-- ========================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS car_website DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE car_website;

-- ========================================
-- 1. 用户相关表
-- ========================================

-- 用户表
CREATE TABLE sys_user (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
    username VARCHAR(50) UNIQUE NOT NULL COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码（BCrypt加密）',
    email VARCHAR(100) UNIQUE NOT NULL COMMENT '邮箱',
    phone VARCHAR(20) COMMENT '手机号',
    role ENUM('USER', 'ADMIN') DEFAULT 'USER' COMMENT '角色',
    status TINYINT DEFAULT 1 COMMENT '状态（0:禁用, 1:启用）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_username (username),
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 用户档案表
CREATE TABLE user_profile (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '档案ID',
    user_id BIGINT UNIQUE NOT NULL COMMENT '用户ID',
    real_name VARCHAR(50) COMMENT '真实姓名',
    avatar VARCHAR(255) COMMENT '头像URL',
    gender ENUM('MALE', 'FEMALE', 'OTHER') COMMENT '性别',
    birth_date DATE COMMENT '出生日期',
    address VARCHAR(255) COMMENT '地址',
    preferences JSON COMMENT '用户偏好设置（语言、主题等）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES sys_user(id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户档案表';

-- ========================================
-- 2. 车型相关表
-- ========================================

-- 车系表
CREATE TABLE car_series (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '车系ID',
    series_name VARCHAR(100) NOT NULL COMMENT '车系名称',
    series_name_en VARCHAR(100) COMMENT '车系英文名称',
    description TEXT COMMENT '车系描述',
    description_en TEXT COMMENT '车系英文描述',
    cover_image VARCHAR(255) COMMENT '封面图片URL',
    sort_order INT DEFAULT 0 COMMENT '排序序号',
    status TINYINT DEFAULT 1 COMMENT '状态（0:下架, 1:上架）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_status (status),
    INDEX idx_sort_order (sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='车系表';

-- 车型表
CREATE TABLE car_model (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '车型ID',
    model_name VARCHAR(100) NOT NULL COMMENT '车型名称',
    model_name_en VARCHAR(100) COMMENT '车型英文名称',
    series_id BIGINT NOT NULL COMMENT '车系ID',
    base_price DECIMAL(12, 2) NOT NULL COMMENT '基础价格',
    year INT COMMENT '年份',
    body_type ENUM('SEDAN', 'SUV', 'MPV', 'COUPE', 'HATCHBACK', 'SPORTS') COMMENT '车身类型',
    seat_count INT COMMENT '座位数',
    energy_type ENUM('GASOLINE', 'ELECTRIC', 'HYBRID', 'PLUGIN_HYBRID', 'DIESEL') COMMENT '能源类型',
    is_hot TINYINT DEFAULT 0 COMMENT '是否热销（0:否, 1:是）',
    is_new TINYINT DEFAULT 0 COMMENT '是否新车（0:否, 1:是）',
    status TINYINT DEFAULT 1 COMMENT '状态（0:下架, 1:上架）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (series_id) REFERENCES car_series(id),
    INDEX idx_series_id (series_id),
    INDEX idx_is_hot (is_hot),
    INDEX idx_is_new (is_new),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='车型表';

-- 车型图片表
CREATE TABLE car_image (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '图片ID',
    car_model_id BIGINT NOT NULL COMMENT '车型ID',
    image_url VARCHAR(255) NOT NULL COMMENT '图片URL',
    image_type ENUM('COVER', 'GALLERY', 'INTERIOR', 'DETAIL', 'GIF') COMMENT '图片类型',
    title VARCHAR(100) COMMENT '图片标题',
    title_en VARCHAR(100) COMMENT '图片英文标题',
    sort_order INT DEFAULT 0 COMMENT '排序序号',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (car_model_id) REFERENCES car_model(id) ON DELETE CASCADE,
    INDEX idx_car_model_id (car_model_id),
    INDEX idx_image_type (image_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='车型图片表';

-- 车型参数表
CREATE TABLE car_specification (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '参数ID',
    car_model_id BIGINT NOT NULL COMMENT '车型ID',
    spec_name VARCHAR(100) NOT NULL COMMENT '参数名称',
    spec_name_en VARCHAR(100) COMMENT '参数英文名称',
    spec_value VARCHAR(255) COMMENT '参数值',
    spec_value_en VARCHAR(255) COMMENT '参数英文值',
    spec_category VARCHAR(50) COMMENT '参数分类（性能、尺寸、配置等）',
    sort_order INT DEFAULT 0 COMMENT '排序序号',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    FOREIGN KEY (car_model_id) REFERENCES car_model(id) ON DELETE CASCADE,
    INDEX idx_car_model_id (car_model_id),
    INDEX idx_spec_category (spec_category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='车型参数表';

-- 车型配置表
CREATE TABLE car_config (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '配置ID',
    car_model_id BIGINT NOT NULL COMMENT '车型ID',
    config_name VARCHAR(100) NOT NULL COMMENT '配置名称',
    config_name_en VARCHAR(100) COMMENT '配置英文名称',
    config_type ENUM('COLOR', 'WHEEL', 'INTERIOR', 'PACKAGE', 'ACCESSORY') COMMENT '配置类型',
    price DECIMAL(10, 2) DEFAULT 0 COMMENT '配置价格',
    description TEXT COMMENT '配置描述',
    description_en TEXT COMMENT '配置英文描述',
    is_default TINYINT DEFAULT 0 COMMENT '是否默认（0:否, 1:是）',
    sort_order INT DEFAULT 0 COMMENT '排序序号',
    status TINYINT DEFAULT 1 COMMENT '状态（0:下架, 1:上架）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (car_model_id) REFERENCES car_model(id) ON DELETE CASCADE,
    INDEX idx_car_model_id (car_model_id),
    INDEX idx_config_type (config_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='车型配置表';

-- ========================================
-- 3. 内容相关表
-- ========================================

-- 轮播图表
CREATE TABLE cms_banner (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '轮播图ID',
    title VARCHAR(100) NOT NULL COMMENT '标题',
    title_en VARCHAR(100) COMMENT '英文标题',
    image_url VARCHAR(255) NOT NULL COMMENT '图片URL',
    link_url VARCHAR(255) COMMENT '链接地址',
    description TEXT COMMENT '描述',
    description_en TEXT COMMENT '英文描述',
    position ENUM('HOME', 'CAR', 'FACTORY', 'SERVICE') DEFAULT 'HOME' COMMENT '展示位置',
    sort_order INT DEFAULT 0 COMMENT '排序序号',
    status TINYINT DEFAULT 1 COMMENT '状态（0:禁用, 1:启用）',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    INDEX idx_position (position),
    INDEX idx_status (status),
    INDEX idx_sort_order (sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轮播图表';

-- 文章表
CREATE TABLE cms_article (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '文章ID',
    title VARCHAR(200) NOT NULL COMMENT '文章标题',
    title_en VARCHAR(200) COMMENT '英文标题',
    content LONGTEXT NOT NULL COMMENT '文章内容',
    content_en LONGTEXT COMMENT '英文内容',
    summary TEXT COMMENT '摘要',
    summary_en TEXT COMMENT '英文摘要',
    cover_image VARCHAR(255) COMMENT '封面图片URL',
    category ENUM('NEWS', 'TECH', 'FACTORY', 'SERVICE') COMMENT '文章分类',
    author_id BIGINT COMMENT '作者ID',
    view_count INT DEFAULT 0 COMMENT '浏览次数',
    is_top TINYINT DEFAULT 0 COMMENT '是否置顶（0:否, 1:是）',
    status TINYINT DEFAULT 1 COMMENT '状态（0:草稿, 1:发布）',
    publish_time DATETIME COMMENT '发布时间',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (author_id) REFERENCES sys_user(id),
    INDEX idx_category (category),
    INDEX idx_status (status),
    INDEX idx_publish_time (publish_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章表';

-- ========================================
-- 4. 业务相关表
-- ========================================

-- 试驾预约表
CREATE TABLE test_drive (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '预约ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    car_model_id BIGINT NOT NULL COMMENT '车型ID',
    appointment_date DATE NOT NULL COMMENT '预约日期',
    time_slot VARCHAR(50) COMMENT '时间段',
    contact_name VARCHAR(50) NOT NULL COMMENT '联系人姓名',
    contact_phone VARCHAR(20) NOT NULL COMMENT '联系人电话',
    dealer_address VARCHAR(255) COMMENT '经销商地址',
    remark TEXT COMMENT '备注',
    status ENUM('PENDING', 'CONFIRMED', 'COMPLETED', 'CANCELLED') DEFAULT 'PENDING' COMMENT '状态',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES sys_user(id),
    FOREIGN KEY (car_model_id) REFERENCES car_model(id),
    INDEX idx_user_id (user_id),
    INDEX idx_car_model_id (car_model_id),
    INDEX idx_appointment_date (appointment_date),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='试驾预约表';

-- 服务订单表
CREATE TABLE service_order (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '订单ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    service_type ENUM('MAINTENANCE', 'REPAIR', 'INSURANCE', 'ROADSIDE_ASSISTANCE', 'OTHER') NOT NULL COMMENT '服务类型',
    car_model VARCHAR(100) COMMENT '车型',
    license_plate VARCHAR(20) COMMENT '车牌号',
    description TEXT NOT NULL COMMENT '服务描述',
    preferred_date DATE COMMENT '期望服务日期',
    contact_name VARCHAR(50) NOT NULL COMMENT '联系人姓名',
    contact_phone VARCHAR(20) NOT NULL COMMENT '联系人电话',
    address VARCHAR(255) COMMENT '服务地址',
    status ENUM('PENDING', 'CONFIRMED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED') DEFAULT 'PENDING' COMMENT '状态',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES sys_user(id),
    INDEX idx_user_id (user_id),
    INDEX idx_service_type (service_type),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='服务订单表';

-- 工厂参观预约表
CREATE TABLE factory_tour (
    id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '预约ID',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    tour_date DATE NOT NULL COMMENT '参观日期',
    time_slot VARCHAR(50) COMMENT '时间段',
    visitor_count INT DEFAULT 1 COMMENT '参观人数',
    contact_name VARCHAR(50) NOT NULL COMMENT '联系人姓名',
    contact_phone VARCHAR(20) NOT NULL COMMENT '联系人电话',
    organization VARCHAR(100) COMMENT '单位/机构名称',
    remark TEXT COMMENT '备注',
    status ENUM('PENDING', 'CONFIRMED', 'COMPLETED', 'CANCELLED') DEFAULT 'PENDING' COMMENT '状态',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    update_time DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    FOREIGN KEY (user_id) REFERENCES sys_user(id),
    INDEX idx_user_id (user_id),
    INDEX idx_tour_date (tour_date),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='工厂参观预约表';

-- ========================================
-- 初始化数据
-- ========================================

-- 插入管理员账号（密码: admin123，需要BCrypt加密）
-- 这里的密码是明文，实际使用时应该使用BCrypt加密
INSERT INTO sys_user (username, password, email, role) VALUES
('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'admin@car.com', 'ADMIN');

-- 插入测试用户账号（密码: user123）
INSERT INTO sys_user (username, password, email, role) VALUES
('testuser', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iAt6Z5EH', 'user@test.com', 'USER');

-- 插入车系数据
INSERT INTO car_series (series_name, series_name_en, description, description_en, sort_order) VALUES
('豪华轿车系列', 'Luxury Sedan Series', '尊贵典雅，舒适出行', 'Luxury and elegance, comfortable travel', 1),
('SUV系列', 'SUV Series', '全能表现，驾驭自由', 'Versatile performance, driving freedom', 2),
('新能源系列', 'New Energy Series', '绿色出行，智享未来', 'Green travel, smart future', 3);

-- 插入示例车型
INSERT INTO car_model (model_name, model_name_en, series_id, base_price, year, body_type, seat_count, energy_type, is_hot, is_new) VALUES
('尊享版 X7', 'Premium X7', 1, 358000.00, 2024, 'SEDAN', 5, 'GASOLINE', 1, 0),
('智享电动 E5', 'Smart Electric E5', 3, 289800.00, 2024, 'SUV', 5, 'ELECTRIC', 1, 1),
('豪华旗舰 L9', 'Luxury Flagship L9', 1, 588000.00, 2024, 'SEDAN', 5, 'HYBRID', 0, 1);

-- 插入轮播图数据
INSERT INTO cms_banner (title, title_en, image_url, link_url, position, sort_order) VALUES
('全新智能电动SUV震撼上市', 'New Smart Electric SUV Launch', '/images/banners/banner1.gif', '/cars', 'HOME', 1),
('尊享豪华，品质之选', 'Luxury Choice', '/images/banners/banner2.gif', '/cars', 'HOME', 2),
('探索未来工厂', 'Explore Future Factory', '/images/banners/banner3.gif', '/factory', 'HOME', 3);

-- 插入示例文章
INSERT INTO cms_article (title, title_en, summary, summary_en, content, content_en, category, status, publish_time) VALUES
('新能源汽车技术突破', 'New Energy Vehicle Technology Breakthrough', '我们在新能源领域取得重大突破', 'We have made major breakthroughs in new energy', '<p>详细内容...</p>', '<p>Detailed content...</p>', 'TECH', 1, NOW()),
('智能工厂开放日报名启动', 'Smart Factory Open Day Registration', '欢迎预约参观我们的智能工厂', 'Welcome to visit our smart factory', '<p>详细内容...</p>', '<p>Detailed content...</p>', 'FACTORY', 1, NOW());

-- ========================================
-- 创建视图（便于查询）
-- ========================================

-- 车型详情视图
CREATE VIEW v_car_detail AS
SELECT
    cm.id,
    cm.model_name,
    cm.model_name_en,
    cm.series_id,
    cs.series_name,
    cm.base_price,
    cm.year,
    cm.body_type,
    cm.seat_count,
    cm.energy_type,
    cm.is_hot,
    cm.is_new,
    cm.status
FROM car_model cm
LEFT JOIN car_series cs ON cm.series_id = cs.id;

-- ========================================
-- 结束
-- ========================================
