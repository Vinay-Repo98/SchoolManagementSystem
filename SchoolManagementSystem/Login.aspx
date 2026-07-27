<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SchoolManagementSystem.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="Content/bootstrap.min.css" rel="stylesheet" />
    <script src="Scripts/popper.min.js"></script>
    <script src="Scripts/jquery-3.6.0.min.js"></script>
    <script src="Scripts/bootstrap.min.js"></script>

    <style>
        .login, .image {
            min-height: 100vh;
        }

        .bg-image {
            background-image: url('../Image/login.jpg');
            background-size: cover;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <%--<div style="background-image:url('/Image/login.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;"></div>--%>
        <div class="container-fluid">
            <div class="row no-gutters">
                <div class="col-md-6 d-none d-md-flex bg-image"></div>

                <div class="col-md-6 bg-light">
                    <div class="login d-flex align-items-center py-4">
                        <div class="container">
                            <div class="row">
                                <div class="col-lg-10 col-xl-7 mx-auto">
                                    <h2 class="display-4 pb-3">Sign In</h2>
                                    <p class="text-muted mb-4">Login Page for Admin & Teacher.</p>

                                    <div class="form-group mb-3">
                                        <input id="inputEmail" runat="server" placeholder="Enter Email Id" type="text" required class="form-control rounded-pill border-0 shadow-sm px-4" />
                                    </div>

                                    <div class="form-group mb-3">
                                        <input id="inputPassword" runat="server" placeholder="Enter Password" type="password" required class="form-control rounded-pill border-0 shadow-sm px-4" />
                                    </div>

                                    <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="form-control rounded-pill border-0 shadow-sm px-4" ForeColor="White" BackColor="#5558C9" OnClick="btnLogin_Click" />
                                    <div class="text-center d-flex justify-content-between mt-4">
                                        <asp:Label ID="lblMsg" runat="server" ></asp:Label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
