<%-- 
    Document   : modifyrecord17
    Created on : 21 Dec 2025, 5:08:38 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Modifyprocess Page</title>
    </head>
    <body>
<style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            font-family: 'Poppins', Arial, sans-serif;
            background: linear-gradient(135deg,
                #ff9a9e,
                #fad0c4,
                #a18cd1,
                #fbc2eb
            );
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

        .update-box {
            width: 420px;
            background: rgba(255, 255, 255, 0.25);
            backdrop-filter: blur(16px);
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.25);
            border: 2px solid rgba(255,255,255,0.4);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            font-size: 26px;
            background: linear-gradient(90deg, #ff512f, #dd2476, #24c6dc);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        label {
            font-weight: 600;
            font-size: 14px;
            color: #333;
            margin-bottom: 6px;
            display: block;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 18px;
            border-radius: 10px;
            border: none;
            font-size: 14px;
            background: rgba(255,255,255,0.9);
            transition: 0.3s;
        }

        input:focus {
            outline: none;
            box-shadow: 0 0 0 3px rgba(255, 81, 47, 0.6);
        }

        input[type="submit"] {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            letter-spacing: 1px;
            transition: all 0.3s ease;
        }

        input[type="submit"]:hover {
            background: linear-gradient(135deg, #24c6dc, #514a9d);
            transform: translateY(-3px) scale(1.02);
            box-shadow: 0 10px 25px rgba(0,0,0,0.35);
        }

        @media (max-width: 480px) {
            .update-box {
                width: 90%;
            }
        }
    </style>
    

    
        <form action="modifyprocess.jsp" method="post">
             <label>Enter Old User ID</label>
             <input type="number" name="text1" required><br>
              <label>Enter New User ID</label>
            <input type="number" name="text2" required><br>
            
          
            
            <label>Enter New Username</label>
            <input type="text" name="text3" required><br>

            <label>Enter New Password</label>
            <input type="password" name="text4" required><br>
            

            <input type="submit" value="Update">
        </form>
    </body>
</html>
