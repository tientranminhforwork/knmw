/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.util.Date;

/**
 *
 * @author kirit
 */
public class Post implements Comparable<Post> {

    private int id, idUser;
    private User user;
    private int like = 0;
    private String img;
    private String descript;
    private Date dateCreate;
    private Hashtag hashtag;
    private boolean likeStatement;
    private boolean bookmarkStatement;

    public Post() {
    }

    public Post(int id, int idUser, String img, String descript, Date dateCreate, Hashtag hashtag, boolean likeStatement, boolean bookmarkStatement, int like) {
        this.id = id;
        this.idUser = idUser;
        this.img = img;
        this.descript = descript;
        this.dateCreate = dateCreate;
        this.hashtag = hashtag;
        this.likeStatement = likeStatement;
        this.like = like;
        this.bookmarkStatement = bookmarkStatement;
    }

    public Post(int id, User user, String img, String descript, Date dateCreate, Hashtag hashtag, boolean likeStatement, boolean bookmarkStatement, int like) {
        this.id = id;
        this.user = user;
        this.img = img;
        this.descript = descript;
        this.dateCreate = dateCreate;
        this.hashtag = hashtag;
        this.likeStatement = likeStatement;
        this.like = like;
        this.bookmarkStatement = bookmarkStatement;
    }

    public Post(int id, User user, String img, String descript, Date dateCreate, Hashtag hashtag) {
        this.id = id;
        this.user = user;
        this.img = img;
        this.descript = descript;
        this.dateCreate = dateCreate;
        this.hashtag = hashtag;
    }

    public Post(int id, int idUser, String img, String descript, Date dateCreate, Hashtag hashtag) {
        this.id = id;
        this.idUser = idUser;
        this.img = img;
        this.descript = descript;
        this.dateCreate = dateCreate;
        this.hashtag = hashtag;
    }

    public Post(int idUser, String img, String descript, Hashtag hashtag) {
        this.img = img;
        this.descript = descript;
        this.idUser = idUser;
        this.hashtag = hashtag;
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

    public int getLike() {
        return like;
    }

    public void setLike(int like) {
        this.like = like;
    }

    public String getImg() {
        return img;
    }

    public void setImg(String img) {
        this.img = img;
    }

    public String getDescript() {
        return descript;
    }

    public void setDescript(String descript) {
        this.descript = descript;
    }

    public Date getDateCreate() {
        return dateCreate;
    }

    public void setDateCreate(Date dateCreate) {
        this.dateCreate = dateCreate;
    }

    public Hashtag getHashtag() {
        return hashtag;
    }

    public void setHashtag(Hashtag hashtag) {
        this.hashtag = hashtag;
    }

    public boolean isLikeStatement() {
        return likeStatement;
    }

    public void setLikeStatement(boolean likeStatement) {
        this.likeStatement = likeStatement;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public boolean isBookmarkStatement() {
        return bookmarkStatement;
    }

    public void setBookmarkStatement(boolean bookmarkStatement) {
        this.bookmarkStatement = bookmarkStatement;
    }

    @Override
    public int compareTo(Post other) {
        return Integer.compare(other.like,this.like);
    }

}
