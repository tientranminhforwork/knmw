<%-- 
    Document   : explore
    Created on : Mar 10, 2024, 9:29:38 AM
    Author     : kirit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
        <%@include file="nav.jsp" %>
        <main>
            <div class="container">
                <!----------------- LEFT -------------------->
                <div class="left">
                    <a class="profile">
                        <div class="profile-photo" id="my-profile-picture">
                            <img src="${sessionScope.user.img}">
                        </div>
                        <div class="handle">
                            <h4>${sessionScope.account.fname} ${sessionScope.account.lname}</h4>
                            <p class="text-muted">
                                @${sessionScope.account.uname}
                            </p>
                        </div>
                    </a>

                    <!----------------- SIDEBAR -------------------->
                    <div class="sidebar">
                        <a href="home" class="menu-item">
                            <span><i class="uil uil-home"></i></span>
                            <h3>Home</h3>   
                        </a>
                        <a href="explore" class="menu-item active">
                            <span><i class="uil uil-compass"></i></span>
                            <h3>Explore</h3>
                        </a>

                        <a href="bookmark" class="menu-item">
                            <span><i class="uil uil-bookmark"></i></span>
                            <h3>Bookmarks</h3>
                        </a>

                    </div>
                    <!----------------- END OF SIDEBAR -------------------->
                    <!--                    <label class="btn btn-primary" for="create-post">Create Post</label>-->
                </div>

                <!----------------- MIDDLE -------------------->
                <div class="middle" style="position: relative;top: -18px;">

                    <!----------------- END OF STORIES -------------------->

                    <!----------------- FEEDS -------------------->
                    <c:if test="${empty sessionScope.listPostFilter}">
                        <div class="feeds text-center"><h2 class="text-muted " style="margin-top: 30px; font-size: 2rem;">None</h2></div>
                    </c:if>
                    <c:if test="${not empty sessionScope.listPostFilter}">
                        <c:forEach var="c" items="${sessionScope.listPostFilter}">
                            <div class="feeds">
                                <!----------------- FEED 1 -------------------->
                                <div class="feed">

                                    <div class="head">
                                        <div class="user">
                                            <div class="profile-photo" id="${c.user.id}">
                                                <img src="${c.user.img}">
                                            </div>
                                            <div class="info">
                                                <h3>${c.user.acc.fname} ${c.user.acc.lname} </h3>
                                                <small class="text-muted">${c.dateCreate}</small>
                                            </div>
                                        </div>

                                    </div>

                                    <div class="caption" style="margin-top:5px;margin-left:5px;font-size:1.5rem">
                                        <p>${c.descript}
                                        </p>
                                    </div>

                                    <div class="hashtag text-muted" style="margin-left:5px">
                                        <a class="text-muted" href="explorer?hashtag=${c.hashtag.id}">#${c.hashtag.value}</a>
                                    </div>
                                    <c:if test="${not empty c.img}">
                                        <div class="photo">
                                            <img src="./image/${c.img}">
                                        </div>
                                    </c:if>


                                    <div class="action-buttons">
                                        <div class="interaction-buttons "id="${c.id}">
                                            <span><i style="font-size:1.2rem" class="fa  fa-heart action-button ${c.likeStatement?'liked':''}"></i></span>
<!--                                            <span class="comment-icon" id="${c.id}"><i class="uil uil-comment-dots"></i></span>-->

                                        </div>

                                        <div class="bookmark" id="${c.id}">
                                            <span><i class="uil uil-bookmark-full ${c.bookmarkStatement?'liked2':''}"></i></span>
                                        </div>

                                    </div>

                                    <div class="liked-by" id="liked-by-${c.id}">

                                        <p class="liked-by-by" id="${c.id}"><b>${c.like}</b> Liked</p>
                                    </div>
                                </div>
                            </div>


                        </c:forEach>
                    </c:if>
                    <!----------------- END OF FEED 1 -------------------->
                </div>

                <!----------------- END OF MIDDLE -------------------->
                <div class="right">
                    <!------- MESSAGES ------->
                    <div class="messages">
                        <form action="explorer">
                            <div class="heading center">
                                <h4 >Filter</h4>
                            </div>
                            <!------- SEARCH BAR ------->

                            <div class="search-bar search-bar-small ">
                                <i class="uil uil-search"></i>
                                <input value="${sessionScope.nameFilter}" type="search" placeholder="Search by name" id="message-search" name="name">
                            </div>

                            <div class="search-bar search-bar-small ">
                                <i class="uil uil-search"></i>
                                <input value="${sessionScope.desFilter}" type="search" placeholder="Search by descipt" id="message-search" name="des">
                            </div>

                            <div class="search-bar search-bar-small ">
                                <i class="uil uil-search"></i>
                                <input value="${sessionScope.dateFilter}" type="date" placeholder="Search from date" id="message-search" name="date">
                            </div>

                            <div class="search-bar search-bar-small ">
                                <select name="hashtag">
                                    <option ${sessionScope.hashtagFilter eq 0?'selected':''} value="0">---Hashtag---</option>
                                    <c:forEach var="c" items="${sessionScope.listHashtag}">
                                        <option ${sessionScope.hashtagFilter eq c.id?'selected':''} value="${c.id}">${c.value}</option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="search-bar search-bar-small ">  
                                <input type="radio" value="Most-Like" id="message-search" name="fill">Most Like
                            </div>

                            <div class="search-bar search-bar-small ">
                                <input type="radio" value="Liked" id="message-search" name="fill">Liked
                            </div>
                            <div class="text-center ">
                                <input class="btn btn-primary" type="submit" value="Search" id="message-search">
                            </div>
                        </form>

                    </div> 
                </div>
            </div>
        </main>
        <c:forEach var="f" items="${sessionScope.listUserFilter}">
            <div class="popup profile-popup" id="a${f.id}">
                <div>
                    <div class="popup-box profile-popup-box">
                        <h1>${f.acc.fname} ${f.acc.lname}</h1>
                        <p>@${f.acc.uname} </p>
                        <small class="text-muted">${f.acc.email}</small>
                        <div id="my-profile-picture">
                            <img src="${f.img}" alt="">
                        </div>

                        <a href="visit-home?userId=${f.id}" class="btn btn-primary">Visit Home</a>


                    </div>
                    <span class="close"><i class="uil uil-cancel"></i></span>
                </div>
            </div>
        </c:forEach>
        <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>                
        <script src="./index2.js"></script>
    </body>
</html>
