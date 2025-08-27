<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
    <%@page isELIgnored="false" %>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<%
	
	String name = (String) request.getAttribute("name");
	int age = (Integer) request.getAttribute("age");
	
	List<String> friends = (List<String>) request.getAttribute("friends");
	
	%>
	
	<h1>Name: ${name }</h1>
	<h1>Age: ${age}</h1>
	
	<h1>Friends: </h1>
	
	<ul>
	<c:forEach var="friend" items="${friends}">
		<%-- <li>${friend}</li> --%>
		<li><c:out value="${friend}"></c:out></li>
	</c:forEach>
	</ul>
	
	

</body>
</html>