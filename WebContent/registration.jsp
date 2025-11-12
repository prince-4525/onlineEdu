<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<link rel="stylesheet" type="text/css" href="css/bootstrap.css">

<title>Insert title here</title>
</head>
<body>
<%@include file="Nav.jsp"%>
 <div class="container">
    <div class="offset-lg-3 col-lg-6">
        <form class="container" action="RegistrationJava.jsp" method="post">
            <div class="card">
                <div class="card-header text-center">
                    <h3>Registration Page</h3>
                </div>
                <div class="card-body">
                    <div class="row">
                        <!-- Username -->
                        <div class="col-lg-6">
                            <div class="form-group">
                                <label>User Name <span class="errmsg">*</span></label>
                                <input class="form-control" placeholder="Name" name="username" />
                            </div>
                        </div>
                        <!-- Password -->
                        <div class="col-lg-6">
                            <div class="form-group">
                                <label>Password <span class="errmsg">*</span></label>
                                <input type="password" class="form-control" placeholder="Password" name="password" />
                            </div>
                        </div>
                        <!-- Full Name -->
                        <div class="col-lg-6">
                            <div class="form-group">
                                <label>Full Name <span class="errmsg">*</span></label>
                                <input class="form-control" placeholder="Full Name" name="fname" />
                            </div>
                        </div>
                        <!-- Email -->
                        <div class="col-lg-6">
                            <div class="form-group">
                                <label>Email <span class="errmsg">*</span></label>
                                <input type="email" class="form-control" placeholder="Email" name="email" />
                            </div>
                        </div>
                        <!-- Phone -->
                        <div class="col-lg-6">
                            <div class="form-group">
                                <label>Phone <span class="errmsg">*</span></label>
                                <input class="form-control" placeholder="Phone" name="phone" />
                            </div>
                        </div>
                        
                        
                        <!-- State -->
                        <div class="col-lg-6">
                            <div class="form-group">
                                <label>State <span class="errmsg">*</span></label>
                                <select class="form-control" name="state">
                                    <option value="UP">UP</option>
                                    <option value="Delhi">Delhi</option>
                                    <option value="Bihar">Bihar</option>
                                    <option value="Haryana">Haryana</option>
                                </select>
                            </div>
                        </div>
                        <!-- Course -->
                        <div class="col-lg-12">
                            <div class="form-group">
                                <label>Choose Course <span class="errmsg">*</span></label>
                                <select class="form-control" name="course">
                                    <option value="java">Java</option>
                                    <option value="java Fullstack">Java Fullstack</option>
                                    <option value="php">PHP</option>
                                    <option value="MERN">MERN Stack</option>
                                    <option value="MEAN">MEAN Stack</option>
                                    <option value="C#">C#</option>
                                    <option value="Python Fullstack">Python Fullstack</option>
                                    <option value="dotnet FullStack">Dotnet Fullstack</option>
                                    <option value="Android">Android</option>
                                </select>
                            </div>
                        </div>
                        <!-- Address -->
                        <div class="col-12">
                            <div class="form-group">
                                <label>Address</label>
                                <textarea class="form-control" name="address"></textarea>
                            </div>
                        </div>
                        <!-- Gender -->
                        <div class="col-12">
                            <div class="form-group gender-options">
                                <label>Gender:</label><br>
                                <input type="radio" name="gender" value="male" id="male" />
                                <label for="male">Male</label>
                                <input type="radio" name="gender" value="female" id="female" />
                                <label for="female">Female</label>
                                <input type="radio" name="gender" value="other" id="other" />
                                <label for="other">Other</label>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="card-footer text-center">
                    <button type="submit" class="btn btn-primary">Submit</button>
                </div>
            </div>
        </form>
    </div>
</div>
</body>
</html>