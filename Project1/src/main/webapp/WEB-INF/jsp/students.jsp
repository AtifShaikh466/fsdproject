<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 900px;
            margin: 40px auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #cccccc;
            padding: 10px;
            text-align: left;
        }

        th {
            background: #eeeeee;
        }
    </style>
</head>
<body>

<h1>Student Management System</h1>

<p>
    <a href="${pageContext.request.contextPath}/students/new">
        Add a student
    </a>
</p>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Course</th>
        <th>Actions</th>
    </tr>
    </thead>

    <tbody>
    <c:forEach var="student" items="${students}">
        <tr>
            <td>${student.id}</td>
            <td><c:out value="${student.name}"/></td>
            <td><c:out value="${student.email}"/></td>
            <td><c:out value="${student.course}"/></td>
            <td>
                <a href="${pageContext.request.contextPath}/students/edit/${student.id}">
                    Edit
                </a>

                <a href="${pageContext.request.contextPath}/students/delete/${student.id}"
                   onclick="return confirm('Delete this student?')">
                    Delete
                </a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>