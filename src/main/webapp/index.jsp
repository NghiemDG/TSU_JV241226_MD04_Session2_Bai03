<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Máy Tính Đơn Giản</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <!-- Trang 1: Máy Tính Đơn Giản -->
    <form method="get" action="calculator" class="calculator-form">
        <h1>Máy Tính Đơn Giản</h1>

        <label for="num1">Số thứ nhất:</label>
        <input type="number" name="num1" id="num1" value="">

        <label for="num2">Số thứ hai:</label>
        <input type="number" name="num2" id="num2" value="">

        <label for="operation">Phép tính:</label>
        <select name="ope" id="operation">
            <option value="add">Cộng</option>
            <option value="subtract">Trừ</option>
            <option value="multiply">Nhân</option>
            <option value="divide">Chia</option>
        </select>
        <c:if test="${not empty error}">
            <p style="color: red">${error}</p>
        </c:if>
        <button type="submit" class="calculate-btn">Tính toán</button>
    </form>

</div>
</body>
</html>