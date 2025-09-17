<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Đăng ký tải nhạc</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<h1>Đăng ký để tải nhạc</h1>

<!-- Hiển thị thông báo lỗi nếu có -->
<c:if test="${not empty message}">
    <p style="color:red;"><c:out value="${message}"/></p>
</c:if>

<p>Vui lòng nhập thông tin của bạn để tiếp tục tải album.</p>

<form action="download" method="post">
    <input type="hidden" name="action" value="registerUser">        

    <label>Email:</label>
    <input type="email" name="email" value="${user.email}" required><br>

    <label>First Name:</label>
    <input type="text" name="firstName" value="${user.firstName}" required><br>

    <label>Last Name:</label>
    <input type="text" name="lastName" value="${user.lastName}" required><br>        

    <input type="submit" value="Đăng ký">
</form>

</body>
</html>
