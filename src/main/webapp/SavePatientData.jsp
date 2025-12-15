<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
    <%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%

String a,b,c,d,e,f;

a=request.getParameter("t1");
b=request.getParameter("t2");
c=request.getParameter("t3");
d=request.getParameter("t4");
e=request.getParameter("t5");
f=request.getParameter("t6");

Class.forName("org.postgresql.Driver");
Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/omclinic","postgres","pranav@123");

PreparedStatement ps=con.prepareStatement("insert into patient values('"+UUID.randomUUID()+"','"+a+"','"+b+"','"+c+"','"+d+"','"+e+"','"+f+"') ");
ps.executeUpdate();

out.println("<script>");
out.println("alert('Appointment Booked Successfully ! ') ");
out.println("window.location.href='index.html' ");

out.println("</script>");

%>
</body>
</html>