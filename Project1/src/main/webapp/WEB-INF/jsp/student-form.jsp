<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 40px auto;
        }

        label {
            display: block;
            margin-top: 15px;
        }

        input {
            box-sizing: border-box;
            width: 100%;
            padding: 9px;
            margin-top: 5px;
        }

        button {
            margin-top: 20px;
            padding: 10px 16px;
        }
    </style>
</head>
<body>

<h1>Add or Edit Student</h1>

<form action="${pageContext.request.contextPath}/students/save" method="post">

    <input type="hidden" name="id" value="${student.id}">

    <label for="name">Name</label>
    <input id="name" name="name"
           value="<c:out value='${student.name}'/>" required>

    <label for="email">Email</label>
    <input id="email" name="email" type="email"
           value="<c:out value='${student.email}'/>" required>

    <label for="course">Course</label>
    <input id="course" name="course"
           value="<c:out value='${student.course}'/>" required>

    <button type="submit">Save student</button>
</form>

<p>
    <a href="${pageContext.request.contextPath}/students">
        Back to student list
    </a>
</p>

</body>
</html>