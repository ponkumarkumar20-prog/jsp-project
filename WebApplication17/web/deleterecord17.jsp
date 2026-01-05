<%-- 
    Document   : deleterecord17
    Created on : 21 Dec 2025, 5:08:55 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete User Record</title>
    </head>
      <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', Arial, sans-serif;
        }

        body {
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #ff6a00, #ee0979, #ff416c, #ff4b2b);
            background-size: 300% 300%;
            animation: gradientBG 10s ease infinite;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .delete-box {
            width: 400px;
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.3);
            text-align: center;
        }

        h2 {
            font-size: 32px;
            margin-bottom: 25px;
            color: #ff1744;
            background: linear-gradient(90deg, #ff512f, #ff1744);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        label {
            display: block;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 10px;
            color: #333;
        }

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

        @media (max-width: 480px) {
            .delete-box {
                width: 90%;
                padding: 30px;
            }

            h2 { font-size: 28px; }
            label { font-size: 16px; }
            input[type="submit"] { font-size: 16px; padding: 15px; }
        }
    </style>

    <body>
       


        <form action="deleteprocess.jsp" method="post">
            <label>Enter User ID To Delete</label>
            <input type="number" name="text1" required><br>

            
            

            <input type="submit" value="delete">
        </form>
    </body>
</html>
