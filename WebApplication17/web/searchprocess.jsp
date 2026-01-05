<%-- 
    Document   : searchprocess
    Created on : 21 Dec 2025, 8:45:28 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search User Details</title>
    </head>
        <style>
        /* Reset and font */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', Arial, sans-serif;
        }

        /* Animated background gradient */
        body {
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #ff416c, #ff4b2b, #fcb045, #ff6a00);
            background-size: 300% 300%;
            animation: gradientBG 10s ease infinite;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Login box styling */
        .login-box {
            width: 400px;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 25px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.35);
            text-align: center;
        }

        /* Heading */
        h1 {
            font-size: 36px;
            margin-bottom: 30px;
            color: #ff1744;
            background: linear-gradient(90deg, #ff512f, #ff1744);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Labels */
        label {
            display: block;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 10px;
            color: #333;
        }

        /* Input field */
        input[type="number"] {
            width: 100%;
            padding: 15px;
            font-size: 16px;
            border-radius: 10px;
            border: 2px solid #ff1744;
            margin-bottom: 25px;
            transition: all 0.3s;
        }

        input[type="number"]:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(255, 23, 68, 0.5);
        }

        /* Submit button */
        input[type="submit"] {
            width: 100%;
            padding: 18px;
            font-size: 18px;
            font-weight: bold;
            border-radius: 30px;
            border: none;
            color: #fff;
            background: linear-gradient(135deg, #ff1744, #ff5252, #ff6a00);
            cursor: pointer;
            transition: all 0.3s;
        }

        input[type="submit"]:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
            background: linear-gradient(135deg, #ff5252, #ff6a00, #ff1744);
        }

        /* Responsive */
        @media (max-width: 480px) {
            .login-box { width: 90%; padding: 30px; }
            h1 { font-size: 28px; }
            label { font-size: 16px; }
            input[type="submit"] { font-size: 16px; padding: 15px; }
        }
    </style>
    <body>
       <form action="searchrecord17.jsp">

    <div class="login-box">
        <h1>Login Your Page</h1>

        <form action="searchrecord17.jsp" method="post">
            <label>Enter User ID</label>
            <input type="number" name="text1" required><br>

            
            

            <input type="submit" value="Login">
        </form>
    </div>
    </body>
</html>
