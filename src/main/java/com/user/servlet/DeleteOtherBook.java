package com.user.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.BookDAOImpl;
import com.DB.DBConnect;

@WebServlet("/delete_other_book")
public class DeleteOtherBook extends HttpServlet{

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			String em=req.getParameter("em");
			int id = Integer.parseInt(req.getParameter("id"));
			
			BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
			
			boolean f=dao.otherBookDelete(em, "Other", id);
			HttpSession session = req.getSession();
			
			
			if(f) {
				session.setAttribute("succMsg", "Other Book Deleted");
				resp.sendRedirect("other_book.jsp");
			}else {
				session.setAttribute("succMsg", "smth went wrong!");
				resp.sendRedirect("other_book.jsp");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
}
