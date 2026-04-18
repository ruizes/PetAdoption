-- 宠物领养系统数据库初始化脚本
-- MySQL 8.0 兼容设置
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';
SET time_zone = '+00:00';

-- 创建数据库
CREATE DATABASE IF NOT EXISTS petadoption CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE petadoption;

-- 管理员表
CREATE TABLE IF NOT EXISTS t_admin (
    adminId VARCHAR(100) PRIMARY KEY,
    adminAccount VARCHAR(100) NOT NULL UNIQUE,
    adminPassword VARCHAR(200) NOT NULL,
    adminName VARCHAR(100),
    adminAge VARCHAR(20),
    adminSex VARCHAR(20),
    adminTelephone VARCHAR(50),
    adminEmail VARCHAR(200)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 用户表
CREATE TABLE IF NOT EXISTS t_user (
    userId VARCHAR(100) PRIMARY KEY,
    userAccount VARCHAR(100) NOT NULL UNIQUE,
    userPassword VARCHAR(200) NOT NULL,
    userName VARCHAR(100),
    userAge VARCHAR(20),
    userSex VARCHAR(20),
    userTelephone VARCHAR(50),
    userEmail VARCHAR(200),
    userAddress VARCHAR(500),
    userState VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 宠物表
CREATE TABLE IF NOT EXISTS t_pet (
    petId VARCHAR(100) PRIMARY KEY,
    petName VARCHAR(100),
    petSex VARCHAR(20),
    petSub VARCHAR(200),
    petType VARCHAR(100),
    petBir VARCHAR(100),
    petDetail TEXT,
    petPic VARCHAR(500),
    petState VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 领养申请表
CREATE TABLE IF NOT EXISTS t_apply (
    applyId VARCHAR(100) PRIMARY KEY,
    applyUserName VARCHAR(100),
    applyPetName VARCHAR(100),
    applyUserSex VARCHAR(20),
    applyUserAddress VARCHAR(500),
    applyUserTelephone VARCHAR(50),
    applyUserState VARCHAR(50),
    applyTime VARCHAR(100),
    applyState VARCHAR(50),
    applyUserId VARCHAR(100),
    applyPetId VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 管理员日志表
CREATE TABLE IF NOT EXISTS t_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aId VARCHAR(100),
    adminAction VARCHAR(500),
    object VARCHAR(500),
    createTime VARCHAR(100),
    url VARCHAR(500)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 用户日志表
CREATE TABLE IF NOT EXISTS t_userlog (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userId VARCHAR(100),
    userAction VARCHAR(500),
    petId VARCHAR(100),
    createTime VARCHAR(100),
    url VARCHAR(500)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入默认管理员账号
INSERT INTO t_admin (adminId, adminAccount, adminPassword, adminName, adminAge, adminSex, adminTelephone, adminEmail)
VALUES ('admin001', 'admin', '123456', '系统管理员', '30', '男', '13800138000', 'admin@petadoption.com');

-- 插入测试用户
INSERT INTO t_user (userId, userAccount, userPassword, userName, userAge, userSex, userTelephone, userEmail, userAddress, userState)
VALUES 
('user001', 'zhangsan', '123456', '张三', '25', '男', '13800138001', 'zhangsan@example.com', '北京市朝阳区', '正常'),
('user002', 'lisi', '123456', '李四', '28', '女', '13800138002', 'lisi@example.com', '上海市浦东新区', '正常');

-- 插入测试宠物数据
INSERT INTO t_pet (petId, petName, petSex, petSub, petType, petBir, petDetail, petPic, petState)
VALUES 
('pet001', '小白', '公', '金毛', '狗', '2020-01-15', '性格温顺，喜欢与人互动，已接种疫苗。', '', '未领养'),
('pet002', '花花', '母', '布偶', '猫', '2019-06-20', '性格独立，爱干净，喜欢安静的环境。', '', '未领养'),
('pet003', '旺财', '公', '哈士奇', '狗', '2021-03-10', '活泼好动，精力充沛，需要大量运动。', '', '未领养'),
('pet004', '咪咪', '母', '橘猫', '猫', '2020-11-05', '贪吃可爱，性格亲人，喜欢被抚摸。', '', '未领养'),
('pet005', '豆豆', '公', '柯基', '狗', '2021-07-22', '短腿可爱，性格活泼，喜欢和小朋友玩。', '', '未领养');
