<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="model.Grade" %>
<%@ page import="model.Student" %>
<%
    List<Object[]> grades = (List<Object[]>) request.getAttribute("grades");
    List<Student> students = (List<Student>) request.getAttribute("students");
    request.setAttribute("pageTitle", "成绩管理 Grades");
%>
<jsp:include page="common/header.jsp" />

<div class="table-header-actions">
    <div class="search-input-wrapper">
        <form action="grades" method="get" class="search-form">
            <input type="text" name="keyword" class="search-input" placeholder="搜索学号、姓名或课程代码..." value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
            <span class="search-icon">🔍</span>
            <button type="submit" class="btn-search-submit">
                搜索
            </button>
        </form>
    </div>
    <button type="button" class="btn btn-primary" onclick="Modal.resetForm('grade-form'); Modal.show('#crud-modal');">
        登记成绩
    </button>
</div>

<!-- CRUD Modal -->
<div id="crud-modal" class="modal-overlay">
    <div class="modal-box lg">
        <div class="modal-header">
            <h2>成绩录入 / 修正</h2>
            <button type="button" class="btn-close" onclick="Modal.hide('#crud-modal')">&times;</button>
        </div>
        <form id="grade-form" action="grades" method="post">
            <input type="hidden" name="oldSno">
            <input type="hidden" name="oldCno">
            <div class="form-grid">
                <div class="form-group">
                    <label>选择学生</label>
                    <select name="sno" required>
                        <option value="">请选择学生姓名/学号...</option>
                        <% if(students != null) { for(Student s : students) { %>
                            <option value="<%= s.getSno() %>"><%= s.getSname() %> (<%= s.getSno() %>)</option>
                        <% } } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>课程编号 Cno</label>
                    <input type="text" name="cno" placeholder="如: C01" required>
                </div>
                <div class="form-group" style="grid-column: span 2;">
                    <label>最终评分 Score</label>
                    <input type="number" name="score" min="0" max="100" placeholder="0-100" required>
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
    <div class="card-title">学生成绩单</div>
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>学号</th>
                    <th>姓名</th>
                    <th>课程号</th>
                    <th>分数</th>
                    <th>评级</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <% if(grades != null && !grades.isEmpty()) { for(Object[] g : grades) { %>
                <tr>
                    <td><code><%= g[0] %></code></td>
                    <td><span style="font-weight:600;"><%= g[1] %></span></td>
                    <td><code><%= g[2] %></code></td>
                    <td>
                        <span class="score-value <%= (int)g[3] >= 60 ? "score-pass" : "score-fail" %>">
                            <%= g[3] %>
                        </span>
                    </td>
                    <td>
                        <% if((int)g[3] >= 90) { %><span class="badge badge-blue">优秀</span>
                        <% } else if((int)g[3] >= 60) { %><span class="badge badge-green">及格</span>
                        <% } else { %><span class="badge badge-red">不及格</span><% } %>
                    </td>
                    <td>
                        <div style="display:flex; gap:0.5rem;">
                            <button type="button" class="btn btn-ghost" style="padding:4px 8px; border:none;" title="编辑"
                                    data-sno="<%= g[0] %>" data-cno="<%= g[2] %>" data-score="<%= g[3] %>"
                                    onclick="Modal.fillForm(this.dataset); document.querySelector('#grade-form [name=action]').value='update'; document.querySelector('#grade-form [name=oldSno]').value=this.dataset.sno; document.querySelector('#grade-form [name=oldCno]').value=this.dataset.cno;">
                                编辑
                            </button>
                            <form id="delete-grade-<%= g[0] %>-<%= g[2] %>" action="grades" method="post" style="display:inline;">
                                <input type="hidden" name="sno" value="<%= g[0] %>">
                                <input type="hidden" name="cno" value="<%= g[2] %>">
                                <input type="hidden" name="action" value="delete">
                                <button type="button" class="btn btn-ghost" style="padding:4px 8px; border:none; color:var(--danger);"
                                    onclick="Modal.confirm('确定要删除这条成绩记录吗？', () => document.getElementById('delete-grade-<%= g[0] %>-<%= g[2] %>').submit());">
                                    注销
                                </button>
                            </form>
                        </div>
                    </td>
                </tr>
                <% } } else { %>
                <tr>
                    <td colspan="5">
                        <div class="empty-state">
                            <p class="empty-text">暂无成绩记录</p>
                        </div>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="common/footer.jsp" />
