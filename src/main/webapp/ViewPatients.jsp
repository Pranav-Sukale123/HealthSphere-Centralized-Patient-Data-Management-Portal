<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css" integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
</head>
<body>
<br><br><br>
<div>
<center><h1>See Patients</h1></center>

</div>


<form  action="" method="post">
<input type="text" name="pid" placeholder="Search">
<a href="" class="btn btn-outline-primary">Search</a>
</form>


<table  class="table table-striped" border="1px">
<tr>
<th>ID</th>
<th>PName</th>
<th>PPhone</th>
<th>PEmail</th>
<th>PDate</th>
<th>PTime</th>
<th>PTime</th>
<th>Action</th>
</tr>

<%
Class.forName("org.postgresql.Driver");
Connection con=DriverManager.getConnection("jdbc:postgresql://localhost:5432/omclinic","postgres","pranav@123");

PreparedStatement ps=con.prepareStatement("select * from patient");
ResultSet rs=ps.executeQuery();

while(rs.next())
{
%>
	<tr>  
	<td><%=rs.getString(1) %></td>
	<td><%=rs.getString(2) %></td>
	<td><%=rs.getString(3) %></td>
	<td><%=rs.getString(4) %></td>
	<td><%=rs.getString(5) %></td>
	<td><%=rs.getString(6) %></td>
	<td><%=rs.getString(7) %></td>
	<td>
	<a href="DeleteData.jsp?x=<%=rs.getString(1) %>" class="btn btn-outline-danger">Delete</a>
	<a href="EditPatients.jsp?x=<%=rs.getString(1) %>" class="btn btn-outline-primary">Edit</a>
	</tr>
	
<%
}
%>
</table>

</body>
</html>