<!DOCTYPE html>
<html>
<head>
<title>Home page</title>
<!-- bootstarp cdn(css) -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<!-- font-awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" />
<!-- google fonts -->
<!-- Google Fonts: Indie Flower -->
<link
	href="https://fonts.googleapis.com/css2?family=Indie+Flower&display=swap"
	rel="stylesheet">
<!-- animate.css -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">
<style>
* {
	margin: 0px;
	padding: 0px;
	box-sizing: border-box;
}

h2 {
	font-family: Indie Flower, serif;
	font-weight: bold;
	letter-spacing: 10px;
	border-radius: 20px 0px 20px 0px;
	animation-name: bg-color;
	animation-duration: 20s;
	animation-iteration-count: infinite;
	animation-timing-function: linear;
}

@
keyframes bg-color { 0%{
	background-color: black;
	color: yellow;
	box-shadow: 0px 0px 15x blue;
}

25
%
{
background-color
:
darkred;
color
:
white;
box-shadow
:
0px
0px
15px
white;
}
50
%
{
background-color
:
blueviolet;
color
:
bisque;
box-shadow
:
0px
0px
15px
deeppink;
}
75
%
{
background-color
:
teal;
color
:
red;
box-shadow
:
0px
0px
15px
yellow;
}
100
%
{
background-color
:
black;
color
:
yellow;
box-shadow
:
0px
0px
15px
blue;
}
}
.display-6:hover {
	color: white;
	text-shadow: 5px 5px 10px black;
}

.bg-info {
	background: linear-gradient(45deg, teal, pink, darkslategray);
}

input:hover {
	box-shadow: 0px 0px 15px darkslategray;
	border: 3px solid blue;
}

select:hover {
	box-shadow: 0px 0px 15px darkslategray;
}
.title-bg {
    padding: 8px 20px;
    border-radius: 20px;
    background: linear-gradient(45deg, black, darkblue, purple);
    color: yellow;
    box-shadow: 0px 0px 15px blue;
}
.header-bar {
    width: 100%;
    background: linear-gradient(90deg, black, darkblue, purple);
    color: yellow;
    box-shadow: 0px 4px 15px black;
    margin: 0;
}
body {
    margin: 0;
}
</style>
</head>
<body>
	<div class="col-12 mb-4">
		<h2 class="header-bar text-center py-3">
			<marquee>Welcome to Global Quest Technologies</marquee>
		</h2>
	</div>
	<div class="container-fluid">
		<div class="row">
			<div class="col-md-4 bg-info animate-animated animate-backInRight"
				style="box-shadow: 0px 0px 15px black;">
				<p class="display-6 fw-bold text-center mb-0"
					style="font-family: 'Indie Flower', serif;">Students
					Registration</p>
				<hr>
				<form action="/GQT-Students-Management-System/SaveRecord" method="post">
				
					<div class="form-floating mb-3 mt-0">
						<input type="text" placeholder="Student Id" id="sid" name="sid"
							class="form-control form-control-sm" required> <label for="#sid"
							class="form-label">Student Id</label>
					</div>
					<div class="form-floating mb-3"> <input type="text"
							placeholder="Student Name" id="fn" name="fn" class="form-control" required>
						<label for="#fn" class="form-label">Student Name</label>
					</div>
					<div class="mb-3">
						<select name="gender" class="form-select" required>
							<option value=" ">--Select Gender--</option>
							<option value="Male">Male</option>
							<option value="Female">Female</option>
						</select>
					</div>
					<div class="mb-3">
						<select name="city" class="form-select" required>
							<option value=" ">--Select City--</option>
							<option value="Hyderabad">Hyderabad</option>
							<option value="Bangalore">Bangalore</option>
							<option value="Pune">Pune</option>
							<option value="Visakhapatnam">Visakhapatnam</option>
							<option value="Vijayawada">Vijayawada</option>
						</select>
					</div>
					<div class="mb-3">
						<select name="course" class="form-select" id="course" required>
							<option value=" ">--Select Course--</option>
							<option value="Java FullStack">Java FullStack</option>
							<option value="Python FullStack">Python FullStack</option>
							<option value="Testing">Testing</option>
							<option value="Front-End-Technologies">Front-End-Technologies</option>
							<option value="MySQL">MySQL</option>
							<option value="Data Science">Data Science</option>
							<option value="Data Analytics">Data Analytics</option>
						</select>
						</div>
						<div class="form-floating mb-3">
							<input type="text" placeholder="Amount to be paid" id="amount"
								name="amount" class="form-control" value="0" readonly> <label
								for="#amount" class="form-label">Amount to be paid</label>
						</div>
						<div class="mt-4 d-grid gap-2">
							<input type="submit" value="REGISTER"
								class="btn btn-outline-dark fst-italic fs-5 fw-bold"
								style="letter-spacing: 4px;">
						</div>
				</form>
			</div>
			<div class="col-md-8">
				<img src="office.jpg" height="540px" width="100%">
			</div>
		</div>
	</div>
	<script>
	let courseBox = document.querySelector("#course");	
let amountToBePaid=()=>{
	let amountBox=document.querySelector("#amount");
	
	if(courseBox.value==="Java FullStack"){
		amountBox.value=35000;
	}
	else if(courseBox.value==="Python FullStack"){
		amountBox.value=32000;
	}
	else if(courseBox.value==="Testing"){
		amountBox.value=17000;
	}
	else if(courseBox.value==="Front-End-Technologies"){
		amountBox.value=22000;
	}
	else if(courseBox.value==="MySQL"){
		amountBox.value=12000;
	}
	else if(courseBox.value==="Data Science"){
		amountBox.value=48000;
	}
	else if(courseBox.value==="Data Analytics"){
		amountBox.value=23000;
	}
	else{
		amountBox.value=0;
	}
};
courseBox.addEventListener("change", function()
{
	amountToBePaid();
	});
</script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
		crossorigin="anonymous">
</script>
</body>
</html>