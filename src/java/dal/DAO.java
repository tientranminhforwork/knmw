/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Date;
import model.Admin;
import model.Account;
import model.Bookmark;
import model.Comment;
import model.Follower;
import model.Follows;
import model.Hashtag;
import model.Post;
import model.Reply;
import model.User;
import model.likeCount;

/**
 *
 * @author kirit
 */
public class DAO extends DBContext {

    public void changeInfor(Account acc, int id) {
        String sql = "UPDATE accounts SET fname=?,lname=?,username=?,email = ?,password=? WHERE id = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, acc.getFname());
            st.setString(2, acc.getLname());
            st.setString(3, acc.getUname());
            st.setString(4, acc.getEmail());
            st.setString(5, acc.getPassword());
            st.setInt(6, id);

            st.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
        }

    }

//        public static void main(String[] args) {
//        DAO d = new DAO();
//        User a =d.getUserByAccountId(1);
//        System.out.println(a. getImg());
//
//    }
    //account
    public List<Account> getAllAccount() {
        List<Account> list = new ArrayList<>();
        String sql = "select * from accounts";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Account u = new Account(rs.getInt("id"),
                        rs.getString("fname"),
                        rs.getString("lname"),
                        rs.getString("username"),
                        rs.getString("email"),
                        rs.getString("password"));
                list.add(u);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public void insertAccount(Account u) {
        String sql = "insert into accounts values(?,?,?,?,?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, u.getFname());
            st.setString(2, u.getLname());
            st.setString(3, u.getUname());
            st.setString(4, u.getEmail());
            st.setString(5, u.getPassword());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public Account getAccountByUsername(String u) {
        String sql = "SELECT * FROM accounts WHERE username = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, u);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                Account c = new Account(
                        rs.getInt("id"),
                        rs.getString("fname"),
                        rs.getString("lname"),
                        rs.getString("username"),
                        rs.getString("email"),
                        rs.getString("password"));
                return c;
            } else {
                // Handle case where no account with the given username is found
                return null;
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
            return null;
        }
    }

    public Account getAccountById(int u) {
        String sql = "SELECT * FROM accounts WHERE id  = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, u);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                Account c = new Account(
                        rs.getInt("id"),
                        rs.getString("fname"),
                        rs.getString("lname"),
                        rs.getString("username"),
                        rs.getString("email"),
                        rs.getString("password"));
                return c;
            } else {
                // Handle case where no account with the given username is found
                return null;
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
            return null;
        }
    }

    //user
    
    public void deleteUser(int idUser) {
        String sql = "delete from users WHERE id = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);

            st.setInt(1, idUser);

            st.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception

        }
    }
    
                public static void main(String[] args) {
        DAO d = new DAO();
        d.deleteUser(4);
        

    }
    
    public void updateImageUser(int idUser, String img) {
        String sql = "UPDATE users SET img=? WHERE id = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, img);
            st.setInt(2, idUser);

            st.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception

        }
    }

    public User getUserById(int u) {
        String sql = "SELECT * FROM users WHERE id  = ?";
        DAO d = new DAO();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, u);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                User c = new User(
                        rs.getInt("id"),
                        d.getAccountById(rs.getInt("idAccount")),
                        rs.getString("img"));
                return c;
            } else {
                // Handle case where no account with the given username is found
                return null;
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
            return null;
        }
    }

    public void insertUser(User u) {
        String sql = "INSERT INTO users (idAccount)\n"
                + "VALUES (?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, u.getAcc().getId());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public User getUserByAccountId(int i) {
        String sql = "SELECT * FROM users WHERE idAccount = ?";
        DAO d = new DAO();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, i);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                User c = new User(
                        rs.getInt("id"),
                        d.getAccountById(rs.getInt("idAccount")),
                        rs.getString("img"));
                return c;
            } else {
                // Handle case where no account with the given username is found
                return null;
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
            return null;
        }
    }

    public List<User> getAllUserByName(String d) {
        String sql = "SELECT u.id as 'id', a.id as 'idAccount',u.img as 'img'  FROM users u join accounts a  on u.idAccount=a.id where a.fname like ? or a.lname like ? or a.username like ?";
        DAO dd = new DAO();
        List<User> list = new ArrayList<>();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, "%" + d + "%");
            st.setString(2, "%" + d + "%");
            st.setString(3, "%" + d + "%");
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                User c = new User(
                        rs.getInt("id"),
                        dd.getAccountById(rs.getInt("idAccount")),
                        rs.getString("img"));
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
        }
        return list;
    }

