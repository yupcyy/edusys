package com.rainng.coursesystem.dao.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.rainng.coursesystem.model.bo.StudentCourseRangeBO;
import com.rainng.coursesystem.model.entity.StudentCourseEntity;
import com.rainng.coursesystem.model.vo.request.TeacherStudentScoreVO;
import com.rainng.coursesystem.model.vo.response.table.*;
import org.apache.ibatis.annotations.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface StudentCourseMapper extends BaseMapper<StudentCourseEntity> {

    Integer count(@Param("className") String className, @Param("courseName") String courseName, @Param("studentName") String studentName);

    IPage<StudentCourseItemVO> getPage(IPage<StudentCourseItemVO> page, @Param("className") String className, @Param("courseName") String courseName, @Param("studentName") String studentName);

    Integer countTeacherGrade(@Param("teacherId") Integer teacherId, @Param("courseName") String courseName, @Param("studentName") String studentName);

    IPage<TeacherGradeItemVO> getTeacherGradePage(IPage<TeacherGradeItemVO> page, @Param("teacherId") Integer teacherId, @Param("courseName") String courseName, @Param("studentName") String studentName);

    List<StudentCourseSelectedItemVO> listStudentCourseSelected(Integer studentId);

    List<StudentExamItemVO> listStudentExam(Integer studentId);

    Integer countStudentCourseSelectedByTimePart(@Param("studentId") Integer studentId, @Param("timePart") String timePart);

    List<TimetableItemVO> listStudentTimetable(Integer studentId);

    List<TeacherCourseStudentSelectedItemVO> listTeacherCourseStudentSelected(@Param("teacherId") Integer teacherId, @Param("courseName") String courseName, @Param("studentName") String studentName);

    List<StudentCourseItemVO> getStudentCourseScoreList(@Param("vo") TeacherStudentScoreVO vo, @Param("teacherId") Integer teacherId);

    /**
     * 调用存储过程计算学生总均绩点
     *
     * @param studentId 学生 ID
     * @param gpa       总均绩点，使用 out 参数接收
     */
    Double calculateStudentGPA(@Param("student_id") Integer studentId);

    List<StudentCourseRangeBO> listStudentCourseRange(Integer courseId);
}
