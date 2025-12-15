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
String a,b,c,d,e,f,g;

a=request.getParameter("t1");
b=request.getParameter("t2");
c=request.getParameter("t3");
d=request.getParameter("t4");
e=request.getParameter("t5");
f=request.getParameter("t6");
g=request.getParameter("p");      // g means ID


Class.forName("org.postgresql.Driver");
Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/omclinic","postgres","pranav@123");

PreparedStatement ps=con.prepareStatement("update patient set pname='"+a+"',pphone='"+b+"',pemail='"+c+"',pdate='"+d+"',ptime='"+e+"',pmsg='"+f+"' where pid='"+g+"'     ");
ps.executeUpdate();

out.println("<script>");
out.println("alert('Record Updated') ");
out.println("window.location.href='ViewPatients.jsp' ");
out.println("</script>");
%>


</body>
</html>