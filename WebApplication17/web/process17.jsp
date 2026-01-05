<%-- 
    Document   : process17
    Created on : 20 Dec 2025, 8:19:35 am
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       
     <%
            

         try{
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection myconn = DriverManager.getConnection("jdbc:mysql://localhost:3306/userdb", "root", "Mysql");
            
           
            String AdminName = (String)request.getParameter("text1");
            String AdminPassword = (String)request.getParameter("text2");
            
            String AdminSearch = "select * from AdminTable where AdminUserName = '"+AdminName+"' and AdminPassword = '"+AdminPassword+"';";
            
            Statement stmt = myconn.createStatement();
            ResultSet result = stmt.executeQuery(AdminSearch);
            
            if(result.next()){
            response.sendRedirect("admin17.jsp");
            }
            else{
            out.println("<h1> Unauthorized User </h1>");
            }
            myconn.close();
            
            
            
            
        }
        catch(ClassNotFoundException ex){
        out.println(ex.getMessage());
        }
        catch(SQLException ex){
        out.println(ex.getMessage());
        }



            %>
            
    </body>
</html>
