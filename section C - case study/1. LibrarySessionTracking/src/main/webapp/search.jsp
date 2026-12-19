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
<head><title>Search Books</title></head>
<body>
  <h2>Search Books</h2>
  <p>Welcome, <%= student %>. Your session is still active.</p>
  <form method="get" action="<%= response.encodeURL(request.getContextPath() + "/search.jsp") %>">
    <label>Book title: <input name="q" value="<%= request.getParameter("q") == null ? "" : request.getParameter("q") %>"></label>
    <button type="submit">Search</button>
  </form>
  <% if (request.getParameter("q") != null) { %>
    <p>Demo result: Searching for "<%= request.getParameter("q") %>" (connect this page to a book database for real results).</p>
  <% } %>
  <p><a href="<%= response.encodeURL(request.getContextPath() + "/dashboard.jsp") %>">Dashboard</a></p>
  <p><a href="<%= response.encodeURL(request.getContextPath() + "/reserve.jsp") %>">Reserve a book</a></p>
</body>
</html>
