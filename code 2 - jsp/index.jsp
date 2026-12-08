<html>
<head>
    <title>JSP Addition</title>
</head>
<body>

    <h2>Addition of Two Numbers</h2>

    <%
        int a = 10;
        int b = 20;
        int sum = a + b;
    %>

    <p>First Number: <%= a %></p>
    <p>Second Number: <%= b %></p>
    <h3>Sum = <%= sum %></h3>

</body>
</html>