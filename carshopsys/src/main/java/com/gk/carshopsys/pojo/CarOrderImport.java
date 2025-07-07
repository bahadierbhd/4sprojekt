package com.gk.carshopsys.pojo;

import com.alibaba.excel.annotation.ExcelIgnore;
import com.alibaba.excel.annotation.ExcelProperty;
import com.gk.carshopsys.utils.CarConverter;
import com.gk.carshopsys.utils.CustConverter;
import com.gk.carshopsys.utils.EmpConverter;

public class CarOrderImport {
    @ExcelIgnore
    private Long id;

    @ExcelIgnore
    private String ordernum;

    @ExcelProperty(value = "汽车编号")
    private Long carid;

    @ExcelProperty(value = "员工编号")
    private Integer empid;
    @ExcelProperty(value = "客户编号")
    private Long custid;
    @ExcelIgnore
    private String create_time;
    @ExcelIgnore
    private String update_time;
    @ExcelProperty(value = "状态")
    private String state;
    @ExcelProperty(value = "备注")
    private String remarks;
    @ExcelProperty(value = "数量")
    private Integer quantity;

    public CarOrderImport() {
    }

    public CarOrderImport(Long id, String ordernum, Long carid, Integer empid, Long custid, String create_time, String update_time, String state, String remarks, Integer quantity) {
        this.id = id;
        this.ordernum = ordernum;
        this.carid = carid;
        this.empid = empid;
        this.custid = custid;
        this.create_time = create_time;
        this.update_time = update_time;
        this.state = state;
        this.remarks = remarks;
        this.quantity = quantity;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getOrdernum() {
        return ordernum;
    }

    public void setOrdernum(String ordernum) {
        this.ordernum = ordernum;
    }

    public Long getCarid() {
        return carid;
    }

    public void setCarid(Long carid) {
        this.carid = carid;
    }

    public Integer getEmpid() {
        return empid;
    }

    public void setEmpid(Integer empid) {
        this.empid = empid;
    }

    public Long getCustid() {
        return custid;
    }

    public void setCustid(Long custid) {
        this.custid = custid;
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

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }
}
