<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student</title>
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
	<h3 class="text-center mb-4">Delete Student</h3>
	<%
String status = request.getParameter("status");
if ("deleted".equals(status)) {
%>
    <p style="color:red; text-align:center; font-weight:bold;">
        Deleted Successfully!
    </p>
<%
}
%>

	<form action="/GQT-Students-Management-System/DeleteRecord" method="get" onsubmit="return confirmDelete()">

		<div class="mb-3">
			<label class="form-label">Student ID</label>
			<input type="number" name="sid" class="form-control" required>
		</div>

		<input type="submit" value="Delete"
			class="btn btn-danger w-100 fw-bold">

	</form>

	<a href="save.jsp" class="btn btn-secondary w-100 mt-3">Back</a>
</div>
<script>
function confirmDelete() {
    return confirm("Are you sure you want to delete this student?");
}
</script>
</body>
</html>