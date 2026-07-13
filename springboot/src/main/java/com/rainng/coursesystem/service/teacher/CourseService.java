package com.rainng.coursesystem.service.teacher;

import com.rainng.coursesystem.dao.StudentCourseDAO;
import com.rainng.coursesystem.manager.teacher.CourseManager;
import com.rainng.coursesystem.model.entity.StudentCourseEntity;
import com.rainng.coursesystem.model.vo.request.TeacherCourseSelectedStudentVO;
import com.rainng.coursesystem.model.vo.request.TeacherStudentScoreVO;
import com.rainng.coursesystem.model.vo.response.ResultVO;
import com.rainng.coursesystem.model.vo.response.table.TeacherCourseItemVO;
import com.rainng.coursesystem.service.BaseService;
import com.rainng.coursesystem.util.LessonTimeConverter;
import org.springframework.stereotype.Service;

import java.util.List;

@Service("teacher_courseService")
public class CourseService extends BaseService {
    private final CourseManager manager;
    private final LessonTimeConverter lessonTimeConverter;

    private final StudentCourseDAO studentCourseDAO;

    public CourseService(CourseManager manager, LessonTimeConverter lessonTimeConverter, StudentCourseDAO studentCourseDAO) {
        this.manager = manager;
        this.lessonTimeConverter = lessonTimeConverter;
        this.studentCourseDAO = studentCourseDAO;
    }

    public ResultVO list() {
        Integer teacherId = getUserId();

        List<TeacherCourseItemVO> list = manager.listTeacherCourse(teacherId);
        for (TeacherCourseItemVO vo : list) {
            vo.setTime(lessonTimeConverter.covertTimePart(vo.getTime()));
        }

        return result(list);
    }

    public ResultVO listStudentCourseSelected(String courseName, String studentName) {
        Integer teacherId = getUserId();
        return result(manager.listStudentCourseSelected(teacherId, courseName, studentName));
    }

    public ResultVO removeStudentCourseSelected(TeacherCourseSelectedStudentVO vo) {

        StudentCourseEntity studentCourse = studentCourseDAO.getByCourseIdAndStudentId(vo.getCourseId(), vo.getStudentId());
        if (studentCourse == null) {
            return failedResult("没找到数据，该生可能已退选，请联系管理员");
        }

        if (studentCourse.getDailyScore() != null || studentCourse.getExamScore() != null || studentCourse.getScore() != null) {
            return failedResult("学生已获得成绩, 不能退选");
        }
        return result(manager.removeStudentCourseSelected(studentCourse.getId()));
    }

    public ResultVO getStudentCourseScoreList(TeacherStudentScoreVO vo) {
        return result(studentCourseDAO.selectionStudentCourseScoreList(vo, getUserId()));
    }
}
