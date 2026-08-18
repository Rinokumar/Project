package com.rent;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DeleteItemServlet")
public class DeleteItem extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

try {

int itemId = Integer.parseInt(request.getParameter("id"));

Connection conn = DBConnection.getConnection();

PreparedStatement ps = conn.prepareStatement(
"DELETE FROM items WHERE item_id=?"
);

ps.setInt(1,itemId);

ps.executeUpdate();

response.sendRedirect("viewItems.jsp");

}
catch(Exception e){
e.printStackTrace();
}

}
}