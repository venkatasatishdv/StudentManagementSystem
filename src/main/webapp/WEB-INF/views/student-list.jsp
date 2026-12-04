<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
</head>
<body>
<div class="container">
    <header>
        <div><p class="eyebrow">ADMIN CONSOLE</p><h1>Student Management</h1>
        <p class="muted">Create, view, update and remove student records.</p></div>
        <a class="button" href="${pageContext.request.contextPath}/students?action=new">+ Add Student</a>
    </header>

    <section class="panel">
        <div class="panel-heading">
            <h2>Student directory</h2>
            <span class="count"><c:out value="${students.size()}"/> records</span>
        </div>
        <c:choose>
            <c:when test="${empty students}">
                <div class="empty"><h3>No students yet</h3><p>Add your first student to get started.</p></div>
            </c:when>
            <c:otherwise>
                <div class="table-wrap">
                <table>
                    <thead><tr><th>ID</th><th>Name</th><th>Email</th><th>Course</th><th>Age</th><th>Actions</th></tr></thead>
                    <tbody>
                    <c:forEach var="s" items="${students}">
                        <tr>
                            <td>#<c:out value="${s.id}"/></td>
                            <td class="student-name"><c:out value="${s.name}"/></td>
                            <td><c:out value="${s.email}"/></td>
                            <td><span class="tag"><c:out value="${s.course}"/></span></td>
                            <td><c:out value="${s.age}"/></td>
                            <td class="actions">
                                <a href="${pageContext.request.contextPath}/students?action=edit&id=${s.id}">Edit</a>
                                <form method="post" action="${pageContext.request.contextPath}/students"
                                      onsubmit="return confirm('Delete this student record?');">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="${s.id}">
                                    <button class="link danger" type="submit">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
                </div>
            </c:otherwise>
        </c:choose>
    </section>
    <footer>Student Management System · Java Servlet + JSP + MySQL</footer>
</div>
</body>
</html>
