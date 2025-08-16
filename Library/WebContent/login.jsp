<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Login</title>
</head>
<body>
<%@ page import="java.sql.*" %>
<%@ page import="javax.swing.*" %>
<%
    String btnval=request.getParameter("b1");
     if(btnval.equalsIgnoreCase("login"))  
     {
    	 String t1=request.getParameter("t1");
    	 String t2=request.getParameter("t2");
    	 int f=0;
         try
         {
     	    Class.forName("oracle.jdbc.driver.OracleDriver");
     	    Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","library","library");
     		Statement smt=conn.createStatement();
     		ResultSet rs=smt.executeQuery("select id,password,counter from signin");
            while(rs.next())
     		{
            	if(rs.getString(1).equalsIgnoreCase(t1))
				{
				  if(rs.getString(2).equals(t2))
				  {
					  f=1;
					  if(rs.getInt(3)==0)
			          {
						  f=2;
							out.print("<script>alert('Please re-resistered')</script>");
			          }
					  else 
					  {
			            	PreparedStatement psmt=conn.prepareStatement("update signin set counter=counter-1 where ID=?");
				    	    psmt.setString(1,t1);
				    	   	psmt.executeQuery();
			            	out.println("<script>window.open('Menu.html','_self')</script>");
					  break;
					  }//End of if
				  }//End of if 
				}//End of if
     		}//End of while
           	
           if(f==0)
						out.println("<script>alert('Either login id or password is wrong')</script>");
           				out.println("<script>window.open('login.html','_self')</script>");
		   if(f==2)
		   {
			   PreparedStatement psmt=conn.prepareStatement("delete from signin where lower(id)='"+t1+"'");
	    	    psmt.executeQuery();
	    	    out.println("<script>alert('Record Deleted....')</script>");
	    	    out.println("<script>window.open('login.html','_self')</script>");
		   }
			   
         }//End of try
        catch(Exception e)
        {
    	 out.println(e.toString());
        }
       } 	
     
     
     if(btnval.equalsIgnoreCase("Sign in"))
     	out.println("<script>window.open('signin.html','_self')</script>");
     %>

</body>
</html>