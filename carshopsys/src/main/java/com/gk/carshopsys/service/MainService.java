package com.gk.carshopsys.service;


import java.util.HashMap;
import java.util.List;
import java.util.Map;

public interface MainService {
    //员工总数
    public Long findEmpCount();

    //客户总数
    public Long findCustCount();

    //本月订单总数
    public Long findOrderCount();

    //本月收入总数
    public Long findincomeCount();

    //查询地区分布数量
    public List<Map> findAddressNum();

    //查询销量排行
    public List<Map> findCarSales();
}
