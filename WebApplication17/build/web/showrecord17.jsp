<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Show Record</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef2f7;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-top: 20px;
        }

        table {
            margin: auto;
            border-collapse: collapse;
            width: 60%;
            background-color: white;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
        }

        th {
            background-color: #3498db;
            color: white;
            padding: 12px;
            font-size: 17px;
        }

        td {
            padding: 10px;
            text-align: center;
            font-size: 15px;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background-color: #f2f2f2;
        }
    </style>
</head>

<body>

<h2>Show Record</h2>

<table>
    <tr>
        <th>User ID</th>
        <th>Username</th>
        <th>Password</th>
    </tr>

<%
Connection myconn = null;
Statement stmt = null;
ResultSet rs = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    myconn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/userdb",
            "root",
            "Mysql"
    );

    stmt = myconn.createStatement();
    rs = stmt.executeQuery("SELECT * FROM userlogin");

    while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt(1) %></td>
        <td><%= rs.getString(2) %></td>
        <td><%= rs.getString(3) %></td>
    </tr>
<%
    }
}
catch (Exception e) {
    out.println("<tr><td colspan='3' style='color:red;'>"+e+"</td></tr>");
}
finally {
    if (rs != null) rs.close();
    if (stmt != null) stmt.close();
    if (myconn != null) myconn.close();
}
%>

</table>

</body>
</html>
