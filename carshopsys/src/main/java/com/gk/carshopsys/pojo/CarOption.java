package com.gk.carshopsys.pojo;

import lombok.Data;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Data
public class CarOption {
    private Integer id;
    private Integer seriesId;
    private String optionName;
    private Integer extraPrice;
    private String description;
    private String optionImg;
}