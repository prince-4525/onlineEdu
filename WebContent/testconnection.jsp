<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="conn.Conn"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<%
    Connection con = Conn.getConn();
    if(con != null){
        out.println("<h2 style='color:green;'>Database Connected Successfully ✅</h2>");
    } else {
        out.println("<h2 style='color:red;'>Database Connection Failed ❌</h2>");
    }
%>

</body>
</html>