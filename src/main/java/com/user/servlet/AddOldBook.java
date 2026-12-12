package com.user.servlet;

import java.io.File;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.DAO.BookDAOImpl;
import com.DB.DBConnect;
import com.entity.BookDtls;

@WebServlet("/sell_book")
@MultipartConfig
public class AddOldBook extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		try {
			String bookName = req.getParameter("title");
			String author = req.getParameter("author");
			String bookCategory = "Other";
			String price = req.getParameter("price");
			String status = "Available";
			Part part = req.getPart("bimg");
			String fileName = part.getSubmittedFileName();
			
			String useremail = req.getParameter("user");
			
			BookDtls b = new BookDtls(0, bookName,author,bookCategory,price,status,fileName, useremail);
					
			BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
			
			
			
			boolean f = dao.addBooks(b);
			
			HttpSession session = req.getSession();
			
			if (f) 
			{
				String path = getServletContext().getRealPath("")+"img";
				File file = new File(path);
				part.write(path+File.separator+fileName);
				session.setAttribute("successMsg", "Book added");
				resp.sendRedirect("sell_book.jsp");
			}else {
				session.setAttribute("errorMsg", "smth went wrong");
				resp.sendRedirect("sell_book.jsp");
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
}
