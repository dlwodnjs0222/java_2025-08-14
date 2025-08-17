<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="ednavbar.jspf" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>EMP 직원추가</title>
		<style type="text/css">
			label {
				float: left;
				width: 110px;
			}
		
			
		</style>
	</head>
	<body>
		<h2>EMP 직원추가</h2>
		<form action="insertEmp">
			<fieldset>
				<legend>입력</legend>
				<label>사원번호</label><input type="text" name="empno" /><br>
				<label>이름</label><input type="text" name="ename" /><br>
				<label>직무</label><input type="text" name="job" /><br>
				<label>상사</label><input type="text" name="mgr" /><br>
				<label>고용일자</label><input type="text" name="hiredate" /><br>
				<label>월급</label><input type="text" name="sal" /><br>
				<label>성과급</label><input type="text" name="comm" /><br>
				<label>부서번호</label><input type="text" name="deptno" /><br>
			</fieldset>
			<br>
			<input type="submit" value="추가">
		</form>
	</body>
</html>