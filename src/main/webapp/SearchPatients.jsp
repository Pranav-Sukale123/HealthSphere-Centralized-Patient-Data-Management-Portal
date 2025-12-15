<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
String search;
search=request.getParameter("pid");

Class.forName("org.postgresql.Driver");
Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/omclinic","postgres","pranav@123");

PreparedStatement ps=con.prepareStatement("select * from patient where pid='"+search+"'");
ResultSet rs=ps.executeQuery();


%>

</body>
</html>