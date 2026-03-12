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
import java.sql.Date;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import model.Post;
import model.User;

/**
 *
 * @author kirit
 */
@WebServlet(name = "ExplorerServlet", urlPatterns = {"/explorer"})
public class ExplorerServlet extends HttpServlet {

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
            out.println("<title>Servlet ExplorerServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ExplorerServlet at " + request.getContextPath() + "</h1>");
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
        HttpSession session = request.getSession();
        User u = (User) session.getAttribute("user");
        DAO d = new DAO();
        Date date = null;
        int hashtag = 0;
        String name = request.getParameter("name");
        String des = request.getParameter("des");
        String date_raw = request.getParameter("date");
        String hashtag_raw = request.getParameter("hashtag");
        String fill = request.getParameter("fill");
        try {
            date = ((date_raw == null) || (date_raw.equals("")))
                    ? null : Date.valueOf(date_raw);
            hashtag = Integer.parseInt(hashtag_raw);
        } catch (NumberFormatException e) {

        }
        List<Post> list = d.filterPost(name, des, date, hashtag);
        List<Post> listReal = new ArrayList<>();
        for (Post p : list) {
            listReal.add(new Post(p.getId(), p.getUser(), p.getImg(),
                    p.getDescript(), p.getDateCreate(), p.getHashtag(),
                    d.getLikeStatement(p.getId(),u.getId()), d.getBookmarkStatement(p.getId(),u.getId()),
                    d.getLike(p.getId())));
        }
        if (fill != null) {
            switch (fill) {
                case "Most-Like":
                    Collections.sort(listReal);
                    break;
                case "Liked":
                    Iterator<Post> iterator = listReal.iterator();
                    while (iterator.hasNext()) {
                        Post p = iterator.next();
                        if (!p.isLikeStatement()) {
                            iterator.remove(); // Xóa phần tử khỏi danh sách
                        }
                    }
                    break;
                default:
                    break;
            }
        }
        List<User> lu = new ArrayList<>();
        for(Post p:listReal){
            lu.add(p.getUser());
        }
        
        session.setAttribute("listPostFilter", listReal);
        session.setAttribute("nameFilter", name);
        session.setAttribute("desFilter", des);
        session.setAttribute("dateFilter", date);
        session.setAttribute("hashtagFilter", hashtag);
        session.setAttribute("fillFilter", fill);
        session.setAttribute("listUserFilter", lu);
        response.sendRedirect("explore.jsp");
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
