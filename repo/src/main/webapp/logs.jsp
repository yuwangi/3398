<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="dao.LogDAO" %>
<%
    LogDAO logDAO = new LogDAO();
    String action = request.getParameter("action");
    if ("clear".equals(action)) {
        logDAO.clearLogs();
        response.sendRedirect("logs.jsp");
        return;
    }
    List<Object[]> logs = logDAO.getAllLogs();
    request.setAttribute("pageTitle", "系统运行日志 System Logs");
%>
<jsp:include page="common/header.jsp" />

<div class="table-header-actions">
    <div style="font-size: 0.875rem; color: var(--text-muted);">
        展示最近 100 条系统异常与运行记录
    </div>
    <div style="display:flex; gap:0.5rem;">
        <button type="button" class="btn btn-danger" onclick="Modal.confirm('确定要清空所有日志记录吗？', () => location.href='logs.jsp?action=clear')">
            清空日志
        </button>
    </div>
</div>

<div class="card">
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th style="width: 80px;">级别</th>
                    <th>消息</th>
                    <th>来源 URI</th>
                    <th style="width: 180px;">时间</th>
                    <th style="width: 80px;">操作</th>
                </tr>
            </thead>
            <tbody>
                <% if(logs != null && !logs.isEmpty()) { for(Object[] log : logs) { %>
                <tr>
                    <td>
                        <span class="badge <%= "ERROR".equals(log[1]) ? "badge-red" : "badge-blue" %>">
                            <%= log[1] %>
                        </span>
                    </td>
                    <td>
                        <div style="font-weight:600;"><%= log[2] %></div>
                        <% if(log[3] != null) { %>
                            <div style="margin-top:0.5rem; font-size:0.75rem; color:var(--text-muted); max-height: 100px; overflow-y:auto; background:#f3f4f6; padding:0.5rem; border-radius:4px; font-family:monospace; white-space:pre-wrap;"><%= log[3] %></div>
                        <% } %>
                    </td>
                    <td><code><%= log[4] != null ? log[4] : "System" %></code></td>
                    <td><span style="font-size:0.8rem; color:var(--text-muted);"><%= log[5] %></span></td>
                    <td>
                        <button type="button" class="btn btn-ghost" style="padding:4px 8px; border:none;" 
                                onclick="showLogDetail('<%= log[1] %>', '<%= ((String)log[2]).replace("'", "\\'").replace("\n", " ") %>', '<%= log[3] != null ? "HAS_STACK" : "" %>')">
                            查看
                        </button>
                        <% if(log[3] != null) { %>
                            <div id="stack-<%= log[0] %>" style="display:none;"><%= log[3] %></div>
                        <% } %>
                    </td>
                </tr>
                <% } } %>
            </tbody>
        </table>
    </div>
</div>

<script>
function showLogDetail(level, msg, hasStack) {
    let content = msg;
    // We can't easily pass the stack trace via string if it's large and complex, 
    // so we'd normally fetch it or read from a hidden element.
    Modal.alert('日志详情 [' + level + ']', content);
}
</script>

<jsp:include page="common/footer.jsp" />
