<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Modify Student</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {
	background-color: lightblue;
}

.box {
	width: 400px;
	margin: auto;
	margin-top: 100px;
	padding: 30px;
	background-color: white;
	border-radius: 15px;
	box-shadow: 0px 0px 15px black;
}
</style>
</head>
<body>
<div class="box">
	<h3 class="text-center mb-4">Modify Student Name</h3>
	<%
String status = request.getParameter("status");
if ("success".equals(status)) {
%>
    <p style="color:green; text-align:center; font-weight:bold;">
        Updated Successfully!
    </p>
<%
}
%>

	<form action="/GQT-Students-Management-System/ModifyRecord" method="post">

		<div class="mb-3">
			<label class="form-label">Student ID</label>
			<input type="number" name="sid" class="form-control" required>
		</div>

		<div class="mb-3">
			<label class="form-label">New Name</label>
			<input type="text" name="name" class="form-control" required>
		</div>

		<input type="submit" value="Modify"
			class="btn btn-primary w-100 fw-bold">

	</form>

	<a href="save.jsp" class="btn btn-secondary w-100 mt-3">Back</a>
</div>
</body>
</html>