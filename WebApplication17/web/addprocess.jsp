<%-- 
    Document   : addprocess
    Created on : 21 Dec 2025, 9:05:12 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Record Page</title>
    </head>
    <style>
    body {
    margin: 0;
    padding: 0;
    height: 100vh;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-box {
    background: #ffffff;
    padding: 25px 30px;
    width: 320px;
    border-radius: 8px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

.login-box label {
    display: block;
    margin-bottom: 5px;
    font-weight: bold;
}

.login-box input {
    width: 100%;
    padding: 8px;
    margin-bottom: 15px;
    border-radius: 4px;
    border: 1px solid #ccc;
}

.login-box input[type="submit"] {
    background: #667eea;
    color: white;
    border: none;
    cursor: pointer;
}
</style>
    <body>
      

    <div class="login-box">
 

        <form action="addrecord17.jsp" method="post">
              <label>Enter UserID</label>
              <input type="number" name="text1" required><br>
              
            <label>Enter Username</label>
            <input type="text" name="text2" required><br>

            <label>Enter Password</label>
            <input type="password" name="text3" required><br>
            

            <input type="submit" value="Insert Data">
        </form>
    </div>
    </body>
</html>