//            public static void main(String[] args) {
//        DAO d = new DAO();
//        List<User> a =d.getAllUserByName("1");
//        System.out.println(a.size());
//
//    }
    //follows
    public void insertFollows(Follows u) {
        String sql = "INSERT INTO follows (idUser)\n"
                + "VALUES (?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, u.getIdUser());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public List<Follows> getAllFollowsByUserId(int id) {
        String sql = "SELECT * FROM follows WHERE idUSer = ?";
        List<Follows> list = new ArrayList<>();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, id);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Follows c = new Follows(
                        rs.getInt("id"),
                        rs.getInt("idUser"),
                        rs.getInt("idFollow"));
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception

        }
        return list;
    }

    public void addFollow(int idFollow, int idUser) {
        String sql = "IF NOT EXISTS (SELECT * FROM follows WHERE idUser = ? AND idFollow = ?)\n"
                + "BEGIN\n"
                + "    INSERT INTO follows (idUser, idFollow) VALUES (?, ?);\n"
                + "END";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, idUser);
            st.setInt(2, idFollow);
            st.setInt(3, idUser);
            st.setInt(4, idFollow);
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void unAddFollow(int idFollow, int idUser) {
        String sql = "delete from follows where idUser = ? and idFollow =?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, idUser);
            st.setInt(2, idFollow);
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public boolean getFollowStatement(int idFollow) {
        String sql = "SELECT COUNT(idUser) as 'quantity' FROM follows where idFollow=?";
        int i = 0;
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, idFollow);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                i = rs.getInt("quantity");
            }
            if (i == 0) {
                return false;
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return true;
    }

    //follower
    public void insertFollower(Follower u) {
        String sql = "INSERT INTO follower (idUser)\n"
                + "VALUES (?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, u.getIdUser());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public List<Follower> getAllFollowerByUserId(int id) {
        String sql = "SELECT * FROM follower WHERE idFollower = ?";
        List<Follower> list = new ArrayList<>();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, id);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Follower c = new Follower(
                        rs.getInt("id"),
                        rs.getInt("idUser"),
                        rs.getInt("idFollower"));
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception

        }
        return list;
    }

    public void addFollower(int idFollow, int idUser) {
        String sql = "IF NOT EXISTS (SELECT * FROM follower WHERE idUser = ? AND idFollower = ?)\n"
                + "BEGIN\n"
                + "    INSERT INTO follower (idUser, idFollower) VALUES (?, ?);\n"
                + "END";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(2, idFollow);
            st.setInt(1, idUser);
            st.setInt(4, idFollow);
            st.setInt(3, idUser);
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void unAddFollower(int idFollow, int idUser) {
        String sql = "delete from follower where idUser = ? and idFollower =?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, idUser);
            st.setInt(2, idFollow);
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    //bookmark
    public boolean getBookmarkStatement(int postId,int userId) {
        String sql = "SELECT COUNT(idUser) as 'quantity' FROM bookmarks where idPost=? and idUser=?";
        int i = 0;
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, postId);
            st.setInt(2, userId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                i = rs.getInt("quantity");
            }
            if (i == 0) {
                return false;
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return true;
    }

    public void insertBookmark(Bookmark u) {
        String sql = "INSERT INTO bookmarks (idUser)\n"
                + "VALUES (?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, u.getIdUser());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void addBookmark(int idPost, int idUser) {
        String sql = "IF NOT EXISTS (SELECT * FROM bookmarks WHERE idUser = ? AND idPost = ?)\n"
                + "BEGIN\n"
                + "    INSERT INTO bookmarks (idUser, idPost) VALUES (?, ?);\n"
                + "END";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, idUser);
            st.setInt(2, idPost);
            st.setInt(3, idUser);
            st.setInt(4, idPost);
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void unAddBookmark(int idPost, int idUser) {
        String sql = "delete from bookmarks where idUser = ? and idPost =?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, idUser);
            st.setInt(2, idPost);
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public List<Bookmark> getBookmarkByUserId(int id,User u) {
        String sql = "SELECT * FROM bookmarks WHERE idUSer = ?";
        DAO d = new DAO();
        List<Bookmark> list = new ArrayList<>();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, id);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Bookmark c = new Bookmark(
                        rs.getInt("id"),
                        d.getUserById(rs.getInt("idUser")),
                        d.getPostById(rs.getInt("idPost"),u));
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception

        }
        return list;
    }

    //post
    
    public void deletePost(int postId) {
        String sql = "delete from posts where id = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);

            st.setInt(1, postId);

            st.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception

        }
    }
    
    public void updatePost(String des, String img, int hashtag,int postId) {
        String sql = "UPDATE posts SET descript=?,img=?,hashtagId=? WHERE id = ?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, des);
            st.setString(2, img);
            st.setInt(3, hashtag);
            st.setInt(4, postId);

            st.executeQuery();

        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception

        }
    }
    
    public List<Post> filterPost(String name,String des,Date date,int hashtag) {
        String sql = "SELECT p.id as 'postId', p.img, p.descript, p.idUser as 'idUser', p.dateCreate, p.hashtagId, u.idAccount, u.img, a.fname, a.lname, a.username, a.email, a.password FROM posts p JOIN users u ON p.idUser = u.id JOIN accounts a ON u.idAccount = a.id WHERE 1=1";
        List<Post> list = new ArrayList<>();
        DAO d = new DAO();
        if (name != null && !name.equals("")) {
            sql += " AND (a.fname LIKE '%" + name + "%' OR a.lname LIKE '%" + name + "%' OR a.username LIKE '%" + name + "%')";
        }
        if(des != null && !des.equals("")){
            sql+= " and descript like '%"+des+"%'";
        }
        if(date != null){
            sql+= " and dateCreate >= '"+des+"'";
        }
        if(hashtag != 0){
            sql+= " and hashtagId = "+hashtag;
        }

        try {
            PreparedStatement st = connection.prepareStatement(sql);

            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Post c = new Post(
                        rs.getInt("postId"),
                        d.getUserById(rs.getInt("idUser")),
                        rs.getString("img"),
                        rs.getString("descript"),
                        rs.getDate("dateCreate"),
                        d.getHashtagById(rs.getInt("hashtagId")));
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
        }
        return list;
    }

