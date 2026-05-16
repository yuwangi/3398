<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
        </div><!-- end page-content -->
    </main><!-- end main-content -->
</div><!-- end app-shell -->

<%-- Toast Notification System --%>
<div class="toast-container" id="toast-container"></div>
<script>
(function() {
    var messages = [];
    <% 
        String errMsg = (String) request.getAttribute("errorMsg");
        if (errMsg == null) {
            errMsg = (String) session.getAttribute("errorMsg");
            if (errMsg != null) session.removeAttribute("errorMsg");
        }
        if (errMsg != null) { 
    %>
    messages.push({type:'error', icon:'fa-circle-xmark', text:'<%= errMsg.replace("'","\\'") %>'});
    <% } %>
    
    <% 
        String okMsg = (String) request.getAttribute("successMsg");
        if (okMsg == null) {
            okMsg = (String) session.getAttribute("successMsg");
            if (okMsg != null) session.removeAttribute("successMsg");
        }
        if (okMsg != null) { 
    %>
    messages.push({type:'success', icon:'fa-circle-check', text:'<%= okMsg.replace("'","\\'") %>'});
    <% } %>
    
    var container = document.getElementById('toast-container');
    messages.forEach(function(m) {
        var t = document.createElement('div');
        t.className = 'toast ' + m.type;
        t.innerHTML = '<span>' + m.text + '</span>';
        container.appendChild(t);
        setTimeout(function() {
            t.style.transition = 'opacity 0.4s, transform 0.4s';
            t.style.opacity = '0';
            t.style.transform = 'translateX(40px)';
            setTimeout(function() { container.removeChild(t); }, 400);
        }, 4000);
    });
})();
</script>
</body>
</html>
