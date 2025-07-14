package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarInterior {
    private Integer id;
    private Integer series_id;
    private String interior_name;
    private Integer extra_price;
    private String interior_img;

    public int getExtraPrice() {
        return extra_price;
    }
}
