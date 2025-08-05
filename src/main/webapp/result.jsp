<%--
  Created by IntelliJ IDEA.
  User: dogia
  Date: 8/6/2025
  Time: 5:47 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Result</title>
    <link rel="stylesheet" href="style.css">

</head>
<body>
<div class="result-form">
    <h1>Kết Quả Tính Toán</h1>

    <div class="result-text">
        <div>Kết quả: <span class="result-value">${result}</span></div>
    </div>

    <button type="button" class="back-btn" onclick="window.location.href='index.jsp'">Quay lại</button>
</div>
</body>
</html>
