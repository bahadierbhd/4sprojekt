package com.gk.carshopsys.service;

import com.gk.carshopsys.pojo.Part;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface PartService {
    //批量新增库存
    public int addPartByList(List<Part> list);

    //查询配件
    public List<Part> findPart(Part part,String low_price_s, String hight_price_s);

    //添加配件
    public int addPart(Part part);

    //更新配件
    public int updatePart(Part part);

    //删除配件
    public int delPart(List<Integer> part_list);
}
