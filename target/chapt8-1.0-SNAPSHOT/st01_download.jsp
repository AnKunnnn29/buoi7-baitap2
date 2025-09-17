<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Album Sơn Tùng M-TP - Chúng Ta</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>

<h1>Album: Sơn Tùng M-TP – Chúng Ta</h1>

<c:if test="${not empty sessionScope.user}">
    <p>Xin chào, <c:out value="${sessionScope.user.firstName}"/> <c:out value="${sessionScope.user.lastName}"/>!</p>
</c:if>

<h2>Danh sách bài hát</h2>
<ul>
    <li><a href="music/son tung/Am Tham Ben Em.mp3" download>Âm Thầm Bên Em</a></li>
    <li><a href="music/son tung/Chung Ta Cua Hien Tai.mp3" download>Chúng Ta Của Hiện Tại</a></li>
    <li><a href="music/son tung/Chung Ta Cua Tuong Lai.mp3" download>Chúng Ta Của Tương Lai</a></li>
    <li><a href="music/son tung/Lac Troi.mp3" download>Lạc Trôi</a></li>
</ul>

<p><a href="index.jsp">⬅ Quay lại Album</a></p>

</body>
</html>
