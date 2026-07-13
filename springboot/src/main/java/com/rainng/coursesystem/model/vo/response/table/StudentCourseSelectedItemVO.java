package com.rainng.coursesystem.model.vo.response.table;

import lombok.Data;

@Data
public class StudentCourseSelectedItemVO {
    private Integer studentCourseId;
    private Integer courseId;
    private String courseName;
    private String teacherName;
    private Integer credit;
    private Integer dailyScore;
    private Integer examScore;
    private Integer score;
    private Double gradePoint;
    private Integer courseMaxSize;
    private String rangeAndCourseSize;
}
