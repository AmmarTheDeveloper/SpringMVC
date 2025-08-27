<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Success</title>
</head>
<body>

	<h1>Name: ${name}</h1>
	<h1>Email: ${email}</h1>
	<h1>Password: ${password}</h1>
	<h1>Gender: ${empty gender? 'Not provided' : gender}</h1>

</body>
</html>