<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
	int empno = Integer.getInteger(request.getParameter("empno"));
	String ename = request.getParameter("ename");
	String job = request.getParameter("job");
	String hiredate = request.getParameter("hiredate");
	int sal = Integer.getInteger(request.getParameter("sal"));
	int comm = Integer.getInteger(request.getParameter("comm"));
	int deptno = Integer.getInteger(request.getParameter("deptno"));
	response.sendRedirect("Eempt_list.jsp");
%>