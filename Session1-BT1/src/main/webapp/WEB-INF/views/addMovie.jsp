<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>TITLE$</title>
</head>
<body>
<h1>Thêm Phim Mới</h1>
<c:if test="${not empty message}">
    <script>
        alert("${message}");
    </script>
</c:if>
<form:form action="/movies/add" modelAttribute="movie" method="post">
    <form:label path="title">Tiêu Đề:</form:label>
    <form:input path="title" />
    <form:errors path="title" cssClass="error"/>

    <form:label path="director">Đạo Diễn:</form:label>
    <form:input path="director" />
    <form:errors path="director" cssClass="error"/>

    <form:label path="releaseDate">Ngày Phát Hành:</form:label>
    <form:input path="releaseDate" type="date" />
    <form:errors path="releaseDate" cssClass="error"/>

    <form:label path="rating">Điểm:</form:label>
    <form:input path="rating" type="number" step="0.1"/>
    <form:errors path="rating" cssClass="error"/>

    <input type="submit" value="Thêm Phim"/>
</form:form>
</body>
</html>
