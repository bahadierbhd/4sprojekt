package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarInterior {
    private Integer id;
    private Integer seriesId;
    private String interiorName;
    private Integer extraPrice;
    private String interiorImg;
}
