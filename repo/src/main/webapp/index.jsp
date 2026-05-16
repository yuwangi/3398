<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%  request.setAttribute("pageTitle", "仪表盘 Dashboard"); %>
<jsp:include page="common/header.jsp" />


<div class="stats-grid">
    <a href="students" class="stat-card-link">
        <div class="stat-card">
            <div class="stat-info">
                <span class="stat-label">在校学生 Student</span>
                <span class="stat-value">${studentCount}</span>
            </div>
        </div>
    </a>
    <a href="departments" class="stat-card-link">
        <div class="stat-card">
            <div class="stat-info">
                <span class="stat-label">活跃系别 Departments</span>
                <span class="stat-value">${deptCount}</span>
            </div>
        </div>
    </a>
    <a href="grades" class="stat-card-link">
        <div class="stat-card">
            <div class="stat-info">
                <span class="stat-label">开设课程 Courses</span>
                <span class="stat-value">${courseCount}</span>
            </div>
        </div>
    </a>
    <div class="stat-card">
        <div class="stat-info">
            <span class="stat-label">平均成绩 Avg Score</span>
            <span class="stat-value">${avgScore}</span>
        </div>
    </div>
</div>

<div class="card">
    <h2 class="card-title">系统操作指南</h2>
    <p style="color:var(--text-muted); line-height:1.6; margin-bottom:1rem;">
        欢迎使用<b>学生信息管理系统 Premium</b>。目前系统已通过 Docker 实现一键部署，并深度集成了数据库触发器与存储过程，确保数据的高度一致性与查询性能。
    </p>
    <div style="display:grid; grid-template-columns: 1fr 1fr; gap:2rem;">
        <div>
            <h4 style="margin-bottom:0.5rem; color:var(--primary);">数据库完整性</h4>
            <ul style="list-style:disc; margin-left:1.5rem; color:var(--text-muted);">
                <li>系别 ID 修改自动同步学生记录</li>
                <li>学生删除自动清理成绩档案</li>
                <li>触发器实时监控，无感运行</li>
            </ul>
        </div>
        <div>
            <h4 style="margin-bottom:0.5rem; color:var(--primary);">性能优化</h4>
            <ul style="list-style:disc; margin-left:1.5rem; color:var(--text-muted);">
                <li>存储过程封装联表复杂查询</li>
                <li>JDBC 连接池管理，毫秒级响应</li>
                <li>响应式 Web 界面，极致流畅</li>
            </ul>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
