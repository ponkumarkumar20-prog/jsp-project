<%-- 
    Document   : addrecord17
    Created on : 21 Dec 2025, 5:08:24 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Record</title>
    </head>
    <body>
     <style>
        /* Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            background: radial-gradient(circle at top left, #1d2671, #c33764);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px;
        }

        /* Glass Container */
        .glass {
            width: 900px;
            max-width: 100%;
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(15px);
            border-radius: 16px;
            padding: 30px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            animation: fadeIn 0.8s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            text-align: center;
            color: #fff;
            margin-bottom: 20px;
            letter-spacing: 1px;
        }

        /* Success Message */
        .success {
            background: linear-gradient(135deg, #00c853, #64dd17);
            color: #fff;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            font-weight: 600;
            margin-bottom: 20px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.2);
        }

        /* Table */
        table {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 10px;
            background: rgba(255,255,255,0.95);
        }

        table thead {
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        table th {
            color: #fff;
            padding: 14px;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 1px;
        }

        table td {
            padding: 14px;
            text-align: center;
            font-size: 14px;
            color: #333;
        }

        table tr:nth-child(even) {
            background: #f5f7ff;
        }

        table tr:hover {
            background: #e0e7ff;
            transition: 0.3s;
        }

        /* Responsive Table */
        @media (max-width: 768px) {
            table, thead, tbody, th, td, tr {
                display: block;
            }

            thead {
                display: none;
            }

            tr {
                margin-bottom: 15px;
                background: #fff;
                border-radius: 8px;
                padding: 10px;
            }

            td {
                text-align: right;
                padding-left: 50%;
                position: relative;
            }

            td::before {
                content: attr(data-label);
                position: absolute;
                left: 15px;
                font-weight: bold;
                text-transform: uppercase;
                color: #667eea;
            }
        }
    </style>
</head>

<body>

<div class="glass">
    <h2>User Records</h2>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/userdb", "root", "Mysql");

        int userID = Integer.parseInt(request.getParameter("text1"));
        String userName = request.getParameter("text2");
        String userpassword = request.getParameter("text3");

        String insert_query =
            "INSERT INTO userlogin VALUES ('"+userID+"', '"+userName+"', '"+userpassword+"')";

        Statement stmt = conn.createStatement();
        int res1 = stmt.executeUpdate(insert_query);

        if (res1 > 0) {
%>
        <div class="success">✔ Record Inserted Successfully</div>
<%
        }

        ResultSet rs = stmt.executeQuery("SELECT * FROM userlogin");
%>

        <table>
            <thead>
                <tr>
                    <th>User ID</th>
                    <th>Username</th>
                    <th>Password</th>
                </tr>
            </thead>
            <tbody>
<%
        while (rs.next()) {
%>
                <tr>
                    <td data-label="User ID"><%= rs.getInt(1) %></td>
                    <td data-label="Username"><%= rs.getString(2) %></td>
                    <td data-label="Password"><%= rs.getString(3) %></td>
                </tr>
<%
        }
        conn.close();
    } catch (Exception e) {
        out.println(e.getMessage());
    }
%>
            </tbody>
        </table>
</div>

</body>
</html>
