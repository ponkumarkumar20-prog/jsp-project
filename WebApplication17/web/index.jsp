<%-- 
    Document   : index
    Created on : 21 Dec 2025, 8:02:31 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Page</title>
    </head>
    <style>
       body {
    margin: 0;
    padding: 0;
    height: 100vh;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
    display: flex;
    justify-content: center;
    align-items: center;
    animation: bgMove 6s infinite alternate;
}


        @keyframes bgMove {
            0% { background-position: left; }
            100% { background-position: right; }
        }

        .login-box {
            width: 360px;
            padding: 35px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 15px 30px rgba(0,0,0,0.25);
            animation: slideIn 1.2s ease;
        }

        @keyframes slideIn {
            from {
                transform: translateY(-60px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .login-box h1 {
            text-align: center;
            color: #5a4fcf;
            font-size: 30px;
            margin-bottom: 30px;
            animation: fadeText 2s ease;
        }

        @keyframes fadeText {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        label {
            font-size: 15px;
            color: #444;
            font-weight: 600;
        }

        input[type="text"],
        input[type="password"] {
            width: 100%;
            padding: 12px;
            margin: 8px 0 22px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
            transition: 0.3s;
        }

        input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 8px rgba(102,126,234,0.5);
        }

        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 25px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.4s;
        }

        input[type="submit"]:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 15px rgba(0,0,0,0.3);
        }
    </style>
    <body>
        
        <form action="process17.jsp">

    <div class="login-box">
        <h1>Login Your Page</h1>

        <form action="process.jsp" method="post">
            <label>Enter Username</label>
            <input type="text" name="text1" required><br>

            <label>Enter Password</label>
            <input type="password" name="text2" required><br>
            

            <input type="submit" value="Login">
        </form>
    </div>
    </body>
</html>
