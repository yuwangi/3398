<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
    String error = request.getAttribute("error") != null ? (String) request.getAttribute("error") : null;
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>登录 - 学生管理系统 Premium</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/modern_ui.css?v=2026.1">
</head>
<body>
<div class="login-split">
    <!-- Left Visual Side -->
    <div class="login-visual">
        <div style="max-width: 400px;">
            <div style="font-size: 8rem; margin-bottom: 2rem; opacity: 0.1; font-weight: 900;">SMS</div>
            <h2 style="font-size: 3rem; font-weight: 900; line-height: 1.1; margin-bottom: 1.5rem;">
                简约、专业、<br/>高效。
            </h2>
            <p style="font-size: 1.125rem; opacity: 0.8; line-height: 1.6;">
                新一代学生信息管理系统，为您提供极致流畅的操作体验与最可靠的数据维护方案。
            </p>
        </div>
    </div>

    <!-- Right Form Side -->
    <div class="login-form-side">
        <div class="login-header">
            <span>Premium</span>
            <p>请登录您的管理员权限账号以继续。</p>
        </div>

        <% if (error != null) { %>
        <div style="background:#fef2f2; color:#b91c1c; padding:0.75rem 1rem; border-radius:8px; font-size:0.875rem; margin-bottom:1.5rem; display:flex; align-items:center; gap:0.5rem;">
                <span><%= error %></span>
        </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/login" method="post">
            <div class="form-group" style="margin-bottom: 1.25rem;">
                <label for="username">账号 Username</label>
                <input type="text" id="username" name="username" placeholder="管理员账号" required autofocus>
            </div>
            <div class="form-group" style="margin-bottom: 1.5rem;">
                <label for="password">密码 Password</label>
                <input type="password" id="password" name="password" placeholder="管理员密码" required>
            </div>
            <button type="submit" class="login-btn">
                立即登录
            </button>
        </form>

      
    </div>
</div>
</body>
</html>
