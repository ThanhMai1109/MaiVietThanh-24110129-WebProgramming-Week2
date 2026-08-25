<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="model.User" %>
<%
    User user = (User) request.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Kết quả khảo sát</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css">
</head>
<body>
    <div class="container">
        <h1>Cảm ơn bạn đã hoàn thành khảo sát!</h1>

        <table class="result-table">
            <tr><th>Họ và tên</th><td><%= user.getName() %></td></tr>
            <tr><th>Email</th><td><%= user.getEmail() %></td></tr>
            <tr><th>Tuổi</th><td><%= user.getAge() %></td></tr>
            <tr><th>Ngành học</th><td><%= user.getMajor() %></td></tr>
            <tr><th>Góp ý</th><td><%= user.getMessage() %></td></tr>
        </table>

        <a href="index.html">← Quay lại form</a>
    </div>
</body>
</html>
