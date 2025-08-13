<%@ page import="java.util.List"%>
<%@ page import="com.dao.ContactDAO"%>
<%@ page import="com.entity.Contact"%>
<%@ page import="com.conn.DbConnect"%>
<%@ page import="com.entity.User"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<%@include file="component/allCss.jsp"%>
<style type=text/css>
.crd-ho:hover {
	background-color: #f7f7f7;
}
</style>
</head>
<body>
	<%@include file="component/navbar.jsp"%>
	<%
		//User user = (User) session.getAttribute("user");
		if (user == null) {
			session.setAttribute("invalidMsg", "Login Please..!!");
			response.sendRedirect("login.jsp");
			return;
		}
	%>

	<%
		String succMsg = (String) session.getAttribute("succMsg");
		String failedMsg = (String) session.getAttribute("failedMsg");

		if (succMsg != null) {
	%>
	<div class="alert alert-success" role="alert"><%=succMsg%></div>
	<%
		session.removeAttribute("succMsg");
		}

		if (failedMsg != null) {
	%>
	<p class="text-danger text-center"><%=failedMsg%></p>
	<%
		session.removeAttribute("failedMsg");
		}
	%>
	

	<div class="container">
		<div class="row p-4">
			<%
				if (user != null) {

					ContactDAO dao = new ContactDAO(DbConnect.getConn());
					List<Contact> contact = dao.getAllContact(user.getId());

					for (Contact c : contact) {
			%>
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body">
						<h5>
							Name :
							<%=c.getName()%></h5>
						<p>
							Ph no :
							<%=c.getPhno()%></p>
						<p>
							Email :
							<%=c.getEmail()%></p>
						<p>
							About :
							<%=c.getAbout()%></p>
						<div class="text-center">
							<a href="editContact.jsp?cid=<%=c.getId()%>"
								class="btn btn-success btn-sm text-white">Edit</a> <a
								href="delete?cid=<%=c.getId()%>"
								class="btn btn-danger btn-sm text-white">Delete</a>
						</div>

					</div>
				</div>
			</div>

			<%
				}
				}
			%>

		</div>
	</div>
</body>
</html>