<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // 销毁Session
    session.invalidate();
    // 重定向到首页
    response.sendRedirect("index.jsp");
%>