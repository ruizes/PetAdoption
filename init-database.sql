-- 宠物领养系统数据库初始化脚本
-- 创建数据库
CREATE DATABASE IF NOT EXISTS petadoption CHARACTER SET utf8 COLLATE utf8_general_ci;

USE petadoption;

-- 管理员表
CREATE TABLE IF NOT EXISTS t_admin (
    adminId VARCHAR(50) PRIMARY KEY,
    adminAccount VARCHAR(50) NOT NULL UNIQUE,
    adminPassword VARCHAR(100) NOT NULL,
    adminName VARCHAR(50),
    adminAge VARCHAR(10),
    adminSex VARCHAR(10),
    adminTelephone VARCHAR(20),
    adminEmail VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 用户表
CREATE TABLE IF NOT EXISTS t_user (
    userId VARCHAR(50) PRIMARY KEY,
    userAccount VARCHAR(50) NOT NULL UNIQUE,
    userPassword VARCHAR(100) NOT NULL,
    userName VARCHAR(50),
    userAge VARCHAR(10),
    userSex VARCHAR(10),
    userTelephone VARCHAR(20),
    userEmail VARCHAR(100),
    userAddress VARCHAR(255),
    userState VARCHAR(20)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 宠物表
CREATE TABLE IF NOT EXISTS t_pet (
    petId VARCHAR(50) PRIMARY KEY,
    petName VARCHAR(50),
    petSex VARCHAR(10),
    petSub VARCHAR(100),
    petType VARCHAR(50),
    petBir VARCHAR(50),
    petDetail TEXT,
    petPic VARCHAR(255),
    petState VARCHAR(20)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 领养申请表
CREATE TABLE IF NOT EXISTS t_apply (
    applyId VARCHAR(50) PRIMARY KEY,
    applyUserName VARCHAR(50),
    applyPetName VARCHAR(50),
    applyUserSex VARCHAR(10),
    applyUserAddress VARCHAR(255),
    applyUserTelephone VARCHAR(20),
    applyUserState VARCHAR(20),
    applyTime VARCHAR(50),
    applyState VARCHAR(20),
    applyUserId VARCHAR(50),
    applyPetId VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 管理员日志表
CREATE TABLE IF NOT EXISTS t_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aId VARCHAR(50),
    adminAction VARCHAR(255),
    object VARCHAR(255),
    createTime VARCHAR(50),
    url VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 用户日志表
CREATE TABLE IF NOT EXISTS t_userlog (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userId VARCHAR(50),
    userAction VARCHAR(255),
    petId VARCHAR(50),
    createTime VARCHAR(50),
    url VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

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
