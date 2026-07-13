package com.rainng.coursesystem.manager.student;

import com.rainng.coursesystem.dao.CourseDAO;
import com.rainng.coursesystem.dao.StudentCourseDAO;
import com.rainng.coursesystem.manager.BaseManager;
import com.rainng.coursesystem.model.bo.StudentCourseRangeBO;
import com.rainng.coursesystem.model.entity.StudentCourseEntity;
import com.rainng.coursesystem.model.vo.response.table.StudentCourseSelectedItemVO;
import com.rainng.coursesystem.service.admin.StudentCourseService;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Component("student_CourseManager")
public class CourseManager extends BaseManager {
    private final StudentCourseDAO studentCourseDAO;
    private final CourseDAO courseDAO;
    private final StudentCourseService studentCourseService;

    public CourseManager(StudentCourseDAO studentCourseDAO, CourseDAO courseDAO, StudentCourseService studentCourseService) {
        this.studentCourseDAO = studentCourseDAO;
        this.courseDAO = courseDAO;
        this.studentCourseService = studentCourseService;
    }

    public StudentCourseEntity getStudentCourseById(Integer studentCourseId) {
        return studentCourseDAO.get(studentCourseId);
    }

    @Transactional
    public void deleteStudentCourse(StudentCourseEntity studentCourseEntity) {
        courseDAO.decreaseSelectedCount(studentCourseEntity.getCourseId());
        studentCourseDAO.delete(studentCourseEntity.getId());
    }

    public List<StudentCourseSelectedItemVO> listStudentCourseSelected(Integer studentId) {
        List<StudentCourseSelectedItemVO> vos = studentCourseDAO.listStudentCourseSelected(studentId);
        vos.forEach(vo -> {
            List<StudentCourseRangeBO> boList = studentCourseDAO.listStudentCourseRange(vo.getCourseId());
            for (StudentCourseRangeBO bo : boList) {
                if (bo.getStudentId().equals(studentId)) {
                    vo.setRangeAndCourseSize(bo.getRange() + " / " + vo.getCourseMaxSize());
                    break;
                }
            }
        });

        return vos;
    }
}
