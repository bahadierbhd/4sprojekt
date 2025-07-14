package com.gk.carshopsys.controller;

import com.gk.carshopsys.dao.CarConfigMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.ui.Model;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/car-config")
@RequiredArgsConstructor
public class CarConfigController {

    private final CarConfigMapper carConfigMapper;

    /* 步骤1：选择车系（展示所有车系） */
    @GetMapping
    public String seriesList(Model model) {
        model.addAttribute("seriesList", carConfigMapper.findAllSeries());
        return "car-config-series";  // templates/car-config-series.html
    }

    /* 步骤2：进入某车系的选配页（根据 seriesId 加载所有数据） */
    @GetMapping("/{seriesId}")
    public String configPage(@PathVariable Integer seriesId,
                             Model model) {
        model.addAttribute("models",   carConfigMapper.findModelsBySeries(seriesId));
        model.addAttribute("colors",   carConfigMapper.findColorsBySeries(seriesId));
        model.addAttribute("interiors",carConfigMapper.findInteriorsBySeries(seriesId));
        model.addAttribute("options",  carConfigMapper.findOptionsBySeries(seriesId));
        model.addAttribute("series",   carConfigMapper.findAllSeries()
                .stream()
                .filter(s -> s.getId().equals(seriesId))
                .findFirst()
                .orElse(null));
        return "car-config";  // templates/car-config.html
    }
}