
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>RDA - LMS</title>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
        <link rel="stylesheet" type="text/css" href="files/bootstrap/css/bootstrap.min.css">
        <link rel="stylesheet" type="text/css" href="files/icon/feather/css/feather.css">
        <link rel="stylesheet" type="text/css" href="files/css/style_.css">
        <link rel="stylesheet" type="text/css" href="files/css/pages_.css">
        <link rel="stylesheet" type="text/css" href="files/css/waves.min.css">
        <link rel="stylesheet" type="text/css" href="files/css/frost-theme.css?v=2">
        <meta name="keywords" content="RDA-IT,cms">
        <meta name="author" content="RDA-IT">
        <link rel="icon" href="files/images/favicon.png" type="images/x-icon">
    </head>
    <body class="frost-login-body">
        <%@include file="JSPF/loader.jsp" %>
        <section class="login-block">

            <div class="container-fluid">
                <div class="row">
                    <div class="col-sm-12">
                        <div class="frost-login-shell">
                            <form class="md-float-material form-material">
                                <div class="text-center">
                                    <div class="frost-login-logo-wrap">
                                        <img src="files/images/logo.png" width="300" alt="logo.png">
                                        <span class="frost-login-portal-tag">Letter Management System</span>
                                    </div>
                                </div>
                                <div class="auth-box card">
                                    <div class="card-block">

                                        <div class="row m-b-10">
                                            <div class="col-md-12 text-center">
                                                <span class="frost-uat-pill">**UAT**</span>
                                                <h3 class="text-center frost-login-title">Welcome Back</h3>
                                            </div>
                                        </div>

                                        <p class="text-muted text-center frost-login-sub">Sign in with your Computer Login to continue</p>
                                        <div id="altarea"></div>
                                        <div class="form-group form-primary">
                                            <div class="frost-input-icon-wrap">
                                                <i class="feather icon-user frost-input-left-icon"></i>
                                                <input type="text" id="username" name="user-name" class="form-control" placeholder="Enter your username" required="">
                                            </div>
                                            <span class="form-bar"></span>
                                            <label class="float-label" for="username">Username</label>
                                        </div>
                                        <div class="form-group form-primary">
                                            <div class="frost-input-icon-wrap">
                                                <i class="feather icon-lock frost-input-left-icon"></i>
                                                <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required="">
                                                <button type="button" class="frost-pwd-toggle" id="togglePwdBtn" aria-label="Show or hide password">
                                                    <i class="feather icon-eye"></i>
                                                </button>
                                            </div>
                                            <span class="form-bar"></span>
                                            <label class="float-label" for="password">Password</label>
                                        </div>

                                        <div class="row m-t-30">
                                            <div class="col-md-12">
                                                <button type="button" id="loginbtn" class="btn btn-primary btn-md btn-block waves-effect text-center m-b-20">LOGIN</button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </form>
                            <div class="frost-login-footer-note">Road Development Authority &middot; IS &amp; NM Division</div>
                        </div>
                    </div>
                </div>
            </div>

        </section>
        <script type="text/javascript" src="files/jquery/js/jquery.min.js"></script>
        <script type="text/javascript" src="files/js/popper.min.js"></script>
        <script type="text/javascript" src="files/bootstrap/js/bootstrap.min.js"></script>
        <script type="text/javascript" src="files/js/jquery.slimscroll.js"></script>
        <script src="files/js/waves.min.js" defer=""></script>
        <script src="files/js/common-pages.js" defer=""></script>
        <script>

            function loadDiv(card) {
                var $this = $(card);
                $this.addClass("div-load");
                $this.append('<div class="div-loader"><i class="loader2"></div>');
            }

            function finishLoadDiv(card) {
                var $this = $(card);
                $this.children(".div-loader").remove();
                $this.removeClass("div-load");
            }

            $('#loginbtn').click(function () {

                if ($(this).text() !== 'LOGIN') {
                    return;
                }

                $('#altarea').html('');
                loadDiv($('#card-block').parents('.card-block'));
                $(this).html('<i class="feather icon-radio rotate-refresh"></i>');
                $.post('login', {username: $('#username').val(), password: $('#password').val()}, function (data) {
                    // var data = JSON.parse(res);
                    if (data === "ok") {
                        window.location.href = '${pageContext.request.contextPath}/index';
                    } else if (data === "locked") {
                        var alttemp = '<div class="alert alert-danger alert-dismissible">' +
                                '<a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>' +
                                '<strong></strong> Your Account is Locked !, Please Contact IT Department' +
                                '</div>';
                        $('#altarea').append(alttemp);
                    } else {
                        var alttemp = '<div class="alert alert-danger alert-dismissible">' +
                                '<a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>' +
                                '<strong>Error!</strong> Invalid Username or Password' +
                                '</div>';
                        $('#altarea').append(alttemp);
                    }
                    $('#loginbtn').html('LOGIN');
                }).fail(function () {
                    var alttemp = '<div class="alert alert-danger alert-dismissible">' +
                            '<a href="#" class="close" data-dismiss="alert" aria-label="close">&times;</a>' +
                            '<strong>Error!</strong> Someting Went Wrong !' +
                            '</div>';
                    $('#altarea').append(alttemp);
                });
            });

            $('#password').on('keypress', function (e) {
                if (e.which === 13) {
                    $('#loginbtn').click();
                }
            });

            $('#togglePwdBtn').on('click', function () {
                const pwd = $('#password');
                const isPwd = pwd.attr('type') === 'password';
                pwd.attr('type', isPwd ? 'text' : 'password');
                $(this).find('i').toggleClass('icon-eye icon-eye-off');
            });
        </script>
    </body>
</html>
