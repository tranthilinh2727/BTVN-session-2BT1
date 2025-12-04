<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>TITLE$</title>
</head>
<body>
<h1>Danh Sách Phim</h1>
<c:if test="${not empty message}">
    <script>
        alert("${message}");
    </script>
</c:if>

<a href="/movies/add" class="add-movie-btn">Thêm Mới Phim</a>

<form action="searchMovies" method="get">
    <input type="text" name="keyword" placeholder="Tìm kiếm phim hoặc đạo diễn" required>
    <input type="submit" value="Tìm Kiếm">
</form>
<table>
    <tr>
        <th>Tiêu Đề</th>
        <th>Đạo Diễn</th>
        <th>Ngày Phát Hành</th>
        <th>Điểm</th>
        <th>Hành Động</th>
    </tr>
    <c:forEach var="movie" items="${movies}">
        <tr>
            <td>${movie.title}</td>
            <td>${movie.director}</td>
            <td>${movie.releaseDate}</td>
            <td>${movie.rating}</td>
            <td>
                <button><a href="/movies/delete/${movie.id}" onclick="return confirm('Bạn có chắc chắn muốn xóa phim này không ?')">Xóa</a></button>
            </td>
        </tr>
    </c:forEach>
</table>
<div class="pagination">
    <c:forEach var="i" items="${totalPage}">
        <a href="/movies?page=${i}" >${i}</a>
    </c:forEach>
</div>
</body>
</body>
</html>
