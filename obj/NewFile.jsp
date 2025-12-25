<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<table>
  <tr>
  <th>医生编号</th>
  <th>医生姓名</th>
  <th>医生性别</th>
  <th>医生科室</th>
  </tr>
   <%
     /* request.setCharacterEncoding("UTF-8");
     response.setCharacterEncoding("UTF-8");     
     String docname=request.getParameter("docname"); */
     //out.print("name"+docname);
     //docname=new String(docname.getBytes("ISO-8859-1"),"UTF-8");
     //Class.forName("com.mysql.jdbc.Driver");
     Class.forName("com.mysql.cj.jdbc.Driver");
     String url="jdbc:mysql://localhost:3306/doctor?characterEncoding=utf8&useSSL=false&serverTimezone=UTC&rewriteBatchedStatements=true";
     String user="root",password="123456";
     Connection con=DriverManager.getConnection(url,user,password);
     Statement st=con.createStatement();
     String sql="select * from docinfo";
     ResultSet rs=st.executeQuery(sql);
     while(rs.next()){
     %>
     <tr>
     <td><%=rs.getInt(1) %></td>
     <td><%=rs.getString("docName") %></td>
     <td><%=rs.getString("docSex") %></td>
    
     
     </tr>
     
     <%
     }
    %>
    </table>

</body>
</html>