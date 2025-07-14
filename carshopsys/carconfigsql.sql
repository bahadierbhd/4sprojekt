-- 车型表
CREATE TABLE car_model (
                           id          INT PRIMARY KEY AUTO_INCREMENT,
                           model_name  VARCHAR(50),
                           base_price  INT
);

-- 颜色表
CREATE TABLE car_color (
                           id          INT PRIMARY KEY AUTO_INCREMENT,
                           color_name  VARCHAR(20),
                           extra_price INT,
                           color_hex   VARCHAR(7)
);

-- 内饰表
CREATE TABLE car_interior (
                              id              INT PRIMARY KEY AUTO_INCREMENT,
                              interior_name   VARCHAR(30),
                              extra_price     INT
);

-- 选装配置表
CREATE TABLE car_option (
                            id          INT PRIMARY KEY AUTO_INCREMENT,
                            option_name VARCHAR(50),
                            extra_price INT,
                            description VARCHAR(100)
);