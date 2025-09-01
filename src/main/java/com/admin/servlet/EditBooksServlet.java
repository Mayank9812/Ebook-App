package com.admin.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.DAO.BookDAOImpl;
import com.DB.DBConnect;
import com.entity.BookDtls;

@WebServlet("/edit_books")
public class EditBooksServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			int id = Integer.parseInt(req.getParameter("id"));
			String bookName = req.getParameter("title");
			String author = req.getParameter("author");
			String bookCategory = req.getParameter("category");
			String price = req.getParameter("price");
			String status = req.getParameter("status");
			
			BookDtls b =new BookDtls();
			b.setBookId(id);
			b.setBookName(bookName);
			b.setAuthor(author);
			b.setBookCategory(bookCategory);
			b.setPrice(price);
			b.setStatus(status);
			
			BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
			boolean f = dao.updateEditBooks(b);
			
			HttpSession session = req.getSession();
			
			if(f) {
			    session.setAttribute("successMsg", "Book Updated!");
			    resp.sendRedirect(req.getContextPath() + "/admin/all_books.jsp");
			} else {
			    session.setAttribute("errorMsg", "Nhi huyi!");
			    resp.sendRedirect(req.getContextPath() + "/admin/all_books.jsp");
			}
			
			
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	

}
