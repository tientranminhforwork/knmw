<%-- 
    Document   : login
    Created on : Feb 15, 2024, 8:58:08 AM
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
            />

        <link rel="stylesheet" href="style.css" type="text/css" />
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
        <link
            href="https://fonts.googleapis.com/css2?family=Comfortaa:wght@700&display=swap"
            rel="stylesheet"
            />
    </head>
    <body class="login-body">
        <div
            class="container d-flex justify-content-center align-items-center min-vh-100"
            >
            <div class="row border rounded-5 p-3 bg-white shadow box-area login-div">
                <div class="col-md-12 right-box">
                    <form class="row align-items-center text-center" action="login" method="post">
                        <div class="header-text mb-4">
                            <h2>kimi no <span class="text-danger">shumi</span> wa。</h2>
                            <h4>Welcom back!</h4>

                        </div>
                        <div class="row align-items-center">
                            <div class="col-md-7">
                                <div class="input-group mb-3">
                                    <input
                                        type="text"
                                        class="form-control form-control-lg bg-light fs-6"
                                        placeholder="Email address"
                                        name="email"
                                        required
                                        />
                                </div>
                                <div class="input-group mb-1">
                                    <input
                                        type="password"
                                        class="form-control form-control-lg bg-light fs-6"
                                        placeholder="Password"
                                        name="password"
                                        required
                                        />
                                </div>
                            </div>
                            <div class="col-md-5"><img src="image/sing.JPG" width="400px" alt="alt"/></div>
                        </div>
                        <div class="input-group mb-5 d-flex justify-content-center flex-column ">
                            <!--                            <div class="form-check">
                                                            <input
                                                                type="checkbox"
                                                                class="form-check-input"
                                                                id="formCheck"
                                                                />
                                                            <label for="formCheck" class="form-check-label text-secondary"
                                                                   ><small>Remember Me</small></label
                                                            >
                                                        </div>-->
                            <div>
                                <c:set var="s" value="${requestScope.statement}"></c:set>
                                <c:if test="${s eq 'f'}">
                                    <p class="text-danger"> Email or password is wrong!!</p>
                                </c:if>

                            </div>
<!--                            <div class="forgot ">
                                <small><a href="#">Forgot Password?</a></small>
                            </div>-->

                        </div>
                        <div class="input-group mb-3">
                            <button class="btn btn-lg btn-dark w-100 fs-6">Login</button>
                        </div>
                        <div class="row">
                            <small
                                >Don't have account? <a href="signup.jsp">Sign Up</a></small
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

