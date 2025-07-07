package com.gk.carshopsys;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration;
import org.springframework.boot.autoconfigure.jdbc.DataSourceTransactionManagerAutoConfiguration;

@SpringBootApplication
public class CarshopsysApplication {

    public static void main(String[] args) {
        SpringApplication.run(CarshopsysApplication.class, args);
    }

}
