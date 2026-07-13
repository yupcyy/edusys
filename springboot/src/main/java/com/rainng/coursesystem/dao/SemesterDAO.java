package com.rainng.coursesystem.dao;

import com.rainng.coursesystem.dao.mapper.SemesterMapper;
import com.rainng.coursesystem.model.entity.SemesterEntity;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class SemesterDAO extends BaseDAO{

    private final SemesterMapper mapper;

    public SemesterDAO(SemesterMapper mapper) {
        this.mapper = mapper;
    }

    public List<SemesterEntity> list() {

        List<SemesterEntity> list = mapper.selectList(null);
        return list;
    }
}
