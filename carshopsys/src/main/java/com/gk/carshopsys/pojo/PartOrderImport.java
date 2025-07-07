package com.gk.carshopsys.pojo;

import com.alibaba.excel.annotation.ExcelIgnore;
import com.alibaba.excel.annotation.ExcelProperty;
import com.gk.carshopsys.utils.CustConverter;
import com.gk.carshopsys.utils.EmpConverter;
import com.gk.carshopsys.utils.PartConverter;


public class PartOrderImport {
    @ExcelIgnore
    private Long id;
    @ExcelIgnore
    private String ordernum;
    @ExcelProperty(value = "配件序号")
    private Long partid;
    @ExcelProperty(value = "员工序号")
    private Integer empid;
    @ExcelProperty(value = "客户序号")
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


    public PartOrderImport() {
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

    public Long getPartid() {
        return partid;
    }

    public void setPartid(Long partid) {
        this.partid = partid;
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
