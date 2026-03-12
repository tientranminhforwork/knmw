<%-- 
    Document   : visitHome
    Created on : Mar 9, 2024, 3:32:41 PM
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
                            <img src="${sessionScope.userVisit.img}">
                        </div>
                        <div class="handle">
                            <h4>${sessionScope.userVisit.acc.fname} ${sessionScope.userVisit.acc.lname}</h4>
                            <p class="text-muted">
                                @${sessionScope.userVisit.acc.uname}
                            </p>
                        </div>
                    </a>


                </div>

                <!----------------- MIDDLE -------------------->
                <div class="middle">

                    <!----------------- END OF STORIES -------------------->

                    <!----------------- FEEDS -------------------->
                    <c:if test="${empty sessionScope.listPostVisit}">
                        <div class="feeds text-center"><h2 class="text-muted " style="margin-top: 30px; font-size: 2rem;">None post</h2></div>
                    </c:if>
                    <c:if test="${not empty sessionScope.listPostVisit}">
                        <c:forEach var="c" items="${sessionScope.listPostVisit}">
                            <div class="feeds">
                                <!----------------- FEED 1 -------------------->
                                <div class="feed">

                                    <div class="head">
                                        <div class="user">
                                            <div class="profile-photo">
                                                <img src="${sessionScope.userVisit.img}">
                                            </div>
                                            <div class="info">
                                                <h3>${sessionScope.userVisit.acc.fname} ${sessionScope.userVisit.acc.lname} </h3>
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

                <!----------------- RIGHT -------------------->
                <c:if test="${sessionScope.userVisit.id ne sessionScope.user.id}">
                    <div id="follow-btn" class="text-center" style="position: fixed;top:90px;right:200px">
                        <a id="${sessionScope.userVisit.id}" class="btn btn-primary ${sessionScope.fStatement?'':'liked3'}">${sessionScope.fStatement?"Followed":"Follow"}</a>
                    </div>
                </c:if>

                <!----------------- END OF RIGHT -------------------->
            </div>
        </main>
        <div class="popup profile-popup">
            <div>
                <div class="popup-box profile-popup-box">
                    <h1>${sessionScope.userVisit.acc.fname} ${sessionScope.userVisit.acc.lname}</h1>
                    <p>@${sessionScope.userVisit.acc.uname}</p>
                    <small class="text-muted">${sessionScope.userVisit.acc.email}</small>
                    <div id="my-profile-picture">
                        <img src="${sessionScope.userVisit.img}" alt="">
                    </div>

                    

                </div>
                <span class="close"><i class="uil uil-cancel"></i></span>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>                
        <script src="./index2.js"></script>
    </body>
</html>
