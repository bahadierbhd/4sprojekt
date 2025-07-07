package com.gk.carshopsys.utils;

import com.alibaba.excel.converters.Converter;
import com.alibaba.excel.enums.CellDataTypeEnum;
import com.alibaba.excel.metadata.GlobalConfiguration;
import com.alibaba.excel.metadata.data.WriteCellData;
import com.alibaba.excel.metadata.property.ExcelContentProperty;
import com.gk.carshopsys.pojo.Car;
import com.gk.carshopsys.pojo.CarOrder;


public class CarOrderConverter implements Converter<CarOrder> {

    @Override
    public Class supportJavaTypeKey() {
        return CarOrder.class;
    }

    @Override
    public CellDataTypeEnum supportExcelTypeKey() {
        return CellDataTypeEnum.STRING;
    }

    @Override
    public WriteCellData<?> convertToExcelData(CarOrder value, ExcelContentProperty contentProperty, GlobalConfiguration globalConfiguration) throws Exception {
        return new WriteCellData(value.getOrdernum());
    }
}