//    public static void main(String[] args) {
//        DAO d = new DAO();
//        List<Post> list = d.filterPost("c");
//        for (Post p : list) {
//            System.out.println(p.getImg());
//        }
//
//    }

    public void insertPost(Post u) {
        String sql = "INSERT INTO posts (img, descript, idUser, dateCreate,hashtagId)\n"
                + "VALUES (?, ?, ?, GETDATE(),?);";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1, u.getImg());
            st.setString(2, u.getDescript());
            st.setInt(3, u.getIdUser());
            st.setInt(4, u.getHashtag().getId());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public List<Post> getAllPostByUserId(int i) {
        String sql = "SELECT * FROM posts WHERE idUser = ? ORDER BY id DESC;";
        List<Post> list = new ArrayList<>();
        DAO d = new DAO();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, i);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Post c = new Post(
                        rs.getInt("id"),
                        rs.getInt("idUser"),
                        rs.getString("img"),
                        rs.getString("descript"),
                        rs.getDate("dateCreate"),
                        d.getHashtagById(rs.getInt("hashtagId")));
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
        }
        return list;
    }
    
    public List<Post> getAllPostByHashtagId(int i) {
        String sql = "SELECT * FROM posts WHERE hashtagid = ? ";
        List<Post> list = new ArrayList<>();
        DAO d = new DAO();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, i);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Post c = new Post(
                        rs.getInt("id"),
                        rs.getInt("idUser"),
                        rs.getString("img"),
                        rs.getString("descript"),
                        rs.getDate("dateCreate"),
                        d.getHashtagById(rs.getInt("hashtagId")));
                list.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
        }
        return list;
    }

    public Post getPostById(int i, User u) {
        String sql = "SELECT * FROM posts WHERE id = ?";
        

        DAO d = new DAO();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, i);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Post c = new Post(
                        rs.getInt("id"),
                        d.getUserById(rs.getInt("idUser")),
                        rs.getString("img"),
                        rs.getString("descript"),
                        rs.getDate("dateCreate"),
                        d.getHashtagById(rs.getInt("hashtagId")),
                d.getLikeStatement(rs.getInt("id"),u.getId()),
                d.getBookmarkStatement(rs.getInt("id"),u.getId()),
                d.getLike(rs.getInt("id")));
                return c;
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
        }
        return null;
    }

//            public static void main(String[] args) {
//        DAO d = new DAO();
//        
//            System.out.println(d.getPostById(4).getId());
//    }
    //like
    public void addLike(int postId, int userId) {
        String sql = "IF NOT EXISTS (SELECT * FROM likeCount WHERE userId = ? AND postId = ?)\n"
                + "BEGIN\n"
                + "    INSERT INTO likeCount (userId, postId) VALUES (?, ?);\n"
                + "END";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            st.setInt(2, postId);
            st.setInt(3, userId);
            st.setInt(4, postId);
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public void unAddLike(int postId, int userId) {
        String sql = "delete from likeCount where userId = ? and postId =?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, userId);
            st.setInt(2, postId);
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public int getLike(int postId) {
        String sql = "SELECT COUNT(userId) as 'quantity' FROM likeCount where postId=?";
        int i = 0;
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, postId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                i = rs.getInt("quantity");
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return i;
    }

    public boolean getLikeStatement(int postId, int userId) {
        String sql = "SELECT COUNT(userId) as 'quantity' FROM likeCount where postId=? and userId=?";
        int i = 0;
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, postId);
            st.setInt(2, userId);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                i = rs.getInt("quantity");
            }
            if (i == 0) {
                return false;
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return true;
    }

    public List<likeCount> getLiked(User u) {
        String sql = "SELECT * FROM likeCount";
        List<likeCount> lu = new ArrayList<>();
        DAO d = new DAO();
        try {
            PreparedStatement st = connection.prepareStatement(sql);

            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                lu.add(new likeCount(d.getPostById(rs.getInt("postId"),u), d.getUserById(rs.getInt("userId"))));
            }

        } catch (SQLException e) {
            System.out.println(e);
        }
        return lu;
    }

