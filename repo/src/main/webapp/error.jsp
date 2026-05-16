<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isErrorPage="true" %>
<%
    request.setAttribute("pageTitle", "系统错误 Error");
%>
<jsp:include page="common/header.jsp" />

<div class="card" style="text-align: center; padding: 4rem 2rem;">
    <div style="font-size: 4rem; color: var(--danger); margin-bottom: 1.5rem;">⚠️</div>
    <h2 style="font-size: 1.5rem; font-weight: 700; margin-bottom: 1rem;">抱歉，系统遇到了一些问题</h2>
    <p style="color: var(--text-muted); margin-bottom: 2rem;">
        我们已经记录了这次错误并会尽快处理。您可以尝试刷新页面或返回首页。
    </p>
    <div style="display: flex; gap: 1rem; justify-content: center;">
        <a href="<%= request.getContextPath() %>/dashboard" class="btn btn-primary">返回仪表盘</a>
        <button onclick="location.reload()" class="btn btn-ghost">刷新重试</button>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
