<template>
  <div class="course-wrap">
    <div class="crumbs">
      <el-breadcrumb separator="/">
        <el-breadcrumb-item>
          <i class="el-icon-fa fa-edit"></i> 选课学生
        </el-breadcrumb-item>
      </el-breadcrumb>
    </div>
    <div class="container">
      <div class="query-form">
        <el-row :gutter="20" type="flex" justify="end">
          <el-col :span="3">
            <el-input
              @keyup.enter.native="getList"
              placeholder="课程名"
              v-model="queryForm.courseName"
            />
          </el-col>
          <el-col :span="3">
            <el-input
              @keyup.enter.native="getList"
              placeholder="学生名"
              v-model="queryForm.studentName"
            />
          </el-col>
          <el-col :span="6">
            <el-button @click="getList" icon="el-icon-search" type="primary">搜索</el-button>
            <el-button @click="reset" icon="el-icon-refresh" type="primary">重置</el-button>
          </el-col>
        </el-row>
      </div>

      <div class="table">
        <el-table :data="tableData" stripe>
          <el-table-column label="学生ID" prop="studentId" />
          <el-table-column label="课程名" prop="courseName" />
          <el-table-column label="学分" prop="credit" />
          <el-table-column label="学生姓名" prop="studentName" />
          <el-table-column align="center" label="操作" width="200px">
            <template slot-scope="scope">
              <el-button
                @click="deleteItem(scope.row.courseId, scope.row.studentId)"
                size="mini"
                type="danger"
                :disabled="isButtonDisabled"
              >退选
              </el-button>
            </template>
          </el-table-column>
        </el-table>
      </div>
    </div>
  </div>
</template>

<script>
import { selectedCourseStudentList, deleteSelectedCourseStudent } from "@/api/teacher/course";
import * as OptionApi from "@/api/option";

export default {
  name: "TeacherCourseStudent",
  data() {
    return {
      tableData: [],
      isButtonDisabled: true,
      queryForm: {
        courseName: "",
        studentName: ""
      }
    };
  },
  methods: {
    reset() {
      this.queryForm.courseName = "";
      this.queryForm.studentName = "";
      this.getList();
    },
    getList() {
      selectedCourseStudentList(
        this.queryForm.courseName,
        this.queryForm.studentName
      ).then(res => {
        this.tableData = res;
      });
    },
    deleteItem(courseId, studentId) {
      if (courseId === undefined || studentId === undefined) {
        this.$message.error("请选择要删除的条目!");
        return;
      }
      deleteSelectedCourseStudent(courseId, studentId).then(() => {
        this.$message.success("退选成功!");
        this.getList();
      });
    },
    getSelectAndGradeStatus() {
      OptionApi.getAllowTeacherGrade().then(res => {
        this.isButtonDisabled = !res;
      });
    }
  },
  created() {
    this.getList();
    this.getSelectAndGradeStatus();
  }
};
</script>

<style scoped></style>
