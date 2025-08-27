<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@page import="java.util.HashMap"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

	<h1>Getting Data From Controller</h1>

	<%
	String name = (String) request.getAttribute("name");
	int age = (Integer) request.getAttribute("age");

	HashMap<String, String> qualifications = (HashMap<String,String>) request.getAttribute("qualifications");
	List<String> friends = (List<String>) request.getAttribute("friends");
	%>

	<p>
		<b>Name: </b>
		<%=name%></p>
	<p>
		<b>Age: </b>
		<%=age%></p>
	<p>
		<b>Qualifications: </b>
	</p>
	
	<%
	
	for(Map.Entry<String,String> entry: qualifications.entrySet()){
		String key = entry.getKey();
		String value = entry.getValue();
		%>
		<p style="margin-left:100px">
			<b><%= key %></b>: 
			<%= value %>
		</p>
		<% 
	}
	
	%>

	<p>
		<b>Friends: </b>
	</p>
	
	<ul>
	<%
	
	for(String friend: friends){
	
		%>
		<li><%= friend %></li>
		<%
		
	}
	
	%>
	</ul>
</body>
</html>