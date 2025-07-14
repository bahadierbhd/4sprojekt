package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarSeries {
    private Integer id;
    private String seriesName;
    private String seriesImg;

}