package com.gk.carshopsys.pojo;

import com.alibaba.excel.annotation.ExcelIgnore;
import com.alibaba.excel.annotation.ExcelProperty;
import com.gk.carshopsys.utils.CarOrderConverter;
import com.gk.carshopsys.utils.EmpConverter;

public class AfterOrderImport {
    @ExcelIgnore
    private Long id;
    @ExcelIgnore
    private Long carid;
    @ExcelProperty(value = "订单号")
    private String afterordernum;
    @ExcelProperty(value = "汽车订单号")
    private String carordernum;
    @ExcelProperty(value = "车牌号")
    private String carno;
    @ExcelProperty(value = "服务内容")
    private String service;
    @ExcelProperty(value = "价格")
    private Integer price;
    @ExcelProperty(value = "员工序号")
    private Integer empid;
    @ExcelProperty(value = "状态")
    private String state;
    @ExcelIgnore
    private String create_time;
    @ExcelIgnore
    private String update_time;
    @ExcelProperty(value = "备注")
    private String afterremarks;


    public AfterOrderImport() {
    }

    public AfterOrderImport(Long id, Long carid, String afterordernum, String carordernum, String carno, String service, Integer price, Integer empid, String state, String create_time, String update_time, String afterremarks) {
        this.id = id;
        this.carid = carid;
        this.afterordernum = afterordernum;
        this.carordernum = carordernum;
        this.carno = carno;
        this.service = service;
        this.price = price;
        this.empid = empid;
        this.state = state;
        this.create_time = create_time;
        this.update_time = update_time;
        this.afterremarks = afterremarks;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getCarid() {
        return carid;
    }

    public void setCarid(Long carid) {
        this.carid = carid;
    }

    public String getAfterordernum() {
        return afterordernum;
    }

    public void setAfterordernum(String afterordernum) {
        this.afterordernum = afterordernum;
    }

    public String getCarno() {
        return carno;
    }

    public void setCarno(String carno) {
        this.carno = carno;
    }

    public String getService() {
        return service;
    }

    public void setService(String service) {
        this.service = service;
    }

    public Integer getPrice() {
        return price;
    }

    public void setPrice(Integer price) {
        this.price = price;
    }

    public Integer getEmpid() {
        return empid;
    }

    public void setEmpid(Integer empid) {
        this.empid = empid;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getCreate_time() {
        return create_time;
    }

    public void setCreate_time(String create_time) {
        this.create_time = create_time;
    }

    public String getUpdate_time() {
        return update_time;
    }

    public void setUpdate_time(String update_time) {
        this.update_time = update_time;
    }

    public String getAfterremarks() {
        return afterremarks;
    }

    public void setAfterremarks(String afterremarks) {
        this.afterremarks = afterremarks;
    }

    public String getCarordernum() {
        return carordernum;
    }

    public void setCarordernum(String carordernum) {
        this.carordernum = carordernum;
    }
}
