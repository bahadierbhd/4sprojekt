package com.gk.carshopsys.service;

import com.gk.carshopsys.pojo.Cust;
import com.gk.carshopsys.pojo.Emp;

import java.util.List;


public interface CustService {

    //批量插入数据
    public int addCustByList(List<Cust> list);

    //查询客户
    public List<Cust> findCust(Cust cust);

    //添加客户
    public int addCust(Cust cust);

    //更新客户
    public int updateCust(Cust cust);

    //删除客户
    public int delCust(List<Integer> idist);
}
