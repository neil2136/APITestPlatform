-- 导入防火墙接口数据
USE liuma;

-- 1. 创建API模块
INSERT INTO api_module (id, name, parent_id, project_id, create_user, update_user, create_time, update_time)
VALUES 
('fw_module', '防火墙模块', 'system', '7c07ca36-5e2e-11f1-adbf-00505689daf5', 'system', 'system', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000)
ON DUPLICATE KEY UPDATE name='防火墙模块';

-- 2. 创建防火墙API接口
INSERT INTO api (id, num, name, level, module_id, project_id, method, path, protocol, domain_sign, description, header, body, query, rest, create_user, update_user, create_time, update_time)
VALUES 
('fw_x3_api', 1, '防火墙X3接口配置API', '1', 'fw_module', '7c07ca36-5e2e-11f1-adbf-00505689daf5', 'POST', '/api/interface/set', 'HTTP', 'fw', '防火墙X3接口配置', 
'{"Content-Type":"application/json"}',
'{"if_name":"X3","ip":"192.168.50.100","mask":"255.255.255.0","zone":"LAN"}',
'{}',
'{}',
'13357709264', '13357709264', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
('fw_x99_api', 2, '防火墙X99接口配置API', '1', 'fw_module', '7c07ca36-5e2e-11f1-adbf-00505689daf5', 'POST', '/api/interface/set', 'HTTP', 'fw', '防火墙X99接口配置', 
'{"Content-Type":"application/json"}',
'{"if_name":"X99","ip":"192.168.50.101","mask":"255.255.255.0","zone":"WAN"}',
'{}',
'{}',
'13357709264', '13357709264', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000),
('fw_login_api', 3, '防火墙登录API', '1', 'fw_module', '7c07ca36-5e2e-11f1-adbf-00505689daf5', 'POST', '/api/login', 'HTTP', 'fw', '防火墙登录接口', 
'{}',
'{}',
'{}',
'{}',
'13357709264', '13357709264', UNIX_TIMESTAMP()*1000, UNIX_TIMESTAMP()*1000)
ON DUPLICATE KEY UPDATE 
    name=VALUES(name),
    description=VALUES(description),
    header=VALUES(header),
    body=VALUES(body);

-- 3. 验证导入结果
SELECT 'API模块导入完成' as status;
SELECT COUNT(*) as api_count FROM api WHERE module_id='fw_module';
