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
</head>
<body>
<%
String courseTitle = request.getParameter("courseTitle");
String courseDescription = request.getParameter("courseDescription");
String instructorName = request.getParameter("instructorName");
String instructorBio = request.getParameter("instructorBio");
String credentials = request.getParameter("credentials");
String tags = request.getParameter("tags");
String price = request.getParameter("price");
String duration = request.getParameter("duration");

int i = 0;
try{
 Connection dbs = Conn.getConn();
 
 String q ="insert into addcourse(courseTitle,courseDescription,instructorName,instructorBio,credentials,tags,price,duration)values(?,?,?,?,?,?,?,?)";
  PreparedStatement ps = dbs.prepareStatement(q);
  ps.setString(1,courseTitle);
  ps.setString(2,courseDescription);
  ps.setString(3,instructorName);
  ps.setString(4,instructorBio);
  ps.setString(5,credentials);
  ps.setString(6,tags);
  ps.setString(7,price);
  ps.setString(8,duration);
 
  
  i =ps.executeUpdate();
  if(i>0)
  {
  response.sendRedirect("showCourse.jsp");
  
  }else {
     RequestDispatcher rd = request.getRequestDispatcher("course.jsp");
     rd.include(request,response);
  }
}
catch(Exception e){
e.printStackTrace();
}
%>
</body>
</html>