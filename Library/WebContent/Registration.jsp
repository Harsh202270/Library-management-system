<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.sql.*" %>
<%@ page import="javax.swing.*" %>
<%
    String btnval=request.getParameter("b1");
if(btnval.equalsIgnoreCase("Registration"))
{
	String t1=request.getParameter("t1");
	String t2=request.getParameter("t2");
	String t3=request.getParameter("t3");
	try
	{
		int f=0;
		Class.forName("oracle.jdbc.driver.OracleDriver");
		Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "library","library");
		Statement smt=conn.createStatement();
 		ResultSet rs=smt.executeQuery("select * from login");
 		while(rs.next())
 		{
        	if(rs.getString(1).equalsIgnoreCase(t1))
        	{
        		f=1;
        		if(rs.getString(2).equals(t2))
        		{
	    			PreparedStatement psmt=conn.prepareStatement("update login set counter=? where ID=?");
	    			psmt.setString(2,t1);
	    			psmt.setString(1,t3);
	   				psmt.executeQuery();
	    			out.println("<script>alert('Record updated....')</script>");
	    			break;
        		}
        		else
        			out.println("<script>alert('Password is wrong....')</script>");
        	}
 		}
 		if(f==0)
 			out.println("<script>alert('Invalid user....')</script>");
	}
	
   catch(Exception e)
   {
	 out.println(e.toString());
   }
}//End of update
%>
</body>
</html>