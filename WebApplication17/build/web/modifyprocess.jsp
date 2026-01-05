<%-- 
    Document   : modifyprocess
    Created on : 21 Dec 2025, 9:41:34 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Modify Record</title>
    </head>
    <style>
        body {
            margin: 0;
            min-height: 100vh;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #ff512f, #dd2476, #24c6dc);
            background-size: 300% 300%;
            animation: bgMove 8s ease infinite;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        @keyframes bgMove {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .box {
            width: 800px;
            background: rgba(255,255,255,0.9);
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.35);
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            background: linear-gradient(90deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .success {
            text-align: center;
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 10px;
            background: linear-gradient(135deg, #00c853, #64dd17);
            color: #fff;
            font-weight: bold;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            padding: 12px;
        }

        td {
            padding: 12px;
            text-align: center;
            color: #333;
        }

        tr:nth-child(even) {
            background: #f2f4ff;
        }

        tr:hover {
            background: #e0e7ff;
        }
    </style>
</head>

<body>

<div class="box">
    <h2>User Update Result</h2>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/userdb", "root", "Mysql");

        int oldID = Integer.parseInt(request.getParameter("text1"));
        int newID = Integer.parseInt(request.getParameter("text2"));
        String newname = request.getParameter("text3");
        String password = request.getParameter("text4");

        String Update_query =
            "UPDATE userlogin SET userid='"+newID+"', username='"+newname+
            "', userpassword='"+password+"' WHERE userid='"+oldID+"'";

        Statement stmt = conn.createStatement();
        int result1 = stmt.executeUpdate(Update_query);

        if (result1 > 0) {
%>
        <div class="success">✔ User Updated Successfully</div>
<%
        }

        ResultSet see = stmt.executeQuery("SELECT * FROM userlogin");
%>

        <table>
            <tr>
                <th>User ID</th>
                <th>Username</th>
                <th>Password</th>
            </tr>

<%
        while (see.next()) {
%>
            <tr>
                <td><%= see.getInt(1) %></td>
                <td><%= see.getString(2) %></td>
                <td><%= see.getString(3) %></td>
            </tr>
<%
        }
        conn.close();
    } catch (Exception ex) {
        out.println(ex.getMessage());
    }
%>
        </table>
</div>

</body>
</html>
