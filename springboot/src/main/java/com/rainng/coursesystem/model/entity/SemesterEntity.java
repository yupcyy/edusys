package com.rainng.coursesystem.model.entity;

import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 学期实体
 */
@Data
@TableName("rc_semester")
public class SemesterEntity {
    private Integer semesterId;
    private String semesterName;
}
