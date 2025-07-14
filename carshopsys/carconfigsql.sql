CREATE TABLE car_series (
                            id          INT PRIMARY KEY AUTO_INCREMENT,
                            series_name VARCHAR(50),
                            series_img  VARCHAR(255)    -- 车系主图
);

CREATE TABLE car_model (
                           id          INT PRIMARY KEY AUTO_INCREMENT,
                           series_id   INT NOT NULL,
                           model_name  VARCHAR(50),
                           base_price  INT,
                           model_img   VARCHAR(255),    -- 车型图片
                           FOREIGN KEY (series_id) REFERENCES car_series(id)
);

CREATE TABLE car_color (
                           id          INT PRIMARY KEY AUTO_INCREMENT,
                           series_id   INT NOT NULL,
                           color_name  VARCHAR(20),
                           extra_price INT,
                           color_hex   VARCHAR(7),
                           color_img   VARCHAR(255),    -- 颜色示例图
                           FOREIGN KEY (series_id) REFERENCES car_series(id)
);

CREATE TABLE car_interior (
                              id            INT PRIMARY KEY AUTO_INCREMENT,
                              series_id     INT NOT NULL,
                              interior_name VARCHAR(30),
                              extra_price   INT,
                              interior_img  VARCHAR(255),  -- 内饰图片
                              FOREIGN KEY (series_id) REFERENCES car_series(id)
);

CREATE TABLE car_option (
                            id          INT PRIMARY KEY AUTO_INCREMENT,
                            series_id   INT NOT NULL,
                            option_name VARCHAR(50),
                            extra_price INT,
                            description VARCHAR(100),
                            option_img  VARCHAR(255),    -- 选装图片
                            FOREIGN KEY (series_id) REFERENCES car_series(id)
);

-- 车系
INSERT INTO car_series (series_name, series_img) VALUES
                                                     ('奥迪A4', '/uploads/a4_series.jpg'),
                                                     ('奥迪A6', '/uploads/a6_series.jpg');

-- 奥迪A4 车型
INSERT INTO car_model (series_id, model_name, base_price, model_img) VALUES
                                                                         (1, 'A4 豪华版', 299800, '/uploads/a4_luxury.jpg'),
                                                                         (1, 'A4 尊贵版', 349800, '/uploads/a4_premium.jpg');

-- 奥迪A4 颜色
INSERT INTO car_color (series_id, color_name, extra_price, color_hex, color_img) VALUES
                                                                                     (1, '冰川白', 0, '#ffffff', '/uploads/a4_white.jpg'),
                                                                                     (1, '曜石黑', 2000, '#000000', '/uploads/a4_black.jpg'),
                                                                                     (1, '天云灰', 3000, '#888888', '/uploads/a4_gray.jpg');

-- 奥迪A4 内饰
INSERT INTO car_interior (series_id, interior_name, extra_price, interior_img) VALUES
                                                                                   (1, '标准织物', 0, '/uploads/a4_std_interior.jpg'),
                                                                                   (1, 'Nappa真皮', 15000, '/uploads/a4_leather_interior.jpg'),
                                                                                   (1, '碳纤维运动', 25000, '/uploads/a4_sport_interior.jpg');

-- 奥迪A4 选装项
INSERT INTO car_option (series_id, option_name, extra_price, description, option_img) VALUES
                                                                                          (1, '全景天窗', 8000, '双片式全景天窗', '/uploads/opt_panorama_a4.jpg'),
                                                                                          (1, '矩阵LED大灯', 12000, '智能远光灯系统', '/uploads/opt_matrix_led.jpg'),
                                                                                          (1, 'B&O音响系统', 5000, '12扬声器Bang&Olufsen', '/uploads/opt_bang_olufsen.jpg'),
                                                                                          (1, '座椅加热+通风', 3000, '前后排座椅加热/通风', '/uploads/opt_seat_heat.jpg'),
                                                                                          (1, '自适应巡航', 6000, 'ACC+L2级辅助驾驶', '/uploads/opt_acc.jpg');

-- 奥迪A6 车型
INSERT INTO car_model (series_id, model_name, base_price, model_img) VALUES
                                                                         (2, 'A6 豪华版', 419800, '/uploads/a6_luxury.jpg'),
                                                                         (2, 'A6 旗舰版', 499800, '/uploads/a6_flagship.jpg');

-- 奥迪A6 颜色
INSERT INTO car_color (series_id, color_name, extra_price, color_hex, color_img) VALUES
                                                                                     (2, '探戈红', 0, '#cc0000', '/uploads/a6_red.jpg'),
                                                                                     (2, '鎏金橙', 3000, '#ff6600', '/uploads/a6_orange.jpg'),
                                                                                     (2, '星际蓝', 5000, '#0044cc', '/uploads/a6_blue.jpg');

-- 奥迪A6 内饰
INSERT INTO car_interior (series_id, interior_name, extra_price, interior_img) VALUES
                                                                                   (2, '高级木纹', 0, '/uploads/a6_wood_interior.jpg'),
                                                                                   (2, 'Valcona真皮', 20000, '/uploads/a6_valcona.jpg'),
                                                                                   (2, 'Alcantara运动', 30000, '/uploads/a6_alcantara.jpg');

-- 奥迪A6 选装项
INSERT INTO car_option (series_id, option_name, extra_price, description, option_img) VALUES
                                                                                          (2, '空气悬架', 15000, '自适应高低软硬', '/uploads/opt_air_suspension.jpg'),
                                                                                          (2, '激光大灯', 18000, '激光矩阵式LED', '/uploads/opt_laser_light.jpg'),
                                                                                          (2, '后排娱乐屏', 8000, '双10寸头枕屏', '/uploads/opt_rear_entertainment.jpg'),
                                                                                          (2, '夜视系统', 12000, '红外夜视辅助', '/uploads/opt_night_vision.jpg');