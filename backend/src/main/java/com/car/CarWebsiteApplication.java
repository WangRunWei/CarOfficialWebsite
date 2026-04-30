package com.car;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 汽车官网应用主类
 *
 * @author Car Website Team
 * @since 2024-04-30
 */
@SpringBootApplication
@MapperScan("com.car.mapper")
public class CarWebsiteApplication {

    public static void main(String[] args) {
        SpringApplication.run(CarWebsiteApplication.class, args);
        System.out.println("========================================");
        System.out.println("汽车官网后端服务启动成功！");
        System.out.println("访问地址: http://localhost:8080/api");
        System.out.println("========================================");
    }
}
