<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head><title>Library Login</title></head>
<body>
  <h2>College Library Portal</h2>
  <form method="post" action="<%= response.encodeURL(request.getContextPath() + "/login") %>">
    <label>Username: <input name="username" required></label><br><br>
    <label>Password: <input type="password" name="password" required></label><br><br>
    <button type="submit">Log in</button>
  </form>
  <% if ("1".equals(request.getParameter("error"))) { %>
    <p style="color:red">Invalid username or password.</p>
  <% } %>
  <p>Demo login: <b>student</b> / <b>1234</b></p>
</body>
</html>
