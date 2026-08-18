package com.rent;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RegisterServlet")
public class Register extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String name = request.getParameter("name");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String password = request.getParameter("password");

try {

Connection conn = DBConnection.getConnection();

PreparedStatement ps = conn.prepareStatement(
"INSERT INTO users(name,email,phone,password) VALUES(?,?,?,?)"
);

ps.setString(1,name);
ps.setString(2,email);
ps.setString(3,phone);
ps.setString(4,password);

ps.executeUpdate();

response.sendRedirect("login.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}