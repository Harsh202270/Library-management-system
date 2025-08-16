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
    if(btnval.equalsIgnoreCase("save"))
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
    	String t10=request.getParameter("t10");
    	String t11=request.getParameter("t11");
    	try
    	{
    		Class.forName("oracle.jdbc.driver.OracleDriver");
    		Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "library","library");
    	    PreparedStatement psmt=conn.prepareStatement("insert into book_return_records values(?,?,?,?,?,?,?,?,?,?,?)");
    	    psmt.setString(1,t1);
    	    psmt.setString(2,t2);
    	    psmt.setString(3,t3);
    	    psmt.setString(4,t4);
    	    psmt.setString(5,t5);
    	    psmt.setString(6,t6);
    	    psmt.setString(7,t7);
    	    psmt.setString(8,t8);
    	    psmt.setString(9,t9);
    	    psmt.setString(10,t10);
    	    psmt.setString(11,t11);
    	   	psmt.executeQuery();
    	    out.println("<script>alert('Record saved....')</script>");
    	    out.println("<script>window.open('book_return_records.html','_self')</script>");
        }
        catch(Exception e)
        {
    	 out.println(e.toString());
        }
     }//End of save
     
     if(btnval.equalsIgnoreCase("delete"))
     {
    	String t1=request.getParameter("t1");
    	try
    	{
    		Class.forName("oracle.jdbc.driver.OracleDriver");
    		Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "library","library");
    	    PreparedStatement psmt=conn.prepareStatement("delete from book_return_records where borrowers_id='"+t1+"'");
    	   	psmt.executeQuery();
    	    out.println("<script>alert('Record Deleted....')</script>");
    	    out.println("<script>window.open('book_return_records.html','_self')</script>");
        }
        catch(Exception e)
        {
    	 out.println(e.toString());
        }
     }//End of delete
     
     if(btnval.equalsIgnoreCase("update"))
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
    	String t10=request.getParameter("t10");
    	String t11=request.getParameter("t11");
    	try
    	{
    		Class.forName("oracle.jdbc.driver.OracleDriver");
    		Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "library","library");
    	    PreparedStatement psmt=conn.prepareStatement("update book_return_records set BKTITLE=?,STFNAME=?,STFLNAME=?,STUDENTNOCOPIES=?,RELEASEDATE=?,DUEDATE=?,BKDATERETURN=? where BORROWERS_ID=? and BOOK_ID=? and STUD_ID=? and STAFF_ID=?");
    	    psmt.setString(8,t1);
    	    psmt.setString(9,t2);
    	    psmt.setString(1,t3);
    	    psmt.setString(10,t4);
    	    psmt.setString(2,t5);
    	    psmt.setString(3,t6);
    	    psmt.setString(11,t7);
    	    psmt.setString(4,t8);
    	    psmt.setString(5,t9);
    	    psmt.setString(6,t10);
    	    psmt.setString(7,t11);
    	   	psmt.executeQuery();
    	    out.println("<script>alert('Record updated....')</script>");
    	    out.println("<script>window.open('book_return_records.html','_self')</script>");
        }
        catch(Exception e)
        {
    	 out.println(e.toString());
        }
     }//End of update
     
     if(btnval.equalsIgnoreCase("allsearch"))  
     {
         try
         {
     	    Class.forName("oracle.jdbc.driver.OracleDriver");
     	    Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "library","library");
     		Statement smt=conn.createStatement();
     		ResultSet rs=smt.executeQuery("select * from book_return_records");
         %>
     		<table border=3>
     		<tr>
     		    <th>Borrowers Id</th>
         		<th>Book Id</th>
         		<th>Book Title</th>
         		<th>Student Id</th>
         		<th>Student first name</th>
         		<th>Student last name</th>
         		<th>Staff Id</th>
         		<th>Student No Copies</th>
         		<th>Release date</th>
         		<th>Due Date</th>
         		<th>Book Date Return</th>
         		
     		</tr>
     		<%
     			while(rs.next())
     			{
     		%>
     		<tr>
            	<th><%=rs.getString(1)%></th>
            	<th><%=rs.getString(2)%></th>
            	<th><%=rs.getString(3)%></th>
            	<th><%=rs.getString(4)%></th>
            	<th><%=rs.getString(5)%></th>
            	<th><%=rs.getString(6)%></th>
            	<th><%=rs.getString(7)%></th>
            	<th><%=rs.getString(8)%></th>
                <th><%=rs.getString(9)%></th>
                <th><%=rs.getString(10)%></th>
                <th><%=rs.getString(11)%></th>
          	 </tr>
            <%}
         }
        catch(Exception e)
        {
    	 out.println(e.toString());
        }%>
     		<input type=button value="Print" onclick="window.print()">
     </table>
     <%}

	if(btnval.equalsIgnoreCase("psearch"))  
    	 {
    		String t1=request.getParameter("t1");
         	try
         	{
     	    Class.forName("oracle.jdbc.driver.OracleDriver");
     	    Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "library","library");
     		Statement smt=conn.createStatement();
     		ResultSet rs=smt.executeQuery("select * from book_return_records where borrowers_id='"+t1+"'");
        	 %>
     		<table border=3>
     		<tr>
     		    <th>Borrowers ID</th>
         		<th>Book ID</th>
         		<th>Book title</th>
         		<th>Student ID</th>
         		<th>Student first name</th>
         		<th>Student last name</th>
         		<th>Staff ID</th>
         		<th>Student no copies</th>
         		<th>Release date</th>
         		<th>Due date</th>
         		<th>Book date return</th>
         		
         		
     		</tr>
     		<%
     			while(rs.next())
     			{
     		%>
     		<tr>
            	<th><%=rs.getString(1)%></th>
            	<th><%=rs.getString(2)%></th>
            	<th><%=rs.getString(3)%></th>
            	<th><%=rs.getString(4)%></th>
            	<th><%=rs.getString(5)%></th>
            	<th><%=rs.getString(6)%></th>
            	<th><%=rs.getString(7)%></th>
            	<th><%=rs.getString(8)%></th>
            	<th><%=rs.getString(9)%></th>
            	<th><%=rs.getString(10)%></th>
            	<th><%=rs.getString(11)%></th>
            
          	 </tr>
            <%}
         }
        catch(Exception e)
        {
    	 out.println(e.toString());
        }%>
     		<input type=button value="Print" onclick="window.print()">
     </table>
     <%}%>
</body>
</html>