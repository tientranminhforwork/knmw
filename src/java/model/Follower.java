/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author kirit
 */
public class Follower {
    private int id, idUser,idFollower;

    public Follower() {
    }

    public Follower(int id, int idUser, int idFollower) {
        this.id = id;
        this.idUser = idUser;
        this.idFollower = idFollower;
    }
    
    public Follower(int idUser) {

        this.idUser = idUser;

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

    public int getIdFollower() {
        return idFollower;
    }

    public void setIdFollower(int idFollower) {
        this.idFollower = idFollower;
    }
    
    
}

