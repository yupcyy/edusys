package com.rainng.coursesystem.util;

public class GradePointUtils {
    /**
     * 将成绩分数转换为对应的绩点。
     *
     * @param score 成绩分数
     * @return 对应的绩点
     */
    public static double convertScoreToGradePoint(int score) {
        if (score < 0 || score > 100) {
            throw new IllegalArgumentException("Score must be between 0 and 100.");
        }

        if (score < 60) {
            return 0.0;
        } else if (score < 70) {
            return 1.0;
        } else if (score < 80) {
            return 2.0;
        } else if (score < 90) {
            return 3.0;
        } else {
            return 4.0;
        }
    }
}
