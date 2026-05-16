<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    List<Map<String, Object>> procResults = (List<Map<String, Object>>) request.getAttribute("procResults");
    String currentSex = request.getParameter("sex") == null ? "" : request.getParameter("sex");
    request.setAttribute("pageTitle", "综合演示 Lab");
%>
<jsp:include page="common/header.jsp" />

<div class="card">
    <h2 class="card-title">存储过程调用演示</h2>
    <p style="color:var(--text-muted); margin-bottom:1.5rem;">
        该页面演示了在应用界面中通过直接编程方式调用数据库<b>存储过程</b> `GetStudentInfoByGender`。该过程支持传入性别参数，自动通过联表查询汇总学生、系别及成绩。
    </p>
    <form action="experiment" method="get">
        <div style="display:flex; gap:1rem; align-items:flex-end;">
            <div class="form-group" style="flex:1;">
                <label>传入参数：性别</label>
                <select name="sex">
                    <option value="" <%= currentSex.equals("") ? "selected" : "" %>>全校学生 (NULL)</option>
                    <option value="男" <%= currentSex.equals("男") ? "selected" : "" %>>男性师生 (M)</option>
                    <option value="女" <%= currentSex.equals("女") ? "selected" : "" %>>女性师生 (F)</option>
                </select>
            </div>
            <button type="submit" class="btn btn-primary" style="height:42px;">
                执行底层存储过程
            </button>
        </div>
    </form>
</div>

<% if (procResults != null) { %>
<div class="card">
    <h2 class="card-title">查询分析结果</h2>
    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>学号</th>
                    <th>姓名</th>
                    <th>性别</th>
                    <th>年龄</th>
                    <th>院系名称</th>
                    <th>课程 ID</th>
                    <th>考核分数</th>
                </tr>
            </thead>
            <tbody>
                <% if(!procResults.isEmpty()) { for (Map<String, Object> row : procResults) { %>
                <tr>
                    <td><code><%= row.get("Sno") %></code></td>
                    <td><%= row.get("Sname") %></td>
                    <td><%= row.get("Ssex") %></td>
                    <td><%= row.get("Sage") %></td>
                    <td><span class="badge badge-blue"><%= row.get("Dname") == null ? "无所属系" : row.get("Dname") %></span></td>
                    <td><%= row.get("Cno") == null ? "-" : row.get("Cno") %></td>
                    <td>
                        <span style="font-weight:600;"><%= row.get("Score") == null ? "N/A" : row.get("Score") %></span>
                    </td>
                </tr>
                <% } } else { %>
                <tr><td colspan="7" style="text-align:center; color:var(--text-muted); padding:2rem;">未检索到相关数据</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>
<% } %>

<div class="card" style="background: #fffbeb;">
    <h2 class="card-title" style="color:#92400e;">触发器实时监控</h2>
    <p style="color:#92400e; font-size:0.9rem;">
        数据库已部署后台触发器，您可以前往“系别管理”修改系号，然后在“学生管理”观察联动效果；或删除学生记录，验证成绩自动销毁逻辑。
    </p>
</div>

<jsp:include page="common/footer.jsp" />
