<%@ page language="java" import="java.util.*,java.sql.*" pageEncoding="UTF-8"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <base href="<%=basePath%>">
    
    <title>My JSP 'UpdateDo.jsp' starting page</title>
    
	<meta http-equiv="pragma" content="no-cache">
	<meta http-equiv="cache-control" content="no-cache">
	<meta http-equiv="expires" content="0">    
	<meta http-equiv="keywords" content="keyword1,keyword2,keyword3">
	<meta http-equiv="description" content="This is my page">
	<!--
	<link rel="stylesheet" type="text/css" href="styles.css">
	-->

  </head>
  
  <body>
     <%
      String docname=request.getParameter("docname");
      String docsex=request.getParameter("sex");
      String  docid=request.getParameter("docid");
     out.print(docname+docsex);
     Class.forName("com.mysql.jdbc.Driver");
     String url="jdbc:mysql://localhost:3308/doctor";
     String user="root",password="root";
     Connection con=DriverManager.getConnection(url,user,password);
     String sql="update docInfo set docName=?,docSex=? where docId=?";
     PreparedStatement  pst=con.prepareStatement(sql);
     pst.setString(1,docname);
     pst.setString(2,docsex);
     pst.setString(3,docid);
     int i=pst.executeUpdate();
     if(i>0){
       out.print("OK");
     }
     else{
        out.print("Fail");
     }
      %>
  </body>
</html>
