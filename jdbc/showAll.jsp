<%@ page language="java" import="java.util.*,java.sql.*" pageEncoding="UTF-8"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <base href="<%=basePath%>">
    
    <title>My JSP 'showAll.jsp' starting page</title>
    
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
  <form action="Search.jsp" method="post">
      请输入医生姓名<input type="text" name="docname"/>
      <input type="submit" value="查询"/>
      
    </form>
  <table>
  <tr>
  <th>医生编号</th>
  <th>医生姓名</th>
  <th>医生性别</th>
  <th>医生科室</th>
  </tr>
   <%
     Class.forName("com.mysql.jdbc.Driver");
     String url="jdbc:mysql://localhost:3308/doctor";
     String user="root",password="root";
     Connection con=DriverManager.getConnection(url,user,password);
     Statement st=con.createStatement();
     String sql="select * from docInfo";
     ResultSet rs=st.executeQuery(sql);
     while(rs.next()){
     %>
     <tr>
     <td><%=rs.getInt(1) %></td>
     <td><%=rs.getString("docName") %></td>
     <td><%=rs.getString("docSex") %></td>
     <td><%=rs.getString("docOff") %></td>
     <td><a href="DelDoc.jsp?docid=<%=rs.getInt(1) %>" onClick="return confirm('确认删除')">删除</a></td>
     <td><a href="UpdateDoc.jsp?docid=<%=rs.getInt(1)%>&docname=<%=rs.getString(2) %>&docsex=<%=rs.getString(3) %>">修改</a></td>
     </tr>
     
     <%
     }
    %>
    </table>
  </body>
</html>
