<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Article write</title>
</head>
<body>
	<h1>게시물 작성</h1>
	
	<script>
	
		function writeFormSubmit(form) {
			if (form.title.value.trim() == "") {
				alert('제목을 입력해주세요');
				return;
			}
			
			if (form.body.value.trim() == "") {
				alert('내용을 입력해주세요');
				return;
			}
			
			form.submit();
		}
	
	</script>
	
	<form action="doWrite" method="post" onsubmit="writeFormSubmit(this); return false;">
	
		<div>
			<input name="title" type="text" placeholder="제목을 입력해주세요" />
		</div>
		<div>
			<textarea name="body" placeholder="내용을 입력해주세요"></textarea>
		</div>
		
		<button>작성</button>
		<a href="list">취소</a>
	</form>
	
	
</body>
</html>