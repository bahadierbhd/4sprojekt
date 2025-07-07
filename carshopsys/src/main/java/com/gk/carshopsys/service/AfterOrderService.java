package com.gk.carshopsys.service;

import com.gk.carshopsys.pojo.AfterOrder;
import com.gk.carshopsys.pojo.AfterOrderImport;
import com.gk.carshopsys.pojo.CarOrder;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.HashMap;
import java.util.List;

public interface AfterOrderService {
    //批量新增库存
    public int addAfterOrderByList(List<AfterOrderImport> list);

    public List<CarOrder> findAfterOrder(HashMap<String, String> params);

    public int addAfterOrder(String carorder,String carno,String empnum,String service,Integer price,String state,String remarks);

    public int updateAfterOrderById(AfterOrder afterOrder);

    public int delAfterOrder(List<Integer> afterorder);
}
