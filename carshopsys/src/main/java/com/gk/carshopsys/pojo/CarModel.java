package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarModel {
    private Integer id;
    private Integer series_id;
    private String model_name;
    private Integer base_price;
    private String model_img;


    public int getBasePrice() {
        return base_price;
    }
}