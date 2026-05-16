<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Department" %>
<%
    List<Department> departments = (List<Department>) request.getAttribute("departments");
    request.setAttribute("pageTitle", "系别管理 Departments");
%>
<jsp:include page="common/header.jsp" />

<div class="table-header-actions">
    <div class="search-input-wrapper">
        <form action="departments" method="get" class="search-form">
            <input type="text" name="keyword" class="search-input" placeholder="输入系号或名称搜索..." value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
            <span class="search-icon">🔍</span>
            <button type="submit" class="btn-search-submit">
                搜索
            </button>
        </form>
    </div>
    <button type="button" class="btn btn-primary" onclick="Modal.resetForm('dept-form'); Modal.show('#crud-modal');">
        新增系别
    </button>
</div>

<!-- CRUD Modal -->
<div id="crud-modal" class="modal-overlay">
    <div class="modal-box lg">
        <div class="modal-header">
            <h2>系别配置信息</h2>
            <button type="button" class="btn-close" onclick="Modal.hide('#crud-modal')">&times;</button>
        </div>
        <form id="dept-form" action="departments" method="post">
            <div class="form-grid" style="grid-template-columns: 1fr 1fr;">
                <div class="form-group">
                    <label>系编号 Dno</label>
                    <input type="text" name="dno" placeholder="如: D01" required>
                    <input type="hidden" name="oldDno">
                </div>
                <div class="form-group">
                    <label>系名称 Dname</label>
                    <input type="text" name="dname" placeholder="如: 计算机科学系" required>
                </div>
            </div>
            <div style="display:flex; gap:0.75rem; margin-top:2rem;">
                <input type="hidden" name="action" value="add">
                <button type="submit" class="btn btn-primary" style="flex:1;">
                    保存配置
                </button>
                <button type="button" class="btn btn-ghost" onclick="Modal.hide('#crud-modal')">
                    取消
                </button>
            </div>
        </form>
    </div>
</div>

<div class="card">
    <div class="card-title">现有系别清单</div>
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>系编号</th>
                    <th>系名称</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <% if(departments != null && !departments.isEmpty()) { for(Department d : departments) { %>
                <tr>
                    <td><code><%= d.getDno() %></code></td>
                    <td><span style="font-weight:600;"><%= d.getDname() %></span></td>
                    <td>
                        <div style="display:flex; gap:0.5rem;">
                            <button type="button" class="btn btn-ghost" style="padding:4px 8px; border:none;" title="编辑"
                                    data-dno="<%= d.getDno() %>" data-dname="<%= d.getDname() %>"
                                    onclick="Modal.fillForm(this.dataset); document.querySelector('#dept-form [name=action]').value='update'; document.querySelector('#dept-form [name=oldDno]').value=this.dataset.dno;">
                                编辑
                            </button>
                            <form id="delete-dept-<%= d.getDno() %>" action="departments" method="post" style="display:inline;">
                                <input type="hidden" name="dno" value="<%= d.getDno() %>">
                                <input type="hidden" name="action" value="delete">
                                <button type="button" class="btn btn-ghost" style="padding:4px 8px; border:none; color:var(--danger);" 
                                    onclick="Modal.confirm('确定要删除系别 [<%= d.getDname() %>] 吗？', () => document.getElementById('delete-dept-<%= d.getDno() %>').submit());">
                                    删除
                                </button>
                            </form>
                        </div>
                    </td>
                </tr>
                <% } } else { %>
                <tr>
                    <td colspan="3">
                        <div class="empty-state">
                            <p class="empty-text">暂无系别记录</p>
                        </div>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
