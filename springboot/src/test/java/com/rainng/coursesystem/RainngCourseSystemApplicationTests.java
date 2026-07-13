package com.rainng.coursesystem;

import com.rainng.coursesystem.dao.StudentDAO;
import com.rainng.coursesystem.dao.TeacherDAO;
import com.rainng.coursesystem.model.entity.StudentEntity;
import com.rainng.coursesystem.service.UserService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
class RainngCourseSystemApplicationTests {

    @Autowired
    UserService userService;

    @Test
    void contextLoads() {
        String s = userService.computePasswordHash("123");
        System.out.println(s);
    }
}
