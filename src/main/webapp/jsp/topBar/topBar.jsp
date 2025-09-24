<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	int loginedMemberId = (int) request.getAttribute("loginedMemberId");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	
	<% if (loginedMemberId == -1) { %>
		<div><a href="../member/join">회원가입</a></div>
		<div><a href="../member/login">로그인</a></div>
	<% } %>
	<% if (loginedMemberId != -1) { %>
		<div><a href="../member/doLogout">로그아웃</a></div>
		<div><a href="../article/write?memberId=<%=loginedMemberId %>">글쓰기</a></div>
	<% } %>
	
</body>
</html>