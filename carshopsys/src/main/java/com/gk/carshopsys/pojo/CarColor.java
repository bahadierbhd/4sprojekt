package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarColor {
    private Integer id;
    private Integer seriesId;
    private String colorName;
    private Integer extraPrice;
    private String colorHex;
    private String colorImg;
}