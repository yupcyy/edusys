<template>
  <div class="course-wrap">
    <div class="crumbs">
      <el-breadcrumb separator="/">
        <el-breadcrumb-item>
          <i class="el-icon-fa fa-edit"></i> 分数查询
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
          <el-col :span="3">
            <el-input
              @keyup.enter.native="getList"
              placeholder="学期"
              v-model="queryForm.semesterName"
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
          <el-table-column label="序号" type="index" :index="calculateIndex" />
          <el-table-column label="学期" prop="semesterName" />
          <el-table-column label="课程名" prop="courseName" />
          <el-table-column label="学生姓名" prop="studentName" />
          <el-table-column label="课程名" prop="courseName" />
          <el-table-column label="日常成绩" prop="dailyScore" />
          <el-table-column label="考试成绩" prop="examScore" />
          <el-table-column label="总成绩" prop="score" />
          <el-table-column label="绩点" prop="gradePoint" />
        </el-table>
      </div>
    </div>
  </div>
</template>

<script>
import { getStudentScoreList } from "@/api/teacher/score";

export default {
  name: "TeacherStudentScore",
  data() {
    return {
      tableData: [],
      isButtonDisabled: true,
      queryForm: {
        courseName: undefined,
        studentName: undefined,
        semesterName: undefined
      }
    };
  },
  methods: {
    reset() {
      this.queryForm.courseName = undefined;
      this.queryForm.studentName = undefined;
      this.queryForm.semesterName = undefined;
      this.getList();
    },
    getList() {
      getStudentScoreList(
        this.queryForm.courseName,
        this.queryForm.studentName,
        this.queryForm.semesterName
      ).then(res => {
        this.tableData = res;
      });
    },
    calculateIndex(index) {
      return 1 + index;
    }
  },
  created() {
    this.getList();
  }
};
</script>

<style scoped></style>
