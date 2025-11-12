<%@page import="conn.Conn"%>
<%@page import="java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String username = request.getParameter("username");
String password = request.getParameter("password");
String fname = request.getParameter("fname");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String state = request.getParameter("state");
String course = request.getParameter("course");
String address = request.getParameter("address");
String gender = request.getParameter("gender");

try{
	Connection dbs = Conn.getConn();
	if(dbs == null){
	    out.println("<h3 style='color:red;'>Database connection failed.</h3>");
	    return;
	}
	String str = "insert into eduregistration (username,password,fname,email,phone,state,course,address,gender) values (?,?,?,?,?,?,?,?,?)";
	PreparedStatement ps = dbs.prepareStatement(str);
	
	ps.setString(1, username);
	ps.setString(2, password);
	ps.setString(3, fname);
	ps.setString(4, email);
	ps.setString(5, phone);
	ps.setString(6, state);
	ps.setString(7, course);
	ps.setString(8, address);
	ps.setString(9, gender);
	
	int i=ps.executeUpdate();
	if(i>0)
	{
		response.sendRedirect("login.jsp");
	}
	else{
		 out.println("Registration failed. Please try again.");
		RequestDispatcher rd = request.getRequestDispatcher("RegistrationJava.jsp");
		rd.include(request, response);
	}
}
catch(Exception e)
{
	e.printStackTrace();
}

%>
</body>
</html>