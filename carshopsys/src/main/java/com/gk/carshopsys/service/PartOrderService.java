package com.gk.carshopsys.service;

import com.gk.carshopsys.pojo.PartOrder;
import com.gk.carshopsys.pojo.PartOrderImport;

import java.util.HashMap;
import java.util.List;

public interface PartOrderService {

    //批量新增库存
    public int addPartOrderByList(List<PartOrderImport> list);

    public List<PartOrder> findPartOrder(HashMap<String, String> params);

    public int addPartOrder(Long partid, Long custid, String empnum, Integer quantity, String state, String remarks);

    public int updatePartOrderById(PartOrder partOrder,Long quantity);

    //删除汽车订单
    public int delPartOrder(List<Integer> part);
}
