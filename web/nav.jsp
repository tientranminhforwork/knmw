<%-- 
    Document   : nav
    Created on : Feb 23, 2024, 9:52:47 AM
    Author     : kirit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <!--        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"/>-->
        <link rel="stylesheet" href="HomeCss.css" />
        <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://unicons.iconscout.com/release/v2.1.6/css/unicons.css">
        <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@700&display=swap" rel="stylesheet">
        <!--        <link rel="stylesheet" href="./css/HomeCss.css">-->
    </head>
    <body>
<!--        <nav class="navbar navbar-expand-lg navbar-dark  bg-dark fixed-top ">
            <div class="container d-flex justify-content-between ">
                <a href="#" class="logo text-white text-center">
                    kimi no <span class="text-danger">shumi</span> wa。
                </a>

                 Toggler 
                <button
                    class="navbar-toggler shadow-none border-0"
                    type="button"
                    data-bs-toggle="offcanvas"
                    data-bs-target="#offcanvasNavbar"
                    aria-controls="offcanvasNavbar"
                    >
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="search-bar">
                    <i class="uil uil-search"></i>
                    <input type="search" placeholder="Search for the person who you care about">
                </div>
                 Sidebar 
                <div
                    class="sidebar offcanvas offcanvas-start"
                    tabindex="-1"
                    id="offcanvasNavbar"
                    aria-labelledby="offcanvasNavbarLabel"
                    >
                     Sidebar Header 
                    <div class="offcanvas-header text-white border-bottom bg-secondary">
                        <img src="assets/logo.svg" width="75px" class="mx-auto d-block" />
                        <button
                            type="button"
                            class="btn-close btn-close-white shadow-none"
                            data-bs-dismiss="offcanvas"
                            aria-label="Close"
                            ></button>
                    </div>

                     Sidebar Body 
                    <div
                        class="offcanvas-body d-flex flex-column flex-lg-row p-4 p-lg-0 bg-dark"
                        >

                        <div
                            class="d-flex flex-column flex-lg-row justify-content-between align-items-center gap-3"
                            >
                            <a
                                href="#"
                                class=""
                                > <img src="" class="profile-photo"></a
                            >   
                            <a
                                href="logout"
                                class="text-black text-decoration-none px-3 py-1 rounded-4 bg-white"
                                >Logout</a
                            >

                        </div>
                    </div>
                </div>
            </div>
        </nav>-->


        <nav>
            <div class="container">
                <h2 class="logo">
                    <a href="home">
                    kimi no <span class="text-danger">shumi</span> wa。
                    </a>
                </h2>
                <form class="search-bar" action="search-name">
                    
                    <input type="search" placeholder="Search for the person who you care about" name="name">
                    
                    <button type="submit"><span><i class="uil uil-search"></i></span></button>
                </form>
                <div class="create">
                    <div class="profile-photo">
                        <a href="profile.jsp"><img src="${sessionScope.user.img}" alt=""></a>
                    </div>
                    <a href="logout"><button class="btn btn-logout">Logout</button></a>
                    
                </div>
            </div>
        </nav>
    </body>
</html>
