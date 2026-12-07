<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>部署成功</title>
    <style>
        body { font-family: sans-serif; text-align: center; padding-top: 80px; }
        h1 { color: #4CAF50; }
        .info { color: #666; margin-top: 20px; }
    </style>
</head>
<body>
    <h1>✅ Jenkins + Maven + Docker 部署成功</h1>
    <p class="info">当前时间：<%= new java.util.Date() %></p>
    <p class="info">容器主机名：<%= System.getenv("HOSTNAME") %></p>
</body>
</html>
