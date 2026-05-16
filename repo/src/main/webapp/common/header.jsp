<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="model.User" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String username = (currentUser != null) ? currentUser.getUsername() : "Guest";
    String pageTitle = request.getAttribute("pageTitle") != null ? (String) request.getAttribute("pageTitle") : "工作台";
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %> - SMS Premium</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap">

    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/modern_ui.css?v=2026.2">
    <script src="<%= request.getContextPath() %>/js/common.js"></script>
    <style>
        .toast-container { position:fixed; top:1.5rem; right:1.5rem; z-index:9999; display:flex; flex-direction:column; gap:0.75rem; pointer-events:none; }
        .toast { display:flex; align-items:center; gap:0.875rem; padding:1rem 1.5rem; border-radius:16px; font-weight:600; font-size:0.9375rem; min-width:320px; max-width:480px; box-shadow:0 10px 40px -10px rgba(0,0,0,0.2); animation:slideIn 0.35s cubic-bezier(0.4,0,0.2,1); pointer-events:all; }
        .toast.error { background:#fef2f2; color:#b91c1c; border:1px solid #fecaca; }
        .toast.success { background:#f0fdf4; color:#166534; border:1px solid #bbf7d0; }
        .toast.info { background:#eff6ff; color:#1e40af; border:1px solid #bfdbfe; }
        .toast i { font-size:1.25rem; flex-shrink:0; }
        @keyframes slideIn { from { opacity:0; transform:translateX(40px); } to { opacity:1; transform:translateX(0); } }
    </style>
</head>
<body>
<div class="app-shell">
    <!-- Sidebar -->
    <aside class="sidebar">
        <div class="sidebar-logo">
            <span>SMS Premium</span>
        </div>
        <nav class="nav-links">
            <a href="<%= request.getContextPath() %>/dashboard" class="nav-item <%= request.getRequestURI().contains("index.jsp") || request.getRequestURI().contains("dashboard") ? "active" : "" %>">

                <span>仪表盘 Dashboard</span>
            </a>
            <a href="<%= request.getContextPath() %>/departments" class="nav-item <%= request.getRequestURI().contains("departments") ? "active" : "" %>">

                <span>院系构架</span>
            </a>
            <a href="<%= request.getContextPath() %>/students" class="nav-item <%= request.getRequestURI().contains("students") ? "active" : "" %>">

                <span>学生档案</span>
            </a>
            <a href="<%= request.getContextPath() %>/grades" class="nav-item <%= request.getRequestURI().contains("grades") ? "active" : "" %>">

                <span>成绩汇总</span>
            </a>
            <a href="<%= request.getContextPath() %>/logs.jsp" class="nav-item <%= request.getRequestURI().contains("logs") ? "active" : "" %>">

                <span>系统日志</span>
            </a>
        </nav>
        
        <div class="sidebar-footer">
            <div class="version-tag">Build v2.1.0</div>
        </div>
    </aside>

    <!-- Main -->
    <main class="main-content">
        <!-- Top Bar -->
        <div class="top-bar">
            <div class="top-bar-left">
                <h1><%= pageTitle %></h1>
                <p>实时监控与教学管理平台</p>
            </div>
            
            <div class="top-bar-right">
                <div class="user-profile">
                    <div class="user-info">
                        <div class="user-name"><%= username %></div>
                        <div class="user-role">Administrator</div>
                    </div>
                    <div class="user-avatar-wrapper">
                        <div class="user-avatar"><%= username.substring(0, 1).toUpperCase() %></div>
                        <div class="status-indicator"></div>
                    </div>
                </div>
                <div class="divider-v"></div>
                <a href="<%= request.getContextPath() %>/login?action=logout" class="btn-logout-premium" title="安全退出系统">

                    <span>退出系统</span>
                </a>
            </div>
        </div>
        <!-- Page Content -->
        <div class="page-content">
