/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author kirit
 */
public class Admin {
    private  String uname,email,password;
    private int id;

    public Admin() {
    }

    public Admin(String uname, String email, String password) {

        this.uname = uname;
        this.email = email;
        this.password = password;
    }
    
    public Admin(int id, String uname, String email, String password) {
        this.id=id;
        this.uname = uname;
        this.email = email;
        this.password = password;
    }

    public String getUname() {
        return uname;
    }

    public void setUname(String uname) {
        this.uname = uname;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public int getId() {
        return id;
    }
}
