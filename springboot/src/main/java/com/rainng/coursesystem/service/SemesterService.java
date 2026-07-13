package com.rainng.coursesystem.service;

import com.rainng.coursesystem.dao.SemesterDAO;
import com.rainng.coursesystem.model.vo.response.ResultVO;
import org.springframework.stereotype.Service;

@Service
public class SemesterService extends BaseService{

    private final SemesterDAO semesterDAO;

    public SemesterService(SemesterDAO semesterDAO) {
        this.semesterDAO = semesterDAO;
    }

    public ResultVO list() {
        return result(semesterDAO.list());
    }
}
