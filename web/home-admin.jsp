<%-- 
    Document   : home-admin
    Created on : Mar 11, 2024, 8:31:06 AM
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
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    </head>
    <body>
        <nav>
            <div class="container">
                <h2 class="logo">
                    <a href="#">
                        kimi no <span class="text-danger">shumi</span> wa。
                    </a>
                </h2>
<!--                                <form class="search-bar" action="search-name-admin">
                                    
                                    <input type="search" placeholder="Search for the person who you want to delete" name="name">
                                    
                                    <button type="submit"><span><i class="uil uil-search"></i></span></button>
                                </form>-->
                <div class="create">

                    <a href="admin.jsp"><button class="btn btn-logout">Logout</button></a>

                </div>
            </div>
        </nav>
        <main>
            <div class="middle" style="caret-color: black;">

                <div style="caret-color: black" class="profile" >
                    <h1>Statistical</h1>
                    <div  class="btn btn-primary" style="text-align: left;margin-bottom: 10px" >
                        <p style="min-width:300px ">Total User: ${sessionScope.userQuantity}</p>
                    </div>
                    <div  class="btn btn-primary" style="text-align: left;margin-bottom: 10px" >
                        <p style="min-width:300px ">Total Post: ${sessionScope.postQuantity}</p>
                    </div>
                    <div  class="btn btn-primary" style="text-align: left;margin-bottom: 10px" >
                        <p style="min-width:300px ">Total like: ${sessionScope.likeQuantity}</p>
                    </div>
                    <div  class="btn btn-primary" style="text-align: left;margin-bottom: 10px" >
                        <p style="min-width:300px ">Total hashtag: ${sessionScope.hashtagQuantity}</p>
                    </div>
                   

                    <form action="add-hashtag" class="btn " style="text-align: left;margin-bottom: 10px;display:flex;flex-direction: row" >
                        <input style="caret-color: black;" class="btn btn-primary" type="text" name="hashtag-add">
                        <input type="submit" class="btn btn-primary" value="Add Hashtag">
                    </form>

                    <form action="delete-hashtag" class="btn " style="text-align: left;margin-bottom: 10px;display:flex;flex-direction: row" >
                        <select class="btn btn-primary " name="hashtag">
                            <c:forEach var="c" items="${sessionScope.listHashtag}">
                                <option value="${c.id}">${c.value}</option>
                            </c:forEach>
                        </select>
                        <input type="submit" class="btn btn-primary" value="Delete Hashtag">
                    </form>

                </div>
            </div>
        </main>
    </body>
</html>
