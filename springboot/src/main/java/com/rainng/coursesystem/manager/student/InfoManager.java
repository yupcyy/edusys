package com.rainng.coursesystem.manager.student;

import com.rainng.coursesystem.dao.StudentCourseDAO;
import com.rainng.coursesystem.dao.StudentDAO;
import com.rainng.coursesystem.manager.BaseManager;
import com.rainng.coursesystem.model.entity.StudentEntity;
import com.rainng.coursesystem.model.vo.response.StudentInfoVO;
import org.springframework.stereotype.Component;

@Component
public class InfoManager extends BaseManager {
    private final StudentDAO studentDAO;

    private final StudentCourseDAO studentCourseDAO;

    public InfoManager(StudentDAO studentDAO, StudentCourseDAO studentCourseDAO) {
        this.studentDAO = studentDAO;
        this.studentCourseDAO = studentCourseDAO;
    }

    public StudentInfoVO getStudentInfoByStudentId(Integer studentId) {
        StudentInfoVO studentInfo = studentDAO.getStudentInfoById(studentId);
        // 计算该生总均绩点
        // studentInfo.setGpa(studentDAO.getGpaByStudentId(studentId));
        studentInfo.setGpa(calculateGPA(studentId));

        return studentInfo;

    }

    public StudentEntity getStudentById(Integer studentId) {
        return studentDAO.get(studentId);
    }

    public int updateStudent(StudentEntity entity) {
        return studentDAO.update(entity);
    }

    public double calculateGPA(Integer studentId) {
        double gpa = studentCourseDAO.calculateStudentGPA(studentId);
        return gpa;
    }
}
