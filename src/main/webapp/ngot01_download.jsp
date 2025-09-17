<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>



<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Ngọt - Lần </title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<h1>Album: Chillies – Qua Khung Cửa Sổ</h1>

Cuối<c:if test="${not empty sessionScope.user}">
    <p>Xin chào, <c:out value="${sessionScope.user.firstName}"/> <c:out value="${sessionScope.user.lastName}"/>!</p>
</c:if>

<h2>Danh sách bài hát</h2>
<ul>
    <li><a href="music/ngot/Chuyen Kenh.mp3" download>Chuyển Kênh</a></li>
    <li><a href="music/ngot/Ke Thu.mp3" download>Kẻ Thù</a></li>
    <li><a href="music/ngot/Lan Cuoi.mp3" download>Lần Cuối</a></li>
    <li><a href="music/ngot/May Khi.mp3" download>Mấy Khi</a></li>
</ul>

<p><a href="index.jsp">⬅ Quay lại Album</a></p>

</body>
</html>
