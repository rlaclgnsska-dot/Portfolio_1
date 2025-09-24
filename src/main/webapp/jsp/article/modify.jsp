<%@page import="java.time.LocalDateTime"%>
<%@page import="java.util.Map"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%
	Map<String, Object> articleMap = (Map<String, Object>) request.getAttribute("articleMap");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Article modify</title>
</head>
<body>
	<h1><%= articleMap.get("id") %>번 게시물 수정</h1>
	
	<form action="doModify" method="post">
		<input name="id" type="hidden" value="<%= (int) articleMap.get("id") %>" />
		
		<div>번호 : <%= (int) articleMap.get("id") %></div>
		<div>작성일 : <%= (LocalDateTime) articleMap.get("regDate") %></div>
		<div>수정일 : <%= (LocalDateTime) articleMap.get("updateDate") %></div>
		<div>제목 : <input name="newTitle" type="text" value="<%= (String) articleMap.get("title") %>"/></div>
		<div>내용 : <textarea name="newBody"><%= (String) articleMap.get("body") %></textarea></div>
		
		<div>
			
			<button>수정</button>
			<a href="detail?id=<%= (int) articleMap.get("id") %>">취소</a>
		
		</div>
	</form>
	
	
</body>
</html>