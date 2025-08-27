<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
	crossorigin="anonymous">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
	crossorigin="anonymous"></script>
</head>
<body>

	<div class="container p-5">
		
		
		<form action="student" method="post" class="mx-auto" style="max-width:550px;">	
	
	<h1 class="mb-2 text-center">Add Student</h1>

		<div class="mb-3">
			<label for="exampleFormControlInput1" class="form-label">
			Name</label>
				<input type="text" class="form-control"
				id="exampleFormControlInput1" placeholder="name" name="name">
		</div>
		
		<div class="mb-3">
			<label for="exampleFormControlInput2" class="form-label">
			Email</label>
				<input type="email" class="form-control"
				id="exampleFormControlInput2" placeholder="emil@exmple.com" name="email">
		</div>
		
		<div class="mb-3">
			<label for="exampleFormControlInput3" class="form-label">
			Password</label>
				<input type="password" class="form-control"
				id="exampleFormControlInput3" placeholder="password" name="password">
		</div>
		
		<!-- gender field is optional in backend, so testing it's optional feature therefore no gender field in frontend -->
		
		<div class="mt-2 text-center">
			<input type="submit" class="btn btn-primary"/>
		</div>

	</form>
	
	</div>

</body>
</html>