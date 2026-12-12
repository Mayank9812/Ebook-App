package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.BookDtls;

public class BookDAOImpl implements BookDAO {

	private Connection conn;

	public BookDAOImpl(Connection conn) {
		super();
		this.conn = conn;
	}

	@Override
	public boolean addBooks(BookDtls b) {
		boolean f = false;
		try {
			String sql = "insert into book_dtls(bookname,author,bookCategory,price,status,photo,email) VALUES (?,?,?,?,?,?,?)";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, b.getBookName());
			ps.setString(2, b.getAuthor());
			ps.setString(3, b.getBookCategory());
			ps.setString(4, b.getPrice());
			ps.setString(5, b.getStatus());
			ps.setString(6, b.getPhotoName());
			ps.setString(7, b.getEmail());

			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}

	@Override
	public List<BookDtls> getAllBooks() {

		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {
			String sql = "select * from book_dtls";
			PreparedStatement ps = conn.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
			}

		} catch (Exception e) {
			e.printStackTrace();

		}

		return list;
	}

	@Override
	public BookDtls getBookById(int id) {

		BookDtls b = null;
		try {
			String sql = "select * from book_dtls where bookid=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, id);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return b;
	}

	@Override
	public boolean updateEditBooks(BookDtls b) {
		boolean f = false;
		try {
			String sql = "update book_dtls set bookname=?, author=?, bookCategory=?, price=?, status=? where bookId=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, b.getBookName());
			ps.setString(2, b.getAuthor());
			ps.setString(3, b.getBookCategory());
			ps.setString(4, b.getPrice());
			ps.setString(5, b.getStatus());
			ps.setInt(6, b.getBookId());

			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	@Override
	public boolean deleteBooks(int id) {
		boolean f = false;

		try {
			String sql = "delete from book_dtls where bookid=?";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, id);
			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	@Override
	public List<BookDtls> getNewBooks() {

		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {
			String sql = "select * from book_dtls where bookCategory=? and status=? order by bookid DESC ";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, "New");
			ps.setString(2, "Available");
			ResultSet rs = ps.executeQuery();
			int i = 1;
			while (rs.next() && i <= 4) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
				i++;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public List<BookDtls> getRecentBooks() {
		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {
			String sql = "select * from book_dtls where status=? order by bookid DESC ";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, "Available");
			ResultSet rs = ps.executeQuery();
			int i = 1;
			while (rs.next() && i <= 4) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
				i++;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public List<BookDtls> getOtherBooks() {
		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {
			String sql = "select * from book_dtls where bookCategory=? and status=? order by bookid DESC ";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, "Other");
			ps.setString(2, "Available");
			ResultSet rs = ps.executeQuery();
			int i = 1;
			while (rs.next() && i <= 4) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
				i++;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public List<BookDtls> getAllRecentBook() {
		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {
			String sql = "select * from book_dtls where status=? order by bookid DESC ";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, "Available");
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public List<BookDtls> getAllNewBook() {
		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {
			String sql = "select * from book_dtls where bookCategory=? and status=? order by bookid DESC ";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, "New");
			ps.setString(2, "Available");
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	@Override
	public List<BookDtls> getAllOtherBook() {
		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {
			String sql = "select * from book_dtls where bookCategory=? and status=? order by bookid DESC ";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setString(1, "Other");
			ps.setString(2, "Available");
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public List<BookDtls> getBookByOther(String email, String cate) {

		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {

			String sql = "select * from book_dtls where bookCategory=? and email<>?";
			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setString(1, cate);
			ps.setString(2, email);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public boolean otherBookDelete(String email, String cat, int id) {
		boolean f = false;

		try {
			String sql = "delete from book_dtls where bookCategory=? and email=? and bookid=?";

			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setString(1, cat);
			ps.setString(2, email);
			ps.setInt(3, id);

			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}

	@Override
	public List<BookDtls> getBookBySearch(String ch) {
		
		
		List<BookDtls> list = new ArrayList<BookDtls>();
		BookDtls b = null;
		try {

			String sql = "select * from book_dtls where bookname like ? or author like ? or bookCategory like ? and status=?";
			PreparedStatement ps = conn.prepareStatement(sql);

			ps.setString(1, "%"+ch+"%");
			ps.setString(2, "%"+ch+"%");
			ps.setString(3, "%"+ch+"%");
			ps.setString(4, "Available");

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				b = new BookDtls();
				b.setBookId(rs.getInt("bookid"));
				b.setBookName(rs.getString("bookname"));
				b.setAuthor(rs.getString("author"));
				b.setBookCategory(rs.getString("bookCategory"));
				b.setPrice(rs.getString("price"));
				b.setStatus(rs.getString("status"));
				b.setPhotoName(rs.getString("photo"));
				b.setEmail(rs.getString("email"));
				list.add(b);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

}
