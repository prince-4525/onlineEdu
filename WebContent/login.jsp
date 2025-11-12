<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="ISO-8859-1">
  <title>Login to OnlineEdu</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap 5 CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    .login-container {
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      background: #f8f9fa;
      padding: 20px;
    }

    .login-box {
      border: 1px solid #dee2e6;
      box-shadow: 0 0 25px rgba(0, 0, 0, 0.15);
      border-radius: 15px;
      overflow: hidden;
      width: 90%;
      max-width: 1100px; /* Increased max width */
      min-height: 600px;  /* Increased height */
    }

    .login-img {
      height: 100%;
      object-fit: cover;
    }

    .login-form {
      padding: 50px 40px; /* Increased padding */
    }

    .form-control {
      border-radius: 10px;
      padding: 12px;
      font-size: 16px;
    }

    .btn-primary {
      width: 100%;
      border-radius: 10px;
      padding: 12px;
      font-size: 18px;
    }

    .login-links a {
      text-decoration: none;
      margin: 0 10px;
      font-size: 15px;
    }

    @media (max-width: 768px) {
      .login-box {
        flex-direction: column;
      }
    }
  </style>
</head>
<body>

<div class="container-fluid login-container">
  <div class="row login-box">
    
    <!-- Left Image -->
    <div class="col-md-6 p-0 d-none d-md-block">
      <img src="assets/img/gallery/bg4.jpg" class="w-100 h-100 login-img" alt="Login Image">
    </div>

    <!-- Right Form -->
    <div class="col-md-6 bg-white login-form d-flex flex-column justify-content-center">
      <div>
        <h2 class="text-center text-primary mb-4">OnlineEdu</h2>
        <h4 class="text-center mb-4">Login to Your Account</h4>

        <form action="admindashboard.jsp" method="post">
          <div class="mb-3">
            <input type="text" class="form-control" name="user" placeholder="Email address or phone number" required>
          </div>
          <div class="mb-3">
            <input type="password" class="form-control" name="pass" placeholder="Password" required>
          </div>
          <div class="mb-3">
            <button type="submit" class="btn btn-primary">Login</button>
          </div>

          <div class="text-center login-links">
            <a href="pUpdatePasswordPage.html">Forgot account?</a> |
            <a href="facebooklogin.html">Sign up</a>
          </div>
        </form>
      </div>
    </div>

  </div>
</div>

</body>
</html>
