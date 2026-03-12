/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author kirit
 */
public class Follows {
    private int id, idUser,idFollow;
    

    public Follows() {
    }

    public Follows(int id, int idUser, int idFollow) {
        this.id = id;
        this.idUser = idUser;
        this.idFollow = idFollow;
    }
    
    public Follows(int idUser) {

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

    public int getIdFollow() {
        return idFollow;
    }

    public void setIdFollow(int idFollow) {
        this.idFollow = idFollow;
    }
    
    
}
