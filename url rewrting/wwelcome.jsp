<%
HttpSession s = request.getSession(false);

if(s != null && s.getAttribute("user") != null) {
%>

<h2>Welcome</h2>
<a href="<%= response.encodeURL(books.jsp)" %></a>

<%
} else {
    response.sendRedirect(login.jsp);
}
%>