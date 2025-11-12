<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String email = request.getParameter("email");
String password = request.getParameter("password");

try {
    Connection con = Conn.getConn();
    String query = "SELECT * FROM eduregistration WHERE email=? AND password=?";
    PreparedStatement ps = con.prepareStatement(query);
    ps.setString(1, email);
    ps.setString(2, password);
    ResultSet rs = ps.executeQuery();

    if (rs.next()) {
        // Login success
        session.setAttribute("userEmail", email);  // session set
        response.sendRedirect("dashboard.jsp");    // forward to dashboard
    } else {
        // Login fail
%>
        <script>
            alert("Invalid Email or Password");
            window.location.href = "login.jsp";
        </script>
<%
    }

} catch (Exception e) {
    e.printStackTrace();
}
%>
</body>
</html>