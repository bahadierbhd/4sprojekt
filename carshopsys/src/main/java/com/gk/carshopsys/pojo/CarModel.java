package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarModel {
    private Integer id;
    private Integer seriesId;
    private String modelName;
    private Integer basePrice;
    private String modelImg;


}