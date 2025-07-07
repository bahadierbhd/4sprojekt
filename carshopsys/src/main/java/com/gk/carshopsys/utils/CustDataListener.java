package com.gk.carshopsys.utils;

import com.alibaba.excel.context.AnalysisContext;
import com.alibaba.excel.event.AnalysisEventListener;
import com.gk.carshopsys.pojo.Cust;
import com.gk.carshopsys.pojo.Emp;
import com.gk.carshopsys.service.CustService;
import com.gk.carshopsys.service.EmpService;
import org.springframework.util.CollectionUtils;

import java.util.ArrayList;
import java.util.List;


public class CustDataListener extends AnalysisEventListener<Cust> {

    private CustService custService;

    public CustDataListener(CustService custService) {
        this.custService = custService;
    }

    /**
     * 每隔5条存储数据库，实际使用中可以3000条，然后清理list ，方便内存回收
     */
    private static final int BATCH_COUNT = 5;
    List<Cust> list = new ArrayList<Cust>();

    @Override
    public void invoke(Cust data, AnalysisContext context) {
        System.out.println("解析到一条数据:{}"+data.toString());
        list.add(data);
        if (list.size() >= BATCH_COUNT) {
            saveData();
            list.clear();
        }
    }

    @Override
    public void doAfterAllAnalysed(AnalysisContext context) {
        saveData();
        System.out.println("所有数据解析完成！");
    }

    /**
     * 加上存储数据库
     */
    private void saveData() {
        System.out.println("{}条数据，开始存储数据库！"+list.size());
        if (!CollectionUtils.isEmpty(list)) {
            custService.addCustByList(list);
        }
        System.out.println("存储数据库成功！");
    }

}
