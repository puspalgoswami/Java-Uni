<%@ page contentType="text/html;charset=UTF-8" session="true" %>
<%
    String student = (String) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect(response.encodeRedirectURL(request.getContextPath() + "/login.jsp"));
        return;
    }
%>
<!DOCTYPE html>
<html>
<head><title>Reserve a Book</title></head>
<body>
  <h2>Reserve a Book</h2>
  <p>Welcome, <%= student %>. Your session is still active.</p>
  <form method="post" action="<%= response.encodeURL(request.getContextPath() + "/reserve.jsp") %>">
    <label>Book title: <input name="bookTitle" required></label>
    <button type="submit">Reserve</button>
  </form>
  <% if ("POST".equalsIgnoreCase(request.getMethod())) { %>
    <p>Demo: reservation request received for "<%= request.getParameter("bookTitle") %>".</p>
  <% } %>
  <p><a href="<%= response.encodeURL(request.getContextPath() + "/dashboard.jsp") %>">Dashboard</a></p>
  <p><a href="<%= response.encodeURL(request.getContextPath() + "/search.jsp") %>">Search books</a></p>
</body>
</html>
