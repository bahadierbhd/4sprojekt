package com.gk.carshopsys.pojo;

import lombok.Data;

@Data
public class CarInterior {
    private Integer id;
    private Integer seriesId;
    private String interiorName;
    private Integer extraPrice;
    private String interiorImg;
}
