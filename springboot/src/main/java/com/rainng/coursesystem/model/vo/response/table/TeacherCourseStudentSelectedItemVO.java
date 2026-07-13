package com.rainng.coursesystem.model.vo.response.table;


import lombok.Data;

@Data
public class TeacherCourseStudentSelectedItemVO {
    private Integer courseId;
    private String courseName;
    private Integer studentId;
    private String studentName;
    private Integer credit;
}
