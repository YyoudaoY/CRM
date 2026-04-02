package com.crm;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * CRM系统主启动类
 */
@SpringBootApplication
@MapperScan("com.crm.mapper")
public class CrmApplication {
    public static void main(String[] args) {
        SpringApplication.run(CrmApplication.class, args);
        System.out.println("=================================");
        System.out.println("CRM系统启动成功！");
        System.out.println("=================================");
    }
}
