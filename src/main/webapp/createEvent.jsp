<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Create Event</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container mt-5">

<h3>Create Event</h3>

<form action="${pageContext.request.contextPath}/admin/saveEvent"
      method="post">

    <input type="text" name="title"
           placeholder="Event Title"
           class="form-control mb-3" required>

    <input type="text" name="venue"
           placeholder="Venue"
           class="form-control mb-3" required>

    <input type="date" name="eventDate"
           class="form-control mb-3" required>

    <textarea name="description"
              placeholder="Description"
              class="form-control mb-3"></textarea>

    <select name="batchId"
            class="form-control mb-3" required>

        <option value="">Select Batch</option>

        <c:forEach items="${batches}" var="batch">
            <option value="${batch.id}">
                ${batch.batchName}
            </option>
        </c:forEach>

    </select>

    <button type="submit"
            class="btn btn-success">
        Create & Send Email
    </button>

</form>

</body>
</html>
