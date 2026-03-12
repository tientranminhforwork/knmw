/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author kirit
 */
public class Comment {    
    private int id,post_id;
    private String comment_text;

    public Comment() {
    }

    public Comment(int id, int post_id, String comment_text) {
        this.id = id;
        this.post_id = post_id;
        this.comment_text = comment_text;
    }
    
    public Comment(int post_id) {

        this.post_id = post_id;

    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getPost_id() {
        return post_id;
    }

    public void setPost_id(int post_id) {
        this.post_id = post_id;
    }

    public String getComment_text() {
        return comment_text;
    }

    public void setComment_text(String comment_text) {
        this.comment_text = comment_text;
    }
    
    
}
