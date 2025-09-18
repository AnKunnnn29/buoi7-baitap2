<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Download Nhạc Việt</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<h1>Danh sách Album Nhạc Việt</h1>

<!-- Nếu chưa đăng nhập thì hiện form đăng nhập -->
<c:if test="${empty sessionScope.user}">
    <h3>Đăng nhập</h3>
    <form action="download" method="post">
        <input type="hidden" name="action" value="loginUser">
        <label>Email: </label>
        <input type="email" name="email" required>
        <input type="submit" value="Đăng nhập">
    </form>
</c:if>

<!-- Nếu đã đăng nhập thì chào và hiện nút đăng xuất -->
<c:if test="${not empty sessionScope.user}">
    <p>
        Xin chào,
        <c:out value="${sessionScope.user.firstName}"/> 
        <c:out value="${sessionScope.user.lastName}"/> |
        <a href="download?action=logout">Đăng xuất</a>
    </p>
</c:if>

<hr>

<p>
    <a href="download?action=checkUser&amp;productCode=vu01">Vũ – Một Vạn Năm</a><br>
    <a href="download?action=checkUser&amp;productCode=st01">Sơn Tùng M-TP – Chúng Ta</a><br>
    <a href="download?action=checkUser&amp;productCode=j97_01">Jack (J97) – Hoa Hải Đường</a><br>
    <a href="download?action=checkUser&amp;productCode=ngot01">Ngọt - Lần Cuối</a>
</p>

</body>
</html>
