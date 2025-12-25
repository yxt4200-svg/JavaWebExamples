<%@ page language="java" import="java.util.*" pageEncoding="UTF-8"%>
<%
String path = request.getContextPath();
String basePath = request.getScheme()+"://"+request.getServerName()+":"+request.getServerPort()+path+"/";
%>

<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <base href="<%=basePath%>">
    
    <title>My JSP 'UpdateDoc.jsp' starting page</title>
    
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
        //request.setCharacterEncoding("UTF-8");
        //response.setCharacterEncoding("UTF-8");
        
        String docid=request.getParameter("docid");
        String docname=request.getParameter("docname");
        String docsex=request.getParameter("docsex");
        docname=new String(docname.getBytes("ISO-8859-1"),"UTF-8");
        docsex=new String(docsex.getBytes("ISO-8859-1"),"UTF-8");
        //out.print(docid);
        //out.print(docname);
        //out.print(docsex);
        
     %>
     <form action="UpdateDo.jsp" >
             医生编号<input type="text" name="docid" value=<%=docid %> readonly="readonly"><br/>
             医生姓名<input type="text" name="docname" value=<%=docname %>><br/>
          <input type="radio" name="sex" value="男" <%="男".equals(docsex)?"checked":"" %>/>男
          <input type="radio" name="sex" value="女" <%="女".equals(docsex)?"checked":"" %>/>女
          <br/>
          <input type="submit" value="修改">
     </form>
  </body>
</html>
