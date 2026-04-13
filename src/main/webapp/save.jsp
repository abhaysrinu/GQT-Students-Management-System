<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Home Page</title>
<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">

<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Indie+Flower&display=swap"
	rel="stylesheet">
<style>
body {
	background-color: lightblue;
}

.form {
	display: flex;
	flex-wrap: wrap;
	justify-content: center;
	gap: 20px;
}
.form a, .form input {
	width: 220px;
	text-align: center;
}
</style>
</head>
<body>
	<p class="display-2 text-primary text-center m-5">Student
		Registration Successfull!!</p>
	<div class="form m-auto col-6">
	<div class="w-100 d-flex justify-content-center">
		<a href="index.jsp"
			class="m-3 p-4 bg-danger text-white fw-bold fs-5 rounded-4 text-decoration-none shadow-lg">
			Add New Student</a>
		<form action="/GQT-Students-Management-System/DisplayRecord"
	method="get" class="d-inline">
	<button type="submit"
		class="m-3 p-4 bg-danger text-white fw-bold fs-5 rounded-4 shadow-lg border-0 d-flex align-items-center justify-content-center"
		style="width:220px;">
		Display Students Info
	</button>
</form>
		</div>
		<div class="w-100 d-flex justify-content-center">
		<a href="modify.jsp"
			class="m-3 p-4 bg-danger text-white fw-bold fs-5 rounded-4 text-decoration-none shadow-lg">
			Modify Student Name </a> 
		<a href="delete.jsp"
			class="m-3 p-4 bg-danger text-white fw-bold fs-5 rounded-4 text-decoration-none shadow-lg">
			Delete Student </a>
	</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous"></script>
</body>
</html>