<template>
  <div class="grade-wrap">
    <div class="crumbs">
      <el-breadcrumb separator="/">
        <el-breadcrumb-item>
          <i class="el-icon-fa fa-edit"></i> 成绩录入
        </el-breadcrumb-item>
      </el-breadcrumb>
    </div>

    <div class="container">

      <el-card class="box-card">
        <div slot="header" class="clearfix">
          <span>请选择学期</span>
        </div>
        <el-radio-group v-model="semester">
          <el-radio
            v-for="item in semesterList"
            :key="item.semesterId"
            :label="item.semesterId"
          >
            {{ item.semesterName }}
          </el-radio>
        </el-radio-group>
      </el-card>

      <div class="query-form">
        <el-row :gutter="20">
          <el-col :offset="15" :span="3">
            <el-input
              @keyup.enter.native="query"
              placeholder="课程名"
              v-model="queryForm.courseName"
            />
          </el-col>
          <el-col :span="3">
            <el-input
              @keyup.enter.native="query"
              placeholder="学生名"
              v-model="queryForm.studentName"
            />
          </el-col>
          <el-col :span="3">
            <el-button @click="query" icon="el-icon-search" type="primary"
            >搜索
            </el-button>
          </el-col>
        </el-row>
      </div>

      <el-row justify="center" type="flex">
        <el-pagination
          :current-page.sync="pageIndex"
          :page-size="pageSize"
          :total="pageSize * pageCount"
          @current-change="getPage"
          background
          layout="prev, pager, next"
        >
        </el-pagination>
      </el-row>

      <div class="table">
        <el-table :data="tableData" stripe>
          <el-table-column label="选课Id" prop="studentCourseId" />
          <el-table-column label="课程名" prop="courseName" />
          <el-table-column label="学生姓名" prop="studentName" />
          <el-table-column label="日常分" prop="dailyScore" />
          <el-table-column label="笔试分" prop="examScore" />
          <el-table-column label="成绩" prop="score" />
          <el-table-column label="绩点" prop="gradePoint" />
          <el-table-column align="center" label="操作" width="200px">
            <template slot-scope="scope">
              <el-button
                @click="edit(scope.row.studentCourseId)"
                size="mini"
                type="success"
                :disabled="isButtonDisabled"
              >打分
              </el-button>
            </template>
          </el-table-column>
        </el-table>
      </div>

      <el-dialog :visible.sync="editing" title="编辑" width="30%">
        <el-form :model="entityForm" label-width="70px" ref="form">
          <el-form-item label="选课Id">
            <el-input
              disabled
              type="number"
              v-model="entityForm.studentCourseId"
            ></el-input>
          </el-form-item>
          <el-form-item label="日常成绩">
            <el-input type="number" v-model="entityForm.dailyScore"></el-input>
          </el-form-item>
          <el-form-item label="笔试成绩">
            <el-input type="number" v-model="entityForm.examScore"></el-input>
          </el-form-item>
          <el-form-item label="总成绩">
            <el-input type="number" v-model="entityForm.score"></el-input>
          </el-form-item>
<!--          <el-form-item label="绩点" disabled>-->
<!--            <el-input type="number" v-model="entityForm.point"></el-input>-->
<!--          </el-form-item>-->
        </el-form>
        <span class="dialog-footer" slot="footer">
          <el-button @click="save" type="primary">确 定</el-button>
          <el-button @click="editing = false">取 消</el-button>
        </span>
      </el-dialog>
    </div>
  </div>
</template>

<script>
import * as api from "../../api/teacher/grade";
import * as OptionApi from "@/api/option";
import { getSemesterList } from "@/api/semester";

export default {
  name: "TeacherGrade",
  data() {
    return {
      queryForm: {
        courseName: "",
        studentName: ""
      },
      entityForm: {},
      tableData: [],
      pageSize: api.pageSize,
      pageCount: 1,
      pageIndex: 1,
      editing: false,
      isButtonDisabled: true,
      semester: undefined,
      semesterList: []
    };
  },
  methods: {
    getSemesters() {
      getSemesterList().then(res => {
        this.semesterList = res;
      });
    },
    query() {
      api
        .getPageCount(this.queryForm.courseName, this.queryForm.studentName)
        .then(res => {
          this.pageCount = res;
          this.pageIndex = 1;
          this.getPage(1);
        });
    },
    getPage(pageIndex) {
      api
        .getPage(
          pageIndex,
          this.queryForm.courseName,
          this.queryForm.studentName
        )
        .then(res => {
          this.tableData = res;
        });
    },
    edit(id) {
      if (!this.semester) {
        this.$message.warning("请先选择学期");
        return;
      }

      api.get(id).then(res => {
        this.entityForm = res;
        this.editing = true;
      });
    },
    save() {
      this.entityForm.semesterId = this.semester;
      api.update(this.entityForm).then(() => {
        this.$message.success("成功");
        this.getPage(this.pageIndex);
        this.editing = false;
      });
    },
    getSelectAndGradeStatus() {
      OptionApi.getAllowTeacherGrade().then(res => {
        this.isButtonDisabled = !res;
      });
    }
  },
  created() {
    this.query();
    this.getSelectAndGradeStatus();
    this.getSemesters();
  }
};
</script>

<style scoped></style>
