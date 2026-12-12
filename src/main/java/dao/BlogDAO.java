package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

import beans.Blog;

public class BlogDAO {
    private final String JDBC_URL = DbConfig.JDBC_URL;
    private final String DB_USER = DbConfig.DB_USER;
    private final String DB_PASS = DbConfig.DB_PASS;

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    public boolean create(Blog blog) {
        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
            String sql = "INSERT INTO blogs (user_id, title, content, image_url) VALUES (?, ?, ?, ?)";
            PreparedStatement pStmt = conn.prepareStatement(sql);
            pStmt.setString(1, blog.getUserId());
            pStmt.setString(2, blog.getTitle());
            pStmt.setString(3, blog.getContent());
            pStmt.setString(4, blog.getImageUrl());

            int result = pStmt.executeUpdate();
            return result == 1;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public void update(Blog blog) throws SQLException {
        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
        	String sql = "UPDATE blogs SET title=?, content=?, image_url=? WHERE id=?";
        	PreparedStatement pStmt = conn.prepareStatement(sql);
			pStmt.setString(1, blog.getTitle());
			pStmt.setString(2, blog.getContent());
            pStmt.setString(3, blog.getImageUrl());
			pStmt.setInt(4, blog.getId());
			pStmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    	
    }
    
    public void delete(int blogId) {
        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
            String sql = "DELETE FROM blogs WHERE id = ?";
            PreparedStatement pStmt = conn.prepareStatement(sql);
            pStmt.setInt(1, blogId);

            pStmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


    public List<Blog> findByUserId(String userId) {
        List<Blog> blogList = new ArrayList<>();
        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
            String sql = "SELECT b.id, b.title, b.content, b.created_at, b.image_url, a.name "
                    + "FROM blogs b "
                    + "LEFT JOIN accounts a ON b.user_id = a.user_id "
                    + "WHERE b.user_id = ? "
                    + "ORDER BY b.created_at DESC, b.id DESC";
            PreparedStatement pStmt = conn.prepareStatement(sql);
            pStmt.setString(1, userId);

            ResultSet rs = pStmt.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                String title = rs.getString("title");
                String content = rs.getString("content");
                LocalDateTime createdAt = rs.getTimestamp("created_at").toLocalDateTime();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy/MM/dd");
                String formattedDate = createdAt.format(formatter);
                String imageUrl = rs.getString("image_url");
                String userName = rs.getString("name");

                Blog blog = new Blog(id, userId, title, content, formattedDate, imageUrl, userName);
                blogList.add(blog);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return blogList;
    }

    public List<Blog> findAllByUserId(String userId) {
        List<Blog> blogList = new ArrayList<>();
        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
            String sql = "SELECT id, user_id, title, content, created_at, image_url FROM blogs WHERE user_id = ?";
            PreparedStatement pStmt = conn.prepareStatement(sql);
            pStmt.setString(1, userId);

            ResultSet rs = pStmt.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                String title = rs.getString("title");
                String content = rs.getString("content");
                LocalDateTime createdAt = rs.getTimestamp("created_at").toLocalDateTime();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy/MM/dd");
                String formattedDate = createdAt.format(formatter);
                String imageUrl = rs.getString("image_url");
                String userName = rs.getString("name");

                Blog blog = new Blog(id, userId, title, content, formattedDate, imageUrl, userName);
                blogList.add(blog);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return blogList;
    }

    public List<Blog> findAll() {
        List<Blog> blogList = new ArrayList<>();
        try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
        	String sql = "SELECT b.id, b.user_id, b.title, b.content, b.created_at, b.image_url, a.name "
                    + "FROM blogs b "
                    + "JOIN accounts a ON b.user_id = a.user_id "
                    + "ORDER BY b.created_at DESC, b.id DESC";
            PreparedStatement pStmt = conn.prepareStatement(sql);

            ResultSet rs = pStmt.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                String userId = rs.getString("user_id");
                String title = rs.getString("title");
                String content = rs.getString("content");
                LocalDateTime createdAt = rs.getTimestamp("created_at").toLocalDateTime();
                DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy/MM/dd");
                String formattedDate = createdAt.format(formatter);
                String imageUrl = rs.getString("image_url");
                String userName = rs.getString("name");

                Blog blog = new Blog(id, userId, title, content, formattedDate, imageUrl, userName);
                blogList.add(blog);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return blogList;
    }
}
