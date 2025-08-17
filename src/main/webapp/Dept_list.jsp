<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="ednavbar.jspf" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>DEPT</title>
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
		<h2>DEPT 테이블</h2>
		<table>
			<c:forEach var="dept" items="${deptlist }">
				<tr>
					<td>${dept.deptno}</td>
					<td>${dept.dname }</td>
					<td>${dept.loc }</td>
				</tr>
			</c:forEach>
		</table>
	</body>
</html>