<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ page import="java.sql.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<%@ page import="conn.Conn" %>
    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<%@include file="admindashboard.jsp" %>
</head>

<body>
<h2 class="text-center"> course </h2>

<div class="container-fluid">

<table class="table table-bordered table-hover">
  <thead>
    <tr>
      <th scope="col">id</th>
      <th scope="col">title</th>
      <th scope="col">course- description</th>
      <th scope="col">instructor name</th>
      <th scope="col">instructor bio</th>
      <th scope="col">Credentials</th>
      <th scope="col">Course tag</th>
      <th scope="col">fee/price</th>
       <th scope="col">Duration</th>
      
      <th scope="col">action</th>
    </tr>
  </thead>
  <tbody>
  <%
  try{
	  Connection dbs = Conn.getConn();
	  String q ="select * from addcourse";
	   PreparedStatement ps = dbs.prepareStatement(q);
	  
	   ResultSet rs = ps.executeQuery();
	  while(rs.next())
	  {
		 
				  %>
				  <tr>
				  <td><%=rs.getString("id") %> </td>
				  <td><%=rs.getString("courseTitle") %> </td>
				  <td><%=rs.getString("courseDescription") %> </td>
				  <td><%=rs.getString("instructorName") %> </td>
				  <td><%=rs.getString("instructorBio") %> </td>
				  <td><%=rs.getString("credentials") %> </td>
				  <td><%=rs.getString("tags") %> </td>
				  <td><%=rs.getString("price") %> </td>
				  <td><%=rs.getString("duration") %> </td>
				  
				  <td>
				  <button type="button" class="btn btn-success">Edit__</button>
				  <button type="button" class="btn btn-warning">Delete</button>
				  </td>
				  
				  </tr>
				  <%
	  }
	   
	 }
	 catch(Exception e){
	 e.printStackTrace();
	 }
  %>
   <a type="button"  href="Addcourse.jsp" class="btn btn-warning btn-sm">Add_course</a>
    
    
  </tbody>
</table>

</div>
</body>
</html>