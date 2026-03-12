<%-- 
    Document   : profile
    Created on : Mar 4, 2024, 3:16:06 PM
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
        <%@include file="nav.jsp" %>
        <main>
            <div class="middle">

                <form style="width: 100%" class="popup-box add-post-popup-box" action="update-post" method="post">
                            <h1>Update post</h1>
                            <div class="row post-title">

                                <input style=" caret-color:black;" value="${sessionScope.postUpdate.descript}" type="text" id="add-post" name="des">

                                <label style="font-size:1rem">Choose hashtag:</label>
                                <select class="btn btn-primary " name="hashtag">

                                    <c:forEach var="c" items="${sessionScope.listHashtag}">
                                        <option ${sessionScope.postUpdate.hashtag.id eq c.id?'selected':''} value="${c.id}">${c.value}</option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="row post-img">
                                <img src="image/${sessionScope.postUpdate.img}" id="postImg">
                                <label for="feed-pic-upload" class="feed-upload-button">
                                    <span class="close"><i class="uil uil-focus-add"></i></span>
                                    Upload A Picture
                                </label>
                                <input type="file" accept="images" id="feed-pic-upload" name="img">

                            </div>
                            <input type="submit" class="btn btn-primary btn-lg" value="Update Post">
                        </form>

            </div>
        </main>
    </body>



    <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>                
    <script src="./index3.js"></script>
</html>
