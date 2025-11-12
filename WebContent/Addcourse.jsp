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
<title>Add Course</title>

<meta name="description" content="">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="manifest" href="site.webmanifest">
    <link rel="shortcut icon" type="image/x-icon" href="assets/img/favicon.ico">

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
<%@include file="admindashboard.jsp"%>

              
                    
                    
<div class="container mt-5">
  <div class="card">
    <div class="card-body">
      <h3 class="text-center text-primary mb-4">Course Input Form</h3>
      <form action="addCourseDB.jsp" method="post">
        <div class="row g-3">
        
        
          
          <div class="col-md-6">
            <label for="courseTitle" class="form-label">Course Title</label>
            <select class="form-select" id="courseTitle" name="courseTitle" required>
              <option selected>-- Select Course Title --</option>
              <option value="Java">Java</option>
              <option value="Python">Python</option>
              <option value="FullStack">Full Stack</option>
              <option value="dotnetFullStack">dotnetFullStack</option>
              <option value="c#FullStack">c#FullStack</option>
              <option value="andoride">android</option>
              <option value="devops">devops</option>
              <option value="clouds">clouds</option>
              <option value="aws">AWS</option>
              <option value="Docker">Docker</option>
             
            </select>
          </div>

          <!-- Course Description -->
          <div class="col-md-6">
            <label for="courseDescription" class="form-label">Course Description</label>
            <textarea class="form-control" id="courseDescription" name="courseDescription" rows="2" placeholder="Enter course description" required></textarea>
          </div>

          <!-- Instructor Name -->
          <div class="col-md-6">
            <label for="instructorName" class="form-label">Instructor Name</label>
            <input type="text" class="form-control" id="instructorName" name="instructorName" placeholder="Enter instructor name" required>
          </div>

          <!-- Instructor Bio -->
          <div class="col-md-6">
            <label for="instructorBio" class="form-label">Instructor Bio</label>
            <textarea class="form-control" id="instructorBio" name="instructorBio" rows="2" placeholder="Enter instructor bio" required></textarea>
          </div>

          <!-- Instructor Credentials -->
          <div class="col-md-6">
            <label for="credentials" class="form-label">Instructor Credentials</label>
            <input type="text" class="form-control" id="credentials" name="credentials" placeholder="Enter credentials" required>
          </div>

          <!-- Course Tags / Categories -->
          <div class="col-md-6">
            <label for="tags" class="form-label">Course Tags/Categories</label>
            <input type="text" class="form-control" id="tags" name="tags" placeholder="Enter tags or categories" required>
          </div>

          <!-- Price -->
          <div class="col-md-6">
            <label for="price" class="form-label">Price</label>
            <input type="number" class="form-control" id="price" name="price" placeholder="Enter course price" required>
          </div>

          <!-- Duration -->
          <div class="col-md-6">
            <label for="duration" class="form-label">Duration</label>
            <select class="form-select" id="duration" name="duration" required>
              <option selected>-- Select Duration --</option>
              <option value="1 Month">3 Month</option>
              <option value="2 Months">6 Months</option>
              <option value="3 Months">12 Months</option>
              <!-- Add more as needed -->
            </select>
          </div>

         
          
        </div>

        <!-- Submit Button -->
        <div class="text-center mt-4">
          <button type="submit" class="btn btn-success px-5">Submit</button>
         
        </div>
        <div class="text-center mt-4">
  <a href="showCourse.jsp" class="btn btn-success px-5">View Course</a>
   </div>
        
      </form>
      
       
    </div>
  </div>
</div>
                

</body>
</html>