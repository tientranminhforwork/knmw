<%-- 
    Document   : search-name
    Created on : Mar 4, 2024, 11:04:14 AM
    Author     : kirit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="icon" href="assets/logo.svg" />
        <title>KnSw</title>
        <!-- IconScout CDN -->
        <link rel="stylesheet" href="https://unicons.iconscout.com/release/v2.1.6/css/unicons.css">
        <!-- Stylesheet -->
        <!--    <link rel="stylesheet" href="css/bootstrap.min.css"/>-->
        <link href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@700&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="./css/HomeCss.css">
        <link
            rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css"
            />
    </head>
    <body>
        <nav>
            <div class="container">
                <h2 class="logo">
                    <a href="home-admin">
                    kimi no <span class="text-danger">shumi</span> wa。
                    </a>
                </h2>
                <form class="search-bar" action="search-name-admin">
                    
                    <input type="search" placeholder="Search for the person who you want to delete" name="name">
                    
                    <button type="submit"><span><i class="uil uil-search"></i></span></button>
                </form>
                <div class="create">

                    <a href="admin.jsp"><button class="btn btn-logout">Logout</button></a>
                    
                </div>
            </div>
        </nav>
        <main>
            <div class="middle">
                <h1>Search result:</h1>
                <c:set var="e" value="${requestScope.u}"></c:set>
                <c:if  test="${empty e}">
                    <h2 class="text-muted">None</h2>
                </c:if>


                <c:if  test="${e != null}">
                    <c:forEach var="d" items="${e}">
                        <form action="#" class="search-name-result" id="${d.id}">
                            <div class="profile-photo" id="${d.id}">
                                <img src="${d.img}">
                            </div>
                            <div class="handle">
                                <h4>${d.acc.fname} ${d.acc.lname}</h4>
                                <p class="text-muted">
                                    @${d.acc.uname}
                                </p>
                            </div>
                        </form>
                    </c:forEach>
                </c:if>
            </div>
        </main>

        <c:forEach var="f" items="${e}">
            <div class="popup profile-popup" id="a${f.id}">
                <div>
                    <div class="popup-box profile-popup-box">
                        <h1>${f.acc.fname} ${f.acc.lname}</h1>
                        <p>@${f.acc.uname} </p>
                        <small class="text-muted">${f.acc.email}</small>
                        <div id="my-profile-picture">
                            <img src="${f.img}" alt="">
                        </div>

                            <a href="delete-user?userId=${f.id}" class="btn btn-primary">Delete</a>
                        

                    </div>
                    <span class="close"><i class="uil uil-cancel"></i></span>
                </div>
            </div>
        </c:forEach>

        <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>                
        <script src="./index2.js"></script>
    </body>
</html>
