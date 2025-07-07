package com.gk.carshopsys.service;


import com.gk.carshopsys.pojo.Emp;
import com.gk.carshopsys.pojo.SysLog;
import org.springframework.stereotype.Service;

import java.util.List;


public interface LogService {
    public List<SysLog> findLog();
}
