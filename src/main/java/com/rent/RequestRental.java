package com.rent;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RequestRentalServlet")
public class RequestRental extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

HttpSession session = request.getSession();

int renterId = (int) session.getAttribute("userId");
int itemId = Integer.parseInt(request.getParameter("id"));

try{

Connection conn = DBConnection.getConnection();

PreparedStatement ps = conn.prepareStatement(
"INSERT INTO rentals(item_id,renter_id,status) VALUES(?,?, 'REQUESTED')"
);

ps.setInt(1,itemId);
ps.setInt(2,renterId);

ps.executeUpdate();

response.sendRedirect("viewItems.jsp");

}catch(Exception e){
e.printStackTrace();
}

}
}