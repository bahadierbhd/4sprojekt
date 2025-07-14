package com.gk.carshopsys.pojo;

import lombok.Data;

@Data
public class CarColor {
    private Integer id;
    private Integer seriesId;
    private String colorName;
    private Integer extraPrice;
    private String colorHex;
    private String colorImg;
}