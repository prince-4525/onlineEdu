<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="conn.Conn" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View-Trainers</title>
<meta name="description" content="">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="manifest" href="site.webmanifest">
<link rel="shortcut icon" type="image/x-icon" href="assets/img/favicon.ico">

<!-- Bootstrap CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- CSS here -->
<link rel="stylesheet" href="assets/css/bootstrap.min.css">
<link rel="stylesheet" href="assets/css/owl.carousel.min.css">
<link rel="stylesheet" href="assets/css/slicknav.css">
<link rel="stylesheet" href="assets/css/flaticon.css">
<link rel="stylesheet" href="assets/css/gijgo.css">
<link rel="stylesheet" href="assets/css/animate.min.css">
<link rel="stylesheet" href="assets/css/magnific-popup.css">
<link rel="stylesheet" href="assets/css/fontawesome-all.min.css">
<link rel="stylesheet" href="assets/css/themify-icons.css">
<link rel="stylesheet" href="assets/css/slick.css">
<link rel="stylesheet" href="assets/css/nice-select.css">
<link rel="stylesheet" href="assets/css/style.css">
</head>

<body>
<%@ include file="admindashboard.jsp" %>
<br><br>
<h2 class="text-center">Trainer List</h2>

<div class="container-fluid">
  <table class="table table-bordered table-hover">
    <thead class="table-dark">
      <tr>
        <th scope="col">Name</th>
        <th scope="col">Skill</th>
        <th scope="col">Experience</th>
        <th scope="col">Image</th>
        <th scope="col">Path</th>
        <th scope="col">Action</th>
      </tr>
    </thead>
    <tbody>
      <%
        try {
          Connection dbs = Conn.getConn();
          Statement st = dbs.createStatement();
          ResultSet rs = st.executeQuery("SELECT * FROM trainer");
          while(rs.next()) {
            String name = rs.getString("name");
            String skill = rs.getString("skill");
            String exp = rs.getString("exp");
            String filename = rs.getString("dbFilePath"); // updated
            String path = rs.getString("fullSavePath");   // updated
      %>
      <tr>
        <td><%= name %></td>
        <td><%= skill %></td>
        <td><%= exp %></td>
        <td><img src="<%= request.getContextPath() + "/" + filename %>" width="150" height="200"></td>
        <td><%= path %></td>
        <td>
          <button type="button" class="btn btn-success btn-sm">Edit</button>
          <button type="button" class="btn btn-warning btn-sm">Delete</button>
        </td>
      </tr>
      <%
          }
        } catch(Exception e) {
          out.println("Error: " + e.getMessage());
        }
      %>
    </tbody>
  </table>

  <!-- Add Trainer Button -->
  <a type="button" href="<%= request.getContextPath() %>/Addinstructor.jsp" class="btn btn-primary btn-sm">Add Trainer</a>

</div>
</body>
</html>
