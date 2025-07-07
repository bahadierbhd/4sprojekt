package com.gk.carshopsys.controller;

import com.alibaba.excel.EasyExcel;
import com.gk.carshopsys.annotation.Log;
import com.gk.carshopsys.pojo.CarOrder;
import com.gk.carshopsys.pojo.CarOrderImport;
import com.gk.carshopsys.pojo.PartOrder;
import com.gk.carshopsys.pojo.PartOrderImport;
import com.gk.carshopsys.service.CarOrderService;
import com.gk.carshopsys.service.PartOrderService;
import com.gk.carshopsys.utils.CarOrderDataListener;
import com.gk.carshopsys.utils.ExcelUtils;
import com.gk.carshopsys.utils.PartOrderDataListener;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributesModelMap;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class PartOrderController {
    @Autowired
    PartOrderService partOrderService;

    //Excel参数
    private HashMap<String,String> param;


    //excel传参
    @PostMapping("/partorderlist/excelparamset")
    @ResponseBody
    public void excelset(@RequestBody HashMap<String,String> params){
        param= params;
    }


    //excel下载
    @Log("导出配件订单")
    @GetMapping("/partorderlist/excelexport")
    @ResponseBody
    public String excelexport(HttpServletResponse response) throws Exception {
        ExcelUtils.export2Web(response, "配件订单表", "订单信息",PartOrder.class,partOrderService.findPartOrder(param));
        return "success";
    }

    // easyexcel上传文件
    @Log("导入配件订单")
    @PostMapping("/partorderlist/excelimport")
    public String upload(MultipartFile file, RedirectAttributesModelMap model) throws IOException {
        EasyExcel.read(file.getInputStream(), PartOrderImport.class, new PartOrderDataListener(partOrderService)).sheet().doRead();
        return "redirect:/partorderlist";
    }


    @RequestMapping("/partorderlist")
    public String toPartOrder(){
        return "partorderlist";
    }

    @Log("查询配件订单")
    @RequestMapping("/partorderlist/query")
    @ResponseBody
    public List<PartOrder> quryPartOrderList(@RequestBody HashMap<String,String> params){

        return partOrderService.findPartOrder(params);
    }

    @Log("添加配件订单")
    @RequestMapping("/partorderlist/add")
    public String addPartOrder(@RequestParam("add_partid") Long partid,
                              @RequestParam("add_custid") Long custid,
                              @RequestParam("add_empnum") String empnum,
                              @RequestParam("add_quantity") Integer quantity,
                              @RequestParam("add_state") String state,
                              @RequestParam("add_remarks") String remarks, RedirectAttributesModelMap model){



        int result = partOrderService.addPartOrder(partid,custid,empnum,quantity,state,remarks);

        if (result==-1){
            model.addFlashAttribute("addmsg","添加失败，配件不存在");
            return "redirect:/partorderlist";
        }
        if (result==-2){
            model.addFlashAttribute("addmsg","添加失败，客户不存在");
            return "redirect:/partorderlist";
        }
        if (result==-3){
            model.addFlashAttribute("addmsg","添加失败，员工不存在");
            return "redirect:/partorderlist";
        }
        if (result==-4){
            model.addFlashAttribute("addmsg","添加失败，库存不足");
            return "redirect:/partorderlist";

        }
        if (result==1){
            model.addFlashAttribute("addmsg","添加订单成功");
            return "redirect:/partorderlist";
        }else{
            model.addFlashAttribute("addmsg","添加订单失败，未知错误");
            return "redirect:/partorderlist";
        }



    }

    @Log("更新配件订单")
    @RequestMapping("/partorderlist/update")
    public String updatePartOrder(@RequestParam("update_id") Long id,
                                  @RequestParam("update_state") String state,
                                  @RequestParam("update_remarks") String remarks,
                                  @RequestParam("update_quantity") Long quantity,
                                  @RequestParam("update_partid") Long partid, RedirectAttributesModelMap model){
        PartOrder partOrder = new PartOrder();
        partOrder.setId(id);
        partOrder.setRemarks(remarks);
        partOrder.setPartid(partid);
        if(state.equals("取消订单")){
            partOrder.setState("已取消");
        }else{
            partOrder.setState(state);
        }
        int result = partOrderService.updatePartOrderById(partOrder,quantity);

        if (result==1){
            model.addFlashAttribute("addmsg","修改订单成功");
            return "redirect:/partorderlist";
        }else{
            model.addFlashAttribute("addmsg","修改订单失败，未知错误");
            return "redirect:/partorderlist";
        }

    }

    //批量删除订单
    //订单批量删除
    @Log("删除配件订单")
    @ResponseBody
    @RequestMapping("/partorderlist/del")
    public Map<String,Integer> partorderlistdel(@RequestBody List<Integer> ids){
        int result = partOrderService.delPartOrder(ids);
        Map<String,Integer> map = new HashMap<>();
        map.put("code",result);
        return map;
    }


}
