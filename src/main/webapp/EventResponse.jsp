<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Event Responses</title>
</head>

<body class="container mt-5">

<h3>Attending Students</h3>

<c:forEach items="${attending}" var="student">
    <p>${student.name} - ${student.email}</p>
</c:forEach>

<hr>

<h3>Not Attending Students</h3>

<c:forEach items="${notAttending}" var="student">
    <p>${student.name} - ${student.email}</p>
</c:forEach>

</body>
</html>
