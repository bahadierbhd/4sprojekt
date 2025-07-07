package com.gk.carshopsys.service;

import com.gk.carshopsys.pojo.Car;

import java.util.List;

public interface CarService {

    //批量新增库存
    public int addCarByList(List<Car> list);

    //查询汽车
    public List<Car> findCar(Car car,String low_price,String hight_price);

    //添加汽车
    public int addCar(Car car);

    //更新汽车
    public int updateCar(Car car);

    //删除汽车
    public int delCar(List<Integer> car);
}