//        public static void main(String[] args) {
//        DAO d = new DAO();
//        List<likeCount> a = d.getLiked(); 
//            System.out.println(a.get(0).getPostId());
//    }
    //comment
    public void insertComment(Comment u) {
        String sql = "INSERT INTO comments (post_id) VALUES (?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, u.getPost_id());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    public List<Comment> getCommentFromPostId(int i) {
        String sql = "SELECT * FROM comments WHERE post_id = ?";
        List<Comment> lc = new ArrayList<>();
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, i);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Comment c = new Comment(
                        rs.getInt("id"),
                        rs.getInt("post_id"),
                        rs.getString("comment_text"));
                lc.add(c);
            }
        } catch (SQLException e) {
            System.out.println(e);
            // Handle SQL exception
            return null;
        }
        return lc;
    }

    //reply
    public void insertReply(Reply u) {
        String sql = "INSERT INTO reply (comment_id) VALUES (?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, u.getComment_id());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }

    //hashtag
    public List<Hashtag> getAllHashtag() {
        List<Hashtag> list = new ArrayList<>();
        String sql = "select * from hashtag";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Hashtag u = new Hashtag(rs.getInt("id"),
                        rs.getString("value"));
                list.add(u);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public Hashtag getHashtagById(int i) {
        String sql = "select * from hashtag where id =?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1, i);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {
                Hashtag u = new Hashtag(rs.getInt("id"),
                        rs.getString("value"));
                return u;
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return null;
    }

    //admin
    public List<Admin> getAllAdmin() {
        List<Admin> list = new ArrayList<>();
        String sql = "select * from admins";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            while (rs.next()) {
                Admin u = new Admin(rs.getInt("id"),
                        rs.getString("username"),
                        rs.getString("email"),
                        rs.getString("password"));
                list.add(u);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return list;
    }

    public void insertAdmin(Admin u) {
        String sql = "insert into admins values(?,?,?,?,?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(3, u.getUname());
            st.setString(4, u.getEmail());
            st.setString(5, u.getPassword());
            st.executeQuery();
        } catch (SQLException e) {
            System.out.println(e);
        }
    }
    
    public int countUser(){
        int count=0;
        String sql = "SELECT COUNT(id) as 'quantity' FROM users";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            
            ResultSet rs = st.executeQuery();
            if(rs.next()){
                count = rs.getInt("quantity");
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return count;
    }
    public int countPost(){
        int count=0;
        String sql = "SELECT COUNT(id) as 'quantity' FROM posts";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            
            ResultSet rs = st.executeQuery();
            if(rs.next()){
                count = rs.getInt("quantity");
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return count;
    }
    public int countLike(){
        int count=0;
        String sql = "SELECT COUNT(userId) as 'quantity' FROM likecount";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            
            ResultSet rs = st.executeQuery();
            if(rs.next()){
                count = rs.getInt("quantity");
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return count;
    }
    public int countHashtag(){
        int count=0;
        String sql = "SELECT COUNT(id) as 'quantity' FROM hashtag";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            
            ResultSet rs = st.executeQuery();
            if(rs.next()){
                count = rs.getInt("quantity");
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return count;
    }
    
    public void addHashtag(String hashtag){
        
        String sql = "INSERT INTO hashtag (value) SELECT ? WHERE NOT EXISTS (SELECT * FROM hashtag WHERE value = ?)";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setString(1,hashtag);
            st.setString(2,hashtag);
            ResultSet rs = st.executeQuery();
            
        } catch (SQLException e) {
            System.out.println(e);
        }
        
    }
    
    public void deleteHashtag(int hashtagId){
        
        String sql = "delete from hashtag where id =?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1,hashtagId);
            st.executeQuery();
            
        } catch (SQLException e) {
            System.out.println(e);
        }
        
    }
    
    public void deleteBookmark(int postId){
        
        String sql = "delete from bookmarks where idPost =?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1,postId);
            st.executeQuery();
            
        } catch (SQLException e) {
            System.out.println(e);
        }
        
    }
    
    public void deleteLikeCount(int postId){
        
        String sql = "delete from likeCount where postId =?";
        try {
            PreparedStatement st = connection.prepareStatement(sql);
            st.setInt(1,postId);
            st.executeQuery();
            
        } catch (SQLException e) {
            System.out.println(e);
        }
        
    }
    
    
    
    
}
