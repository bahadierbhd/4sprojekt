package com.gk.carshopsys.utils;

import com.alibaba.excel.context.AnalysisContext;
import com.alibaba.excel.event.AnalysisEventListener;
import com.gk.carshopsys.dao.CarOrderDao;
import com.gk.carshopsys.pojo.AfterOrderImport;
import com.gk.carshopsys.pojo.CarOrderImport;
import com.gk.carshopsys.service.AfterOrderService;
import com.gk.carshopsys.service.CarOrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.stereotype.Component;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;


public class AfterOrderDataListener extends AnalysisEventListener<AfterOrderImport> {


    private AfterOrderService afterorderService;

    public AfterOrderDataListener(AfterOrderService afterorderService) {
        this.afterorderService = afterorderService;
    }

    /**
     * 每隔5条存储数据库，实际使用中可以3000条，然后清理list ，方便内存回收
     */
    private static final int BATCH_COUNT = 5;
    List<AfterOrderImport> list = new ArrayList<AfterOrderImport>();

    @Override
    public void invoke(AfterOrderImport data, AnalysisContext context) {
        System.out.println("解析到一条数据:{}"+data.toString());

        String now = new Date(System.currentTimeMillis()).toString();
        data.setCreate_time(now);
        data.setUpdate_time(now);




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
            afterorderService.addAfterOrderByList(list);
        }
        System.out.println("存储数据库成功！");
    }

}
