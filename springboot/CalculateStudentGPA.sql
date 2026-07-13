CREATE DEFINER=`root`@`localhost` PROCEDURE `CalculateStudentGPA`(IN student_id INT, OUT gpa DOUBLE)
BEGIN
    -- 声明变量用于存储总学分绩点和总学分
    DECLARE total_credit_points DOUBLE DEFAULT 0;
    DECLARE total_credits INT DEFAULT 0;

    -- 计算总学分绩点和总学分
    SELECT 
        SUM(rsc.sc_grade_point * rc.course_credit),
        SUM(rc.course_credit)
    INTO 
        total_credit_points,
        total_credits
    FROM 
        rc_student_course rsc
    JOIN 
        rc_course rc ON rsc.sc_course_id = rc.course_id
    WHERE 
        rsc.sc_student_id = student_id;

    -- 计算总均绩点
    IF total_credits > 0 THEN
        SET gpa = total_credit_points / total_credits;
    ELSE
        SET gpa = 0;
    END IF;
		
		SELECT IFNULL(gpa,0);
END