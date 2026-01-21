-- 插入测试数据
-- 测试数据1：审核中状态
INSERT INTO t_apply (apply_id, apply_user_name, apply_pet_name, apply_user_sex, apply_user_address, apply_user_telephone, apply_user_state, apply_time, apply_state, apply_user_id, apply_pet_id)
VALUES ('1', 'Zhang San', 'Xiao Bai', 'M', 'Beijing', '13800138001', '3 years', '2026-01-20 10:00:00', 'Pending', 'user1', 'pet1');

-- 测试数据2：同意状态
INSERT INTO t_apply (apply_id, apply_user_name, apply_pet_name, apply_user_sex, apply_user_address, apply_user_telephone, apply_user_state, apply_time, adminViewTime, auditCompleteTime, apply_state, apply_user_id, apply_pet_id)
VALUES ('2', 'Li Si', 'Xiao Hei', 'F', 'Shanghai', '13900139001', '5 years', '2026-01-19 14:30:00', '2026-01-19 15:00:00', '2026-01-19 16:00:00', 'Approved', 'user2', 'pet2');

-- 测试数据3：拒绝状态
INSERT INTO t_apply (apply_id, apply_user_name, apply_pet_name, apply_user_sex, apply_user_address, apply_user_telephone, apply_user_state, apply_time, adminViewTime, auditCompleteTime, rejectReason, apply_state, apply_user_id, apply_pet_id)
VALUES ('3', 'Wang Wu', 'Xiao Hua', 'M', 'Guangzhou', '13700137001', 'No experience', '2026-01-18 09:00:00', '2026-01-18 10:00:00', '2026-01-18 11:00:00', 'No experience', 'Rejected', 'user3', 'pet3');

-- 测试数据4：审核中状态（未查看）
INSERT INTO t_apply (apply_id, apply_user_name, apply_pet_name, apply_user_sex, apply_user_address, apply_user_telephone, apply_user_state, apply_time, apply_state, apply_user_id, apply_pet_id)
VALUES ('4', 'Zhao Liu', 'Xiao Hui', 'F', 'Shenzhen', '13600136001', '2 years', '2026-01-21 08:00:00', 'Pending', 'user4', 'pet4');

-- 测试数据5：审核中状态（已查看）
INSERT INTO t_apply (apply_id, apply_user_name, apply_pet_name, apply_user_sex, apply_user_address, apply_user_telephone, apply_user_state, apply_time, adminViewTime, apply_state, apply_user_id, apply_pet_id)
VALUES ('5', 'Sun Qi', 'Xiao Huang', 'M', 'Chengdu', '13500135001', '1 year', '2026-01-21 09:00:00', '2026-01-21 10:00:00', 'Pending', 'user5', 'pet5');
