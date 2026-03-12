<%-- 
    Document   : signup
    Created on : Feb 15, 2024, 9:06:49 AM
    Author     : kirit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <link rel="icon" href="assets/logo.svg" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>KnSw</title>
        <link
            rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
            integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
            crossorigin="anonymous"
            />

        <link rel="stylesheet" href="style.css" type="text/css" />
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
        <link
            href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@700&display=swap"
            rel="stylesheet"
            />
    </head>
    <body class="signup-body">
        <div
            class="container d-flex justify-content-center align-items-center min-vh-100"
            >
            <div class="row border rounded-5 p-3 bg-white shadow box-area">
                <div class="col-md-12">
                    <form class="row align-items-center text-center" action="regist">
                        <div class="header-text mb-4">
                            <h2>kimi no <span class="text-danger">shumi</span> wa。</h2>
                            <h3>Nice to meet u~~</h3>
                        </div>
                        <div class="row">
                            <div class="col-md-7">
                                <div class="input-group mb-3 ">
                                    <input
                                        type="text"
                                        class="form-control form-control-lg bg-light fs-6"
                                        placeholder="First Name"
                                        name="fname"
                                        
                                        />
                                </div>
                                <div class="input-group mb-3">
                                    <input
                                        type="text"
                                        class="form-control form-control-lg bg-light fs-6"
                                        placeholder="Last Name"
                                        name="lname"
                                        required
                                        />
                                </div>
                                <div class="input-group mb-3 ">
                                    <input
                                        type="text"
                                        class="form-control form-control-lg bg-light fs-6"
                                        placeholder="Username"
                                        name="uname"
                                        required
                                        />
                                </div>
                                <div class="input-group mb-3">
                                    <input
                                        type="email"
                                        class="form-control form-control-lg bg-light fs-6"
                                        placeholder="Email address"
                                        name="email"
                                        required
                                        />
                                </div>
                                <div class="input-group mb-3">
                                    <input
                                        type="password"
                                        class="form-control form-control-lg bg-light fs-6"
                                        placeholder="Password"
                                        name="password"
                                        required
                                        />
                                </div>
                                <div class="input-group mb-1">
                                    <input
                                        type="password"
                                        class="form-control form-control-lg bg-light fs-6"
                                        placeholder="Confirm Password"
                                        name="cpassword"
                                        required
                                        />
                                </div>
                                <div class="input-group mb-5 d-flex justify-content-between">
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
                                        <p class="text-success"> Create successfully!!</p>
                                    </c:if>
                                </div>
                            </div>
                            <div class="col-md-5"><img src="image/signup-image.jpg" alt="alt"/></div>
                        </div>
                        <div class="input-group mb-3">
                            <button class="btn btn-lg btn-dark w-100 fs-6" type="submit">Sign Up</button>
                        </div>
                        <div class="row">
                            <small
                                >Already have an account? <a href="login.jsp">Login</a></small
                            >
                        </div>
                        <div class="row">
                            <a href="index.jsp"
                               ><svg
                                    xmlns="http://www.w3.org/2000/svg"
                                    width="30"
                                    height="30"
                                    fill="currentColor"
                                    class="bi bi-box-arrow-left text-black"
                                    viewBox="0 0 16 16"
                                    >
                                <path
                                    fill-rule="evenodd"
                                    d="M6 12.5a.5.5 0 0 0 .5.5h8a.5.5 0 0 0 .5-.5v-9a.5.5 0 0 0-.5-.5h-8a.5.5 0 0 0-.5.5v2a.5.5 0 0 1-1 0v-2A1.5 1.5 0 0 1 6.5 2h8A1.5 1.5 0 0 1 16 3.5v9a1.5 1.5 0 0 1-1.5 1.5h-8A1.5 1.5 0 0 1 5 12.5v-2a.5.5 0 0 1 1 0v2z"
                                    />
                                <path
                                    fill-rule="evenodd"
                                    d="M.146 8.354a.5.5 0 0 1 0-.708l3-3a.5.5 0 1 1 .708.708L1.707 7.5H10.5a.5.5 0 0 1 0 1H1.707l2.147 2.146a.5.5 0 0 1-.708.708l-3-3z"
                                    /></svg
                                ></a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        <script
            src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.min.js"
            integrity="sha384-cuYeSxntonz0PPNlHhBs68uyIAVpIIOZZ5JqeqvYYIcEL727kskC66kF92t6Xl2V"
            crossorigin="anonymous"
        ></script>
        <script
            src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"
            integrity="sha384-oBqDVmMz9ATKxIep9tiCxS/Z9fNfEXiDAYTujMAeBAsjFuCZSmKbSSUnQlmh/jp3"
            crossorigin="anonymous"
        ></script>
        <script
            src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.min.js"
            integrity="sha384-cuYeSxntonz0PPNlHhBs68uyIAVpIIOZZ5JqeqvYYIcEL727kskC66kF92t6Xl2V"
            crossorigin="anonymous"
        ></script>
    </body>
</html>

