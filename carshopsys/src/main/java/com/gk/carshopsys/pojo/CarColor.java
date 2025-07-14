package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarColor {
    private Integer id;
    private Integer series_id;
    private String color_name;
    private Integer extra_price;
    private String color_hex;
    private String color_img;

    public int getExtraPrice() {
        return extra_price;
    }
}