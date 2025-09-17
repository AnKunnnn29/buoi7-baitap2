<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Album Vũ - Một Vạn Năm</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<h1>Album: Vũ – Một Vạn Năm</h1>

<c:if test="${not empty sessionScope.user}">
    <p>Xin chào, <c:out value="${sessionScope.user.firstName}"/> <c:out value="${sessionScope.user.lastName}"/>!</p>
</c:if>

<h2>Danh sách bài hát</h2>
<ul>
    <li><a href="music/vu/Anh Nho Ra.mp3" download>Anh Nhớ Ra</a></li>
    <li><a href="music/vu/Buoc Qua Mua Co Don.mp3" download>Bước Qua Mùa Cô Đơn</a></li>
    <li><a href="music/vu/La Lung.mp3" download>Lạ Lùng</a></li>
    <li><a href="music/vu/Neu Nhung Tiec Nuoi.mp3" download>Nếu Những Tiếc Nuối</a></li>
</ul>

<p><a href="index.jsp">⬅ Quay lại Album</a></p>

</body>
</html>
