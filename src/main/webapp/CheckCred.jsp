<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
String a,b;

a=request.getParameter("username");
b=request.getParameter("password");

if(a.equals("Ram") && b.equals("Ram@123"))
{
	out.println("<script>");
	out.println("alert('Login Successful !!')");
	out.println("window.location.href='DoctorDashboard.jsp' ");
	out.println("</script>");
}

else
{
	
	out.println("<script>");
	out.println("alert('Login Failed !!')");
	out.println("window.location.href='DoctorLogin.html' ");
	out.println("</script>");
}



%>

</body>
</html>