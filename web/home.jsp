<%-- 
    Document   : home
    Created on : Feb 15, 2024, 5:43:54 PM
    Author     : kirit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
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

        ------------------------------ MAIN ---------------------------------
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
                        <a href="home" class="menu-item active">
                            <span><i class="uil uil-home"></i></span>
                            <h3>Home</h3>   
                        </a>
                        <a href="explore" class="menu-item">
                            <span><i class="uil uil-compass"></i></span>
                            <h3>Explore</h3>
                        </a>

                        <a href="bookmark" class="menu-item">
                            <span><i class="uil uil-bookmark"></i></span>
                            <h3>Bookmarks</h3>
                        </a>

                    </div>

                </div>

                <!----------------- MIDDLE -------------------->
                <div class="middle">

                    <!----------------- END OF STORIES -------------------->
                    <form action="#" class="create-post">
                        <div class="profile-photo" id="my-profile-picture">
                            <img src="${sessionScope.user.img}">
                        </div>
                        <input type="text" placeholder="What's on your mind, ${sessionScope.account.lname} ?" id="create-post">
                        <!--                        <input type="submit" value="Add Post" class="btn-small btn-primary" id="create-post">-->
                    </form>
                    <!----------------- FEEDS -------------------->
                    <c:if test="${empty sessionScope.listPost}">
                        <div class="feeds text-center"><h2 class="text-muted " style="margin-top: 30px; font-size: 2rem;">None post</h2></div>
                    </c:if>
                    <c:if test="${not empty sessionScope.listPost}">
                        <c:forEach var="c" items="${sessionScope.listPost}">
                            <div class="feeds">
                                <!----------------- FEED 1 -------------------->
                                <div class="feed">

                                    <div class="head">
                                        <div class="user">
                                            <div class="profile-photo">
                                                <img src="${sessionScope.user.img}">
                                            </div>
                                            <div class="info">
                                                <h3>${sessionScope.account.fname} ${sessionScope.account.lname} </h3>
                                                <small class="text-muted">${c.dateCreate}</small>
                                            </div>
                                        </div>
                                        <span class="edit" >
                                            <i class="uil uil-ellipsis-h"></i>
                                            <ul class="edit-menu">
                                                <li>
                                                    <a href="update-post?postId=${c.id}">
                                                        <i style="color:grey"  class="uil uil-pen"></i>
                                                        <input type="button" value="Edit">
                                                    </a>
                                                </li>
                                                <li>
                                                    <a href="delete-post?postId=${c.id}">
                                                        <i style="color:grey"  class="uil uil-trash"></i>
                                                        <input type="submit" value="Delete">
                                                    </a>
                                                </li>
                                            </ul>
                                        </span>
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
                <div class="right">
                    <!------- MESSAGES ------->
                    <div class="messages">
                        <div class="heading center">
                            <h4 >Following</h4>
                        </div>

                        <div class="swiper mySwiper">
                            <div class="swiper-wrapper">
                                <c:forEach var="c" items="${sessionScope.listFollows}">
                                    <div class="message swiper-slide ">
                                        <div class="profile-photo-2" id="${c.id}">
                                            <img src="${c.img}">
                                        </div>
                                        <div class="message-body">
                                            <h5>${c.acc.fname} ${c.acc.lname}</h5>
                                            <p class="text-mute">@${c.acc.uname}</p>
                                        </div>
                                    </div>
                                </c:forEach>

                                <div class="message swiper-slide"></div>
                                <div class="message swiper-slide"></div>
                                <div class="message swiper-slide"></div>

                            </div>
                            <!--                            <div class="swiper-pagination"></div>-->
                        </div>
                    </div>

                    <div class="messages" style="margin-top:10px">
                        <div class="heading center">
                            <h4 >Your follower</h4>
                        </div>

                        <div class="swiper mySwiper">
                            <div class="swiper-wrapper">
                                <c:forEach var="c" items="${sessionScope.listFollower}">
                                    <div class="message swiper-slide ">
                                        <div class="profile-photo-3" id="${c.id}">
                                            <img src="${c.img}">
                                        </div>
                                        <div class="message-body">
                                            <h5>${c.acc.fname} ${c.acc.lname}</h5>
                                            <p class="text-mute">@${c.acc.uname}</p>
                                        </div>
                                    </div>
                                </c:forEach>

                                <div class="message swiper-slide"></div>
                                <div class="message swiper-slide"></div>
                                <div class="message swiper-slide"></div>

                            </div>

                        </div>
                    </div>
                </div>
                <!----------------- END OF RIGHT -------------------->
            </div>
        </main>

        <c:forEach var="f" items="${sessionScope.listFollows}">
            <div class="popup profile-popup-2" id="a${f.id}">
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



        <div class="popup profile-popup">
            <div>
                <div class="popup-box profile-popup-box">
                    <h1>${sessionScope.user.acc.fname} ${sessionScope.user.acc.lname}</h1>
                    <p>@${sessionScope.user.acc.uname}</p>
                    <small class="text-muted">${sessionScope.user.acc.email}</small>
                    <div id="my-profile-picture">
                        <img src="${sessionScope.user.img}" alt="">
                    </div>
                    <form action="submit-img">
                        <label for="profile-upload" class="btn btn-primary btn-lg">
                            Update Profile Picture
                        </label>
                        <input type="file" accept="images" id="profile-upload" name="newImage"><br/>
                        <input class="btn-profile-upl btn-primary" type="submit" value="Save">
                    </form>

                </div>
                <span class="close"><i class="uil uil-cancel"></i></span>
            </div>
        </div>

        <div class="popup add-post-popup">
            <div>
                <form class="popup-box add-post-popup-box" action="add-post">
                    <h1>Add new post</h1>
                    <div class="row post-title">

                        <input style="caret-color:black" type="text" id="add-post" name="describe" required>

                        <label style="font-size:1rem">Choose hashtag:</label>
                        <select class="btn btn-primary " name="hashtag">

                            <c:forEach var="c" items="${sessionScope.listHashtag}">
                                <option value="${c.id}">${c.value}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="row post-img">
                        <img src="" id="postImg">
                        <label for="feed-pic-upload" class="feed-upload-button">
                            <span class="close"><i class="uil uil-focus-add"></i></span>
                            Upload A Picture
                        </label>
                        <input type="file" accept="images" id="feed-pic-upload" name="img">

                    </div>
                    <input type="submit" class="btn btn-primary btn-lg" value="Add Post">
                </form>
                <form ac><span class="close"><i class="uil uil-cancel"></i></span></form>
            </div>
        </div>




        <c:forEach var="c" items="${sessionScope.listPost}">
            <div class="popup like-popup" id="a${c.id}">
                <div>
                    <div class="like-popup-box">
                        <div>
                            <div class="">
                                <h1 class="text-center">Liked</h1>
                                <div class="swiper mySwiper2">
                                    <div class="swiper-wrapper">
                                        <c:forEach var="d" items="${sessionScope.listLikeCount}">
                                            <c:if test="${d.post.id eq c.id}">


                                                <form action="#" class="search-name-result swiper-slide">
                                                    <div class="profile-photo-2" >
                                                        <img src="${d.user.img}">
                                                    </div>
                                                    <div class="handle">
                                                        <h4>${d.user.acc.fname} ${d.user.acc.lname}</h4>
                                                        <p class="text-muted">
                                                            @${d.user.acc.uname}
                                                        </p>
                                                    </div>
                                                </form>


                                            </c:if>              


                                        </c:forEach>
                                    </div>
                                </div>
                            </div>                       
                        </div>
                    </div>
                    <span class="close"><i class="uil uil-cancel"></i></span>
                </div>
            </div>
        </c:forEach>

        <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>                
        <script src="./index.js"></script>
    </body>
</html>
