package com.gk.carshopsys.pojo;

import lombok.Data;

@Data
public class CarModel {
    private Integer id;
    private Integer seriesId;
    private String modelName;
    private Integer basePrice;
    private String modelImg;
}