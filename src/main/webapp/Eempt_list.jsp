<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="ednavbar.jspf" %>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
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
		<h2>EMP와 DEPT 테이블</h2>
		<table>
			<c:forEach var="dempt" items="${demptlist }">
				<tr>
					<td>${dempt.empno }</td>
					<td>${dempt.ename }</td>
					<td>${dempt.job }</td>
					<td>${dempt.mgr }</td>
					<td>${dempt.hiredate }</td>
					<td>${dempt.sal }</td>
					<td>${dempt.comm }</td>
					<td>${dempt.deptno }</td>
					<td>${dempt.dname }</td>
					<td>${dempt.loc }</td>
				</tr>
			</c:forEach>
		</table>
	</body>
</html>