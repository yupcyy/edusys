package com.rainng.coursesystem.controller;

import com.rainng.coursesystem.model.vo.response.ResultVO;
import com.rainng.coursesystem.service.SemesterService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/semester")
public class SemesterController extends BaseController{

    private final SemesterService service;

    public SemesterController(SemesterService service)
    {
        this.service = service;
    }
    @GetMapping("/list")
    public ResultVO list()
    {
        return service.list();
    }
}
