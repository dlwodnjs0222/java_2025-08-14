<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="ednavbar.jspf" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>EMP</title>
		<style type="text/css">
			table, th, td {
				border: 1px solid #ccc;
				border-collapse: collapse;
			}
			th, td {
				padding: 10px 20px;
			}
		</style>
	</head>
	<body>
		<h2>EMP 테이블</h2>
		<table>
			<c:forEach var="emp" items="${emplist }">
				<tr>
					<td>${emp.empno }</td>
					<td>${emp.ename }</td>
					<td>${emp.job }</td>
					<td>${emp.mgr }</td>
					<td>${emp.hiredate }</td>
					<td>${emp.sal }</td>
					<td>${emp.comm }</td>
					<td>${emp.deptno}</td>
					<td><button type="button" onclick="location.href='deleteEmp?empno=${emp.empno }' ">삭제</button></td>
				</tr>
			</c:forEach>
		</table>
	</body>
</html>