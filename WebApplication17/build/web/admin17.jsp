<%-- 
    Document   : admin17
    Created on : 21 Dec 2025, 5:01:41 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Page</title>
    </head>
    <style>
 body {
            text-align: center;   /* Align text center */
        }

        a {
            color: darkgreen;     /* Text color */
            font-size: 72px;     /* Font size */
            font-family: Arial;   /* Font style */
            text-decoration: none;
            display: block;       /* Each link in new line */
            margin: 10px 0;
        }

        a:hover {
            color: red;           /* Color on mouse hover */
            font-weight: bold;
        }
    </style>
    <body>
        
        <a href="showrecord17.jsp">Show Record</a><br>
        <a href="addprocess.jsp">Add Record</a><br>
     <a href="modifyrecord17.jsp">Modify Record</a><br>
<a href="deleterecord17.jsp">Delete Record</a><br>
<a href="searchprocess.jsp">Search Record</a>

    </body>
</html>
