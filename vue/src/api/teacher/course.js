import * as ajax from "../../common/ajax";

export const list = () => ajax.pureGet("/teacher/course/list");

/**
 * 获取课程下的选课学生
 */
export const selectedCourseStudentList = (courseName, studentName) =>
  ajax.pureGet(
    "/teacher/course/student/list?courseName=" +
      courseName +
      "&studentName=" +
      studentName
  );

// 删除选课学生
export const deleteSelectedCourseStudent = (courseId, studentId) =>
  ajax.post("/teacher/course/student/remove",{
    courseId,
    studentId
  });
