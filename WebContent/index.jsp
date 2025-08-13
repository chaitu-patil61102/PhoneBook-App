<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset=ISO-8859-1>
<title>Insert title here</title>
<%@include file="component/allCss.jsp"%>
<style type="text/css">
.back-img {
	background: url("${pageContext.request.contextPath}/component/img/phone.jpg");
	width: 100%;
	min-height: 75vh;
	background-repeat: no-repeat;
	background-size: cover;
	background-position: center;
	background-attachment: fixed;
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>

	<div class="container-fluid back-img text-center text-danger">
		<h1 style="padding: 50px; font-size:50px;">Welcome to Phone Book</h1> 
	</div>
	<%@include file="component/footer.jsp"%>
</body>
</html>