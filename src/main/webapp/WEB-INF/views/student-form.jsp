<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${student == null ? 'Add Student' : 'Edit Student'}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
</head>
<body>
<div class="container narrow">
    <a class="back" href="${pageContext.request.contextPath}/students">← Back to students</a>
    <section class="panel form-panel">
        <p class="eyebrow">STUDENT RECORD</p>
        <h1><c:choose><c:when test="${student == null}">Add a student</c:when><c:otherwise>Edit student</c:otherwise></c:choose></h1>
        <p class="muted">Enter the student's details below.</p>
        <c:if test="${not empty error}"><div class="alert"><c:out value="${error}"/></div></c:if>

        <form method="post" action="${pageContext.request.contextPath}/students">
            <input type="hidden" name="action" value="${student == null ? 'create' : 'update'}">
            <c:if test="${student != null}"><input type="hidden" name="id" value="${student.id}"></c:if>
            <label>Full name
                <input name="name" required maxlength="100" value="<c:out value='${student.name}'/>" placeholder="e.g. Ananya Kumar">
            </label>
            <label>Email address
                <input type="email" name="email" required maxlength="150" value="<c:out value='${student.email}'/>" placeholder="student@example.com">
            </label>
            <label>Course
                <input name="course" required maxlength="100" value="<c:out value='${student.course}'/>" placeholder="e.g. Computer Science">
            </label>
            <label>Age
                <input type="number" name="age" required min="1" max="120" value="${student.age == 0 ? '' : student.age}" placeholder="e.g. 20">
            </label>
            <div class="form-actions">
                <a class="button secondary" href="${pageContext.request.contextPath}/students">Cancel</a>
                <button class="button" type="submit">Save student</button>
            </div>
        </form>
    </section>
</div>
</body>
</html>
