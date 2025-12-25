<%@ page language="java" import="java.util.*" pageEncoding="gb2312"%>
<html> 
 <body>
  
   	<%
   	    
   	    //String userName=session.getAttribute("aa").toString();
   	    //out.println(userName);
    	out.println("输入学生姓名是："+request.getParameter("stuname")+"<br>");
   		//String stu_name = new String(request.getParameter("stuname").getBytes("iso-8859-1"),"gb2312");
   		//out.println("输入学生姓名是："+stu_name+"<br>");
   	%>
  </body>
</html>
