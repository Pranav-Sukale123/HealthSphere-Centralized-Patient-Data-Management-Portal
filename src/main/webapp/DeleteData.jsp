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

<h2>Delete Form </h2>
<%
String k=request.getParameter("x");

out.println(k);

Class.forName("org.postgresql.Driver");
Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/omclinic","postgres","pranav@123");

PreparedStatement ps=con.prepareStatement("delete from patient where pid='"+k+"' ");
ps.executeUpdate();

out.println("<script>");
out.println("alert('Patient Deleted Successfully!!')");
out.println("window.location.href='ViewPatients.jsp' ");
out.println("</script>");


%>

</body>
</html>