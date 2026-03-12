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
            <div class="middle" style="caret-color: black">
                
                <form style="caret-color: black" class="profile" action="change-infor">
                    <h1>Profile</h1>
                    <div class="profile-photo" id="">
                            <img src="${sessionScope.user.img}">
                        </div>
                    <input
                        style="caret-color: black"
                        type="text"
                        class="btn btn-primary profile-btn"
                        placeholder="First Name"
                        value="${sessionScope.user.acc.fname}"
                        name="fname"
                        />
                    <input
                        style="caret-color: black"
                        type="text"
                        class="btn btn-primary profile-btn"
                        placeholder="Last Name"
                        value="${sessionScope.user.acc.lname}"
                        name="lname"
                        />
                    <input
                        style="caret-color: black"
                        type="text"
                        class="btn btn-primary profile-btn"
                        value="${sessionScope.user.acc.uname}"
                        placeholder="Username"
                        name="uname"
                        />
                    <input
                        style="caret-color: black"
                        type="email"
                        class="btn btn-primary profile-btn"
                        value="${sessionScope.user.acc.email}"
                        placeholder="Email address"
                        name="email"
                        />
                    <input
                        style="caret-color: black"
                        type="password"
                        class="btn btn-primary profile-btn"
                        placeholder="Password"
                        value="${sessionScope.user.acc.password}"
                        name="password"
                        />
                    <input
                        style="caret-color: black"
                        type="password"
                        class="btn btn-primary profile-btn"
                        placeholder="Confirm Password"
                        name="cpassword"
                        />
                    <button type="submit" class="btn btn-primary" >Save</button>

                    <c:set var="s" value="${requestScope.statement}"></c:set>
                    <c:if test="${s eq 'ul'}">
                        <p class="text-danger"> confirm password not like!!</p>
                    </c:if>
                    <c:if test="${s eq 'lu'}">
                        <p class="text-danger"> username has been used!! </p>
                    </c:if>
                    <c:if test="${s eq 'le'}">
                        <p class="text-danger"> email has been used!! </p>
                    </c:if>

                    <c:if test="${s eq 's'}">
                        <p class="text-success"> Change successfully!!</p>
                    </c:if>



                </form>
            </div>
        </main>
    </body>
    <div class="popup profile-popup">
            <div>
                <div class="popup-box profile-popup-box">
                    
                    <div id="my-profile-picture">
                        <img src="${sessionScope.user.img}" alt="">
                    </div>

                    <label for="profile-upload" class="btn btn-primary btn-lg">
                        Update Profile Picture
                    </label>
                    <input type="file" accept="images" id="profile-upload">

                </div>
                <span class="close"><i class="uil uil-cancel"></i></span>
            </div>
        </div>

        

        <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>                
        <script src="./index.js"></script>
</html>
