<%-- 
    Document   : deleteprocess
    Created on : 21 Dec 2025, 9:28:10 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Deleted Sucessfully</title>
    </head>
    <style>
        /* Reset and font */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', Arial, sans-serif;
        }

        /* Body background gradient animation */
        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #ff416c, #ff4b2b, #fcb045, #ff6a00);
            background-size: 300% 300%;
            animation: bgMove 10s ease infinite;
            padding: 20px;
        }

        @keyframes bgMove {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Container box */
        .box {
            width: 850px;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 25px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.35);
            text-align: center;
        }

        /* Heading style */
        h2 {
            font-size: 36px;
            margin-bottom: 20px;
            background: linear-gradient(90deg, #ff512f, #ff1744);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Success or warning message */
        .message {
            font-size: 20px;
            color: #fff;
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 25px;
            display: inline-block;
            font-weight: bold;
        }

        .success { background: linear-gradient(135deg, #00c853, #64dd17); }
        .error { background: linear-gradient(135deg, #f44336, #ff7961); }

        /* Table styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th {
            padding: 15px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            font-size: 16px;
        }

        td {
            padding: 12px;
            text-align: center;
            font-size: 16px;
            color: #333;
        }

        tr:nth-child(even) { background: #f2f4ff; }
        tr:hover { background: #e0e7ff; }

        /* Button to go back */
        a {
            display: inline-block;
            margin-top: 25px;
            padding: 16px 36px;
            text-decoration: none;
            color: #fff;
            background: linear-gradient(135deg, #ff1744, #ff5252, #ff6a00);
            border-radius: 30px;
            font-weight: bold;
            font-size: 18px;
            transition: all 0.3s;
        }

        a:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 12px 25px rgba(0,0,0,0.3);
        }

        @media (max-width: 480px) {
            .box { width: 95%; padding: 30px; }
            h2 { font-size: 28px; }
            .message { font-size: 18px; padding: 12px; }
            a { font-size: 16px; padding: 14px 28px; }
        }
    </style>
</head>

<body>

<div class="box">
<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/userdb", "root", "Mysql");

        int userID = Integer.parseInt(request.getParameter("text1"));

        String delete_query = "DELETE FROM userlogin WHERE userid = '"+userID+"'";
        Statement stmt = conn.createStatement();
        int re = stmt.executeUpdate(delete_query);

        if(re > 0){
%>
        <div class="message success">✔ User Deleted Successfully</div>
<%
        } else {
%>
        <div class="message error">⚠ No User Found with ID <%= userID %></div>
<%
        }

        String select1 = "SELECT * FROM userlogin";
        ResultSet res = stmt.executeQuery(select1);
%>
        <table>
            <tr>
                <th>User ID</th>
                <th>Username</th>
                <th>Password</th>
            </tr>
<%
        while(res.next()){
%>
            <tr>
                <td><%= res.getInt(1) %></td>
                <td><%= res.getString(2) %></td>
                <td><%= res.getString(3) %></td>
            </tr>
<%
        }
        conn.close();
    } catch(Exception ex){
%>
    <div class="message error">Error: <%= ex.getMessage() %></div>
<%
    }
%>
        </table>
        <a href="delete.jsp">Delete Another User</a>
</div>

</body>
</html>

