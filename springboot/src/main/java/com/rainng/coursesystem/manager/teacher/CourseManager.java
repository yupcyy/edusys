package com.rainng.coursesystem.manager.teacher;

import com.rainng.coursesystem.config.themis.annotation.Student;
import com.rainng.coursesystem.dao.StudentCourseDAO;
import com.rainng.coursesystem.dao.TeacherDAO;
import com.rainng.coursesystem.manager.BaseManager;
import com.rainng.coursesystem.model.entity.StudentCourseEntity;
import com.rainng.coursesystem.model.vo.request.TeacherCourseSelectedStudentVO;
import com.rainng.coursesystem.model.vo.response.table.TeacherCourseItemVO;
import com.rainng.coursesystem.model.vo.response.table.TeacherCourseStudentSelectedItemVO;
import org.springframework.stereotype.Component;

import java.util.List;

@Component("teacher_CourseManager")
public class CourseManager extends BaseManager {
    private final TeacherDAO teacherDAO;

    private final StudentCourseDAO studentCourseDAO;

    public CourseManager(TeacherDAO teacherDAO, StudentCourseDAO studentCourseDAO) {
        this.teacherDAO = teacherDAO;
        this.studentCourseDAO = studentCourseDAO;
    }

    public List<TeacherCourseItemVO> listTeacherCourse(Integer teacherId) {
        return teacherDAO.listTeacherCourse(teacherId);
    }

    public List<TeacherCourseStudentSelectedItemVO> listStudentCourseSelected(Integer teacherId,String courseName, String studentName) {
        return studentCourseDAO.listTeacherCourseStudentSelected(teacherId,courseName,studentName);
    }

    public Integer removeStudentCourseSelected(Integer studentCourseId) {
        return studentCourseDAO.delete(studentCourseId);
    }
}
