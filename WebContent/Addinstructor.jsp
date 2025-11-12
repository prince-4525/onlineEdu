<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="ISO-8859-1">
  <title>Add Trainer</title>
  <%@include file="admindashboard.jsp"%>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body, html {
      height: 100%;
      margin: 0;
    }

    .bg-image {
      background-image: url('assets/img/gallery/bkg2.jpg'); 
      background-size: cover;
      background-position: center;
      background-repeat: no-repeat;
      height: 100vh;
      width: 100%;
      position: relative;
    }

    .form-overlay {
      position: absolute;
      top: 50%;
      left: 50%;
      transform: translate(-50%, -50%);
      background: rgba(255, 255, 255, 0.9); /* Slight transparency */
      padding: 30px;
      border-radius: 15px;
      max-width: 500px;
      width: 90%;
      box-shadow: 0 0 20px rgba(0,0,0,0.2);
    }

    .form-title {
      text-align: center;
      font-weight: bold;
      margin-bottom: 20px;
    }

    .btn-custom {
      width: 100%;
    }
  </style>
</head>
<body>

<div class="bg-image">
  <div class="form-overlay">
    <h3 class="form-title">Add Trainer Details</h3>
    <form action="<%=request.getContextPath()%>/FileUploadServlet" method="post" enctype="multipart/form-data">
      <div class="mb-3">
        <label for="trainerName" class="form-label">Trainer Name</label>
        <input type="text" class="form-control" id="trainerName" name="name" required>
      </div>

      <div class="mb-3">
        <label for="skills" class="form-label">Technical Skills</label>
        <input type="text" class="form-control" id="skills" name="skill" required>
      </div>

      <div class="mb-3">
        <label for="experience" class="form-label">Experience</label>
        <input type="text" class="form-control" id="experience" name="exp" required>
      </div>

      <div class="mb-4">
        <label for="image" class="form-label">Image Upload</label>
        <input class="form-control" type="file" id="image" name="image">
      </div>

      <button type="submit" class="btn btn-primary btn-custom">Submit</button>

      <div class="text-center mt-3">
        <a href="View-Trainers.jsp" class="link-primary">View All</a>
      </div>
    </form>
  </div>
</div>

</body>
</html>
