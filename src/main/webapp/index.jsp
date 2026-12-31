<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>
<html>
<body>
<h2>Hello World!</h2>
<ul>
<%
    String url = "jdbc:mysql://localhost:3306/sis?serverTimezone=Asia/Seoul&characterEncoding=UTF-8";
    String user = "USER100";
    String password = "1234";
    String sql = "SELECT * FROM tb_student";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        try (Connection conn = DriverManager.getConnection(url, user, password);
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {

            while (rs.next()) {

                String id = rs.getString(1);
                String name = rs.getString(3);
                String ssn = rs.getString(4);
                String addr = rs.getString(5);
%>
    <li><%= escapeHtml(id) %> : <%= escapeHtml(name) %> (<%= escapeHtml(ssn) %>) - <%= escapeHtml(addr) %></li>
<%
            }
        }
    } catch (Exception e) {
        e.printStackTrace();
%>
        <li style="color:red;">DB 조회 오류가 발생했습니다.</li>
<%
    }
%>
</ul>
</body>
</html>
