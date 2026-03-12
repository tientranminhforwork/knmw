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
import java.util.ArrayList;
import java.util.List;
import model.Bookmark;
import model.Follower;
import model.Follows;
import model.Hashtag;
import model.Post;
import model.User;
import model.likeCount;

/**
 *
 * @author kirit
 */
@WebServlet(name = "PrepareHomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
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
            out.println("<title>Servlet PrepareHomeServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet PrepareHomeServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try (PrintWriter out = response.getWriter()) {
            DAO d = new DAO();
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");
            session.setAttribute("user", d.getUserById(user.getId()));
            
            List<Post> listPost = d.getAllPostByUserId(user.getId());
            List<Post> listPostReal=new ArrayList<Post>();
            for(Post p:listPost){
                listPostReal.add(new Post(p.getId(),p.getIdUser(),p.getImg(),p.getDescript(),
                        p.getDateCreate(),p.getHashtag(),d.getLikeStatement(p.getId(),user.getId()),
                                 d.getBookmarkStatement(p.getId(),user.getId()),d.getLike(p.getId())));
            }
            session.setAttribute("listPost", listPostReal);
            
            List<Hashtag> lh =d.getAllHashtag();
            session.setAttribute("listHashtag", lh);
            
            List<likeCount> ll=d.getLiked(user);
            session.setAttribute("listLikeCount", ll);
            
            List<Follows> fs = new ArrayList();
            List<User> fss = new ArrayList<>();
            fs = d.getAllFollowsByUserId(user.getId());
            for(Follows f: fs){
                fss.add(d.getUserById(f.getIdFollow()));
            }
            session.setAttribute("listFollows", fss);
            
            List<Follower> fer = new ArrayList();
            List<User> ferr = new ArrayList<>();
            fer = d.getAllFollowerByUserId(user.getId());
            for(Follower f: fer){
                ferr.add(d.getUserById(f.getIdUser()));
            }
            session.setAttribute("listFollower", ferr);
            
            List<Bookmark> bm = new ArrayList<>();
            bm = d.getBookmarkByUserId(user.getId(),user);
            session.setAttribute("bookmark", bm);
            request.getRequestDispatcher("home.jsp").forward(request, response);
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
