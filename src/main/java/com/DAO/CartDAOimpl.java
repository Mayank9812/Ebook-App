package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;

import com.entity.Cart;

public class CartDAOimpl implements CartDAO{
	
	private Connection conn;
	
	public CartDAOimpl(Connection conn) {
		this.conn = conn;
	}
	
	@Override
	public boolean addCart(Cart c) {
		boolean f=true;
		try {
			
			String sql = "insert into cart(bid, uid, bookName, author, price, total_price) VALUES (?, ?, ?, ?, ?, ?)";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, c.getBid());
			ps.setInt(2, c.getUserId());
			ps.setString(3, c.getBookName());
			ps.setString(4, c.getAuthor());
			ps.setDouble(5, c.getPrice());
			ps.setDouble(6, c.getTotalPrice());
			
			int i = ps.executeUpdate();
			if(i==1) {
				f=true;
			}
			
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		return f;
	}
	
	

}
