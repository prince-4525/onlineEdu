<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>

<!-- CSS here -->
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
    <link rel="stylesheet" href="assets/css/owl.carousel.min.css">
    <link rel="stylesheet" href="assets/css/slicknav.css">
    <link rel="stylesheet" href="assets/css/animate.min.css">
    <link rel="stylesheet" href="assets/css/magnific-popup.css">
    <link rel="stylesheet" href="assets/css/fontawesome-all.min.css">
    <link rel="stylesheet" href="assets/css/themify-icons.css">
    <link rel="stylesheet" href="assets/css/themify-icons.css">
    <link rel="stylesheet" href="assets/css/slick.css">
    <link rel="stylesheet" href="assets/css/nice-select.css">
    <link rel="stylesheet" href="assets/css/style.css">
    
</head>
<body>
<%@include file="admindashboard.jsp" %>
<div class="container mt-5 mb-5">

    <h2 class="text-center">Add Placed Student</h2>
    <form action="PlacedStudentServlet" method="post" enctype="multipart/form-data" class="row g-3">
        <!-- Student Name -->
        <div class="col-md-6">
            <label for="name" class="form-label">Student Name</label>
            <input type="text" name="name" id="name"  placeholder ="name" class="form-control" required>
        </div>

        <!-- Company Name -->
        <div class="col-md-6">
            <label for="company" class="form-label">Company Name</label>
            <input type="text" name="company" id="company"  placeholder ="Company name" class="form-control" required>
        </div>

        <!-- Upload Photo -->
        <div class="col-md-6">
            <label for="image" class="form-label">Student Photo</label>
            <input type="file" name="image" id="image" class="form-control" accept="image/*" required>
        </div>

        <!-- Testimonial Text -->
        <div class="col-md-12">
            <label for="testimonial" class="form-label">Testimonial</label>
            <textarea name="testimonial" id="testimonial" class="form-control" rows="5" placeholder="Write student's testimonial here..." required></textarea>
        </div>
       
        <!-- Submit Button -->
        <div class="col-md-12 text-center">
        <br><br>
            <button type="submit" class="btn btn-primary">Submit</button>
        </div>
    </form>
</div>

</body>
</html>