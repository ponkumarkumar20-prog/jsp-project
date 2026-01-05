<%-- 
    Document   : searchrecord17
    Created on : 21 Dec 2025, 5:09:11 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Search Result</title>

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
            background: linear-gradient(135deg, #6a11cb, #2575fc, #ff416c, #ff4b2b);
            background-size: 400% 400%;
            animation: gradientBG 12s ease infinite;
            padding: 30px;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Container box */
        .box {
            background: rgba(255,255,255,0.95);
            padding: 40px;
            border-radius: 25px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.35);
            width: 800px;
            text-align: center;
        }

        /* Heading */
        h2 {
            font-size: 36px;
            margin-bottom: 25px;
            background: linear-gradient(90deg, #ff512f, #dd2476);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Table styling */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            font-size: 18px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            font-weight: bold;
        }

        tr:nth-child(even) {
            background: #f2f4ff;
        }

        tr:hover {
            background: #e0e7ff;
        }

        /* Success/Error messages */
        .message {
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 20px;
            padding: 12px 20px;
            border-radius: 12px;
            display: inline-block;
        }

        .success {
            background: linear-gradient(135deg, #00c853, #64dd17);
            color: #fff;
        }

        .error {
            background: linear-gradient(135deg, #f44336, #ff7961);
            color: #fff;
        }

        /* Button */
        a {
            display: inline-block;
            margin-top: 20px;
            padding: 14px 30px;
            text-decoration: none;
            color: #fff;
            background: linear-gradient(135deg, #ff1744, #ff5252);
            border-radius: 30px;
            font-weight: bold;
            font-size: 16px;
            transition: 0.3s;
        }

        a:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 12px 25px rgba(0,0,0,0.3);
        }

        @media (max-width: 480px) {
            .box { width: 95%; padding: 30px; }
            h2 { font-size: 28px; }
            table { font-size: 16px; }
            a { font-size: 14px; padding: 12px 24px; }
        }
    </style>
</head>

<body>
    <div class="box">
        <h2>Search Result</h2>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection myconn = DriverManager.getConnection("jdbc:mysql://localhost:3306/userdb", "root", "Mysql");

                int userid = Integer.parseInt(request.getParameter("text1"));

                String query = "SELECT * FROM userlogin WHERE userid = '"+userid+"'";
                Statement state = myconn.createStatement();
                ResultSet result1 = state.executeQuery(query);

                if(result1.next()){
        %>
                    <table>
                        <tr>
                            <th>User ID</th>
                            <th>Username</th>
                            <th>Password</th>
                        </tr>
                        <tr>
                            <td><%= result1.getInt(1) %></td>
                            <td><%= result1.getString(2) %></td>
                            <td><%= result1.getString(3) %></td>
                        </tr>
                    </table>
        <%
                } else {
        %>
                    <div class="message error">⚠ No user found with ID <%= userid %></div>
        <%
                }

                myconn.close();
            } catch(Exception ex) {
        %>
                <div class="message error">Error: <%= ex.getMessage() %></div>
        <%
            }
        %>

        <a href="search.jsp">Search Again</a>
    </div>
</body>
</html>
