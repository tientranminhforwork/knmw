<%-- 
    Document   : admin
    Created on : Feb 15, 2024, 5:04:21 PM
    Author     : kirit
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
        <form action="login-master"
            class="container d-flex justify-content-center align-items-center min-vh-100"
            >
            <div class="row border rounded-5 p-3 bg-white shadow box-area login-div">
                <div class="col-md-12 right-box">
                    <div class="row align-items-center text-center">
                        <div class="header-text mb-4">
                            <h4>Welcom back master!</h4>
                            <img src="image/maid.jpg" alt="alt" class="img-fluid w-25"/>
                        </div>
                        <div class="input-group mb-3">
                            <input
                                type="text"
                                class="form-control form-control-lg bg-light fs-6"
                                placeholder="Email address"
                                name="email"
                                />
                        </div>
                        <div class="input-group mb-1">
                            <input
                                type="password"
                                class="form-control form-control-lg bg-light fs-6"
                                placeholder="Password"
                                name="password"
                                />
                        </div>
                        
                        <div class="input-group mb-3">
                            <button class="btn btn-lg btn-dark w-100 fs-6">Login</button>
                        </div>
                        
                        
                    </div>
                </div>
            </div>
        </form>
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
