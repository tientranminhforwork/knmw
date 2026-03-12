/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package controller;

import dal.DAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Post;
import model.User;

/**
 *
 * @author kirit
 */
@WebServlet(name="UpdatePostServlet", urlPatterns={"/update-post"})
public class UpdatePostServlet extends HttpServlet {
   
    /** 
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code> methods.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UpdatePostServlet</title>");  
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet UpdatePostServlet at " + request.getContextPath () + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    } 

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /** 
     * Handles the HTTP <code>GET</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
//        String des = request.getParameter("describe");
//        String img = request.getParameter("img");
//        String hashtag = request.getParameter("hashtag");
        String postId_raw = request.getParameter("postId");
        int postId=0;
        DAO d = new DAO();
        try{
            postId = Integer.parseInt(postId_raw );
        }catch(NumberFormatException e){
            System.out.println(e);
        }
        
        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("user");
        Post post = d.getPostById(postId, u);
        session.setAttribute("postUpdate", post);
//        Post post = new Post(u.getId(),img,des,d.getHashtagById(hashtagId));
        request.getRequestDispatcher("updatePost.jsp").forward(request, response);
        
//        response.sendRedirect("home");
    } 

    /** 
     * Handles the HTTP <code>POST</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        String des = request.getParameter("des");
        String img = request.getParameter("img");
        String hashtag_raw = request.getParameter("hashtag");
        
        int hashtag=0;
        DAO d = new DAO();
        try{
            hashtag = Integer.parseInt(hashtag_raw );
        }catch(NumberFormatException e){
            System.out.println(e);
        }
        HttpSession session = request.getSession();
        
        
        User u = (User) session.getAttribute("user");
        Post p = (Post) session.getAttribute("postUpdate");
        
        if(des==null) des = p.getDescript();
        if(img==null || img.equals("")) img =p.getImg();
        
        
        d.updatePost(des,img,hashtag,p.getId());

        response.sendRedirect("home");
    }

    /** 
     * Returns a short description of the servlet.
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
