package com.gk.carshopsys.service;

import com.gk.carshopsys.dao.SysLogDao;
import com.gk.carshopsys.pojo.SysLog;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class LogServiceImpl implements LogService {
    @Autowired
    SysLogDao sysLogDao;
    @Override
    public List<SysLog> findLog() {
        return sysLogDao.findlog();
    }
}
