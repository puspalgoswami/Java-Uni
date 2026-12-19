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
<head><title>Library Dashboard</title></head>
<body>
  <h2>Welcome, <%= student %>!</h2>
  <h3>Session ID: <%= session.getId() %></h3>
  <p>You are logged in to the library portal.</p>
  <ul>
    <li><a href="<%= response.encodeURL(request.getContextPath() + "/search.jsp") %>">Search books</a></li>
    <li><a href="<%= response.encodeURL(request.getContextPath() + "/reserve.jsp") %>">Reserve a book</a></li>
  </ul>
  <a href="<%= response.encodeURL(request.getContextPath() + "/logout") %>">Log out</a>
</body>
</html>
