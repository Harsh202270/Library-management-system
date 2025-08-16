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
	if(btnval.equalsIgnoreCase("Create"))
	{
		String t1=request.getParameter("t1");
		String t2=request.getParameter("t2");
		String t3=request.getParameter("t3");
		String t4=request.getParameter("t4");
		String t5=request.getParameter("t5");
		String t6=request.getParameter("t6");
		String t7=request.getParameter("t7");
		String t8=request.getParameter("t8");
		String t9=request.getParameter("t9");
		try
		{
			if(t8.equals(t9))
			{
			Class.forName("oracle.jdbc.driver.OracleDriver");
			Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "library","library");
	    	PreparedStatement psmt=conn.prepareStatement("insert into signin values(?,?,?,?,?,?,?,?,?,15)");
	    	psmt.setString(1,t1);
	    	psmt.setString(2,t2);
	    	psmt.setString(3,t3);
	    	psmt.setString(4,t4);
	    	psmt.setString(5,t5);
	    	psmt.setString(6,t6);
	    	psmt.setString(7,t7);
	    	psmt.setString(8,t8);
	    	psmt.setString(9,t9);
	   		psmt.executeQuery();
	    	out.println("<script>alert('Register complete....')</script>");
	    	out.println("<script>window.open('login.html','_self')</script>");
			}
			else
				out.println("<script>alert('Please input same password....')</script>");
   		}
   		catch(Exception e)
   		{
	 		out.println(e.toString());
   		}
		out.println("<script>window.open('signin.html','_self')</script>");

			
	}//End of save

%>
</body>
</html>