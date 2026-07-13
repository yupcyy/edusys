package com.rainng.coursesystem.controller.teacher;

import com.rainng.coursesystem.config.themis.annotation.Teacher;
import com.rainng.coursesystem.controller.BaseController;
import com.rainng.coursesystem.model.vo.request.StudentSelectCourseVO;
import com.rainng.coursesystem.model.vo.request.TeacherCourseSelectedStudentVO;
import com.rainng.coursesystem.model.vo.request.TeacherStudentScoreVO;
import com.rainng.coursesystem.model.vo.response.ResultVO;
import com.rainng.coursesystem.service.teacher.CourseService;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

@Teacher
@RequestMapping("/teacher/course")
@RestController("teacher_courseController")
public class CourseController extends BaseController {
    private final CourseService service;

    public CourseController(CourseService service) {
        this.service = service;
    }

    @RequestMapping("/list")
    public ResultVO list() {
        return service.list();
    }

    @GetMapping("/student/list")
    public ResultVO listStudentCourseSelected(String courseName, String studentName) {
        return service.listStudentCourseSelected(courseName,studentName);
    }

    @PostMapping("/student/remove")
    public ResultVO removeStudentCourseSelected(@RequestBody @Validated TeacherCourseSelectedStudentVO vo) {
        return service.removeStudentCourseSelected(vo);
    }

    @PostMapping("/student/score")
    public ResultVO getStudentCourseScoreList(@RequestBody @Validated TeacherStudentScoreVO vo) {
        return service.getStudentCourseScoreList(vo);
    }
}
