package com.user.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		try {
			
			UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());
			
			HttpSession session = req.getSession();
			
			
			String loginId=req.getParameter("loginId");
			String password=req.getParameter("password");
			
			if (("admin@gmail.com".equals(loginId) || "admin".equals(loginId)) && "admin".equals(password)) 
			{
				User us = new User();
				us.setName("Admin");;
				session.setAttribute("userobj", us);
			    resp.sendRedirect("admin/admin.jsp");
			    return;
			} else {
				User us = dao.login(loginId, password);
				if (us!=null) 
				{
					session.setAttribute("userobj", us);
					resp.sendRedirect("index.jsp");
				}else {
					session.setAttribute("failedMsg", "incorrect");
					resp.sendRedirect("login.jsp");
				}
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
	
	

}
