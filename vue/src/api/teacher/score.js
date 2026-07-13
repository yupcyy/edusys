import { post } from "@/common/ajax";

export const getStudentScoreList = (courseName, studentName, semesterName) =>
  post("/teacher/course/student/score", {
    courseName,
    studentName,
    semesterName
  });
