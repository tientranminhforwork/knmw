/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author kirit
 */
public class Bookmark {
    private int id, idUser, idPost;
    private User user;
    private Post post;

    public Bookmark() {
    }

    public Bookmark(int id, int idUser, int idPost) {
        this.id = id;
        this.idUser = idUser;
        this.idPost = idPost;
    }
    
    public Bookmark(int id, User user, Post post) {
        this.id = id;
        this.user = user;
        this.post = post;
    }
    
    public Bookmark(int idUser, int idPost) {

        this.idUser = idUser;
        this.idPost = idPost;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdUser() {
        return idUser;
    }

    public void setIdUser(int idUser) {
        this.idUser = idUser;
    }

    public int getIdPost() {
        return idPost;
    }

    public void setIdPost(int idPost) {
        this.idPost = idPost;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public Post getPost() {
        return post;
    }

    public void setPost(Post post) {
        this.post = post;
    }
    
    
}
