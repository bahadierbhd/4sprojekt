package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarOption {
    private Integer id;
    private Integer series_id;
    private String option_name;
    private Integer extra_price;
    private String description;
    private String option_img;

    public int getExtraPrice() {
        return extra_price;
    }
}