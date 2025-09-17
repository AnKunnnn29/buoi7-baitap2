<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Album Jack J97 - Hoa Hải Đường</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<h1>Album: Jack (J97) – Hoa Hải Đường</h1>

<c:if test="${not empty sessionScope.user}">
    <p>Xin chào, <c:out value="${sessionScope.user.firstName}"/> <c:out value="${sessionScope.user.lastName}"/>!</p>
</c:if>

<h2>Danh sách bài hát</h2>
<ul>
    <li><a href="music/j97/Hong Nhan.mp3" download>Hồng Nhan</a></li>
    <li><a href="music/j97/Bac Phan.mp3" download>Bạc Phận</a></li>
    <li><a href="music/j97/Song Gio.mp3" download>Sóng Gió</a></li>
    <li><a href="music/j97/Hoa Hai Duong.mp3" download>Hoa Hải Đường</a></li>
</ul>

<p><a href="index.jsp">⬅ Quay lại Album</a></p>

</body>
</html>
