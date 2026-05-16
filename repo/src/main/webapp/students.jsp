<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Student" %>
<%@ page import="model.Department" %>
<%
    List<Student> students = (List<Student>) request.getAttribute("students");
    List<Department> departments = (List<Department>) request.getAttribute("departments");
    request.setAttribute("pageTitle", "学生管理 Students");
%>
<jsp:include page="common/header.jsp" />

<div class="table-header-actions">
    <div class="search-input-wrapper">
        <form action="students" method="get" class="search-form">
            <input type="text" name="keyword" class="search-input" placeholder="输入学号或姓名进行精准搜索..." value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
            <span class="search-icon">🔍</span>
            <button type="submit" class="btn-search-submit">
                搜索
            </button>
        </form>
    </div>
    <button type="button" class="btn btn-primary" onclick="Modal.resetForm('student-form'); Modal.show('#crud-modal');">
        登记新学生
    </button>
</div>

<% if (request.getAttribute("errorMsg") != null) { %>
<div style="background:#fef2f2; border:1px solid #fecaca; color:#b91c1c; padding:0.875rem 1.25rem; border-radius:12px; margin-bottom:1.5rem; font-weight:600; display:flex; align-items:center; gap:0.75rem;">

    <%= request.getAttribute("errorMsg") %>
</div>
<% } %>

<!-- CRUD Modal -->
<div id="crud-modal" class="modal-overlay">
    <div class="modal-box lg">
        <div class="modal-header">
            <h2>学生档案管理 Student Profile</h2>
            <button type="button" class="btn-close" onclick="Modal.hide('#crud-modal')">&times;</button>
        </div>
        <form id="student-form" action="students" method="post">
            <input type="hidden" name="oldSno">
            <div class="form-grid">
                <div class="form-group">
                    <label>学号 Sno</label>
                    <input type="text" name="sno" placeholder="如: 2023001" required>
                </div>
                <div class="form-group">
                    <label>姓名 Sname</label>
                    <input type="text" name="sname" placeholder="姓名" required>
                </div>
                <div class="form-group">
                    <label>性别 Sex</label>
                    <select name="ssex">
                        <option value="男">男</option>
                        <option value="女">女</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>年龄 Age</label>
                    <input type="number" name="sage" placeholder="18-25" required>
                </div>
                <div class="form-group">
                    <label>所属系别 Dept</label>
                    <select name="dno">
                        <option value="">请选择系别...</option>
                        <% if(departments != null) { for(Department d : departments) { %>
                            <option value="<%= d.getDno() %>"><%= d.getDname() %> (<%= d.getDno() %>)</option>
                        <% } } %>
                    </select>
                </div>
            </div>
            <div style="display:flex; gap:0.75rem; margin-top:2rem;">
                <input type="hidden" name="action" value="add">
                <button type="submit" class="btn btn-primary" style="flex:1;">
                    确认提交
                </button>
                <button type="button" class="btn btn-ghost" onclick="Modal.hide('#crud-modal')">
                    取消
                </button>
            </div>
        </form>
    </div>
</div>

<div class="card">
    <div class="card-title">学生档案清单</div>
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>学号</th>
                    <th>姓名</th>
                    <th>性别</th>
                    <th>年龄</th>
                    <th>系别号</th>
                    <th>状态</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <% if(students != null && !students.isEmpty()) { for(Student s : students) { %>
                <tr>
                    <td><code><%= s.getSno() %></code></td>
                    <td><span style="font-weight:600;"><%= s.getSname() %></span></td>
                    <td>
                        <span class="badge <%= "男".equals(s.getSsex()) ? "badge-blue" : "badge-green" %>">
                            <%= s.getSsex() %>
                        </span>
                    </td>
                    <td><%= s.getSage() %></td>
                    <td><code><%= s.getDno() == null ? "N/A" : s.getDno() %></code></td>
                    <td><span class="badge badge-green">在籍</span></td>
                    <td>
                        <div style="display:flex; gap:0.5rem;">
                            <button type="button" class="btn btn-ghost" style="padding:4px 8px; border:none;" title="编辑"
                                    data-sno="<%= s.getSno() %>" data-sname="<%= s.getSname() %>" data-ssex="<%= s.getSsex() %>" 
                                    data-sage="<%= s.getSage() %>" data-dno="<%= s.getDno() %>"
                                    onclick="Modal.fillForm(this.dataset); document.querySelector('#student-form [name=action]').value='update'; document.querySelector('#student-form [name=oldSno]').value=this.dataset.sno;">
                                编辑
                            </button>
                            <form id="delete-form-<%= s.getSno() %>" action="students" method="post" style="display:inline;">
                                <input type="hidden" name="sno" value="<%= s.getSno() %>">
                                <input type="hidden" name="action" value="delete">
                                <button type="button" class="btn btn-ghost" style="padding:4px 8px; border:none; color:var(--danger);" 
                                    onclick="Modal.confirm('确定要删除学生 [<%= s.getSname() %>] 吗？', () => document.getElementById('delete-form-<%= s.getSno() %>').submit());">
                                    删除
                                </button>
                            </form>
                        </div>
                    </td>
                </tr>
                <% } } else { %>
                <tr>
                    <td colspan="6">
                        <div class="empty-state">
                            <p class="empty-text">暂无学生档案</p>
                        </div>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
