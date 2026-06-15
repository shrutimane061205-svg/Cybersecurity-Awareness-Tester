<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Practice2registration.WebForm1" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Registration Page</title>

  <style>
    body {
        font-family: Arial;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
        position: relative;
        overflow: hidden;
    }

    /* 🔹 Blurred Background Image */
    body::before {
        content: "";
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: url('background.jpeg') no-repeat center center/cover;
        filter: blur(6px);
        z-index: -1;
    }

    /* 🔹 Registration Card */
    .reg-container {
        background: rgba(255,255,255,0.95);
        width: 350px;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0px 0px 20px rgba(0,0,0,0.25);
        backdrop-filter: blur(4px);
    }

    .reg-container h2 {
        text-align: center;
        margin-bottom: 15px;
    }

    .input-box {
        width: 95%;
        padding: 10px;
        margin: 8px 0;
        border: 1px solid #999;
        border-radius: 8px;
    }

    .btn-register {
        width: 100%;
        padding: 10px;
        background-color: #28a745;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
    }

    .btn-register:hover {
        background-color: #218838;
    }
</style>
    <script>
function validatePassword() {
    var password = document.getElementById("txtPassword").value;

    var regex = /^(?=.*[A-Z])(?=.*\d)(?=.*[@#$%^&*!]).{8,}$/;

    if (!regex.test(password)) {
        alert("❌ Password must have:\n- At least 8 characters\n- One Capital Letter\n- One Number\n- One Special Symbol (@,#,$ etc)");
        return false;
    }
    return true;
}
    </script>
</head>

<body>
    <form id="form1" runat="server">
        <div class="reg-container">
            <h2>Register</h2>

            <asp:TextBox ID="txtFullName" runat="server" CssClass="input-box" placeholder="Full Name"></asp:TextBox>
            <asp:RequiredFieldValidator ControlToValidate="txtFullName" runat="server" ErrorMessage="*" ForeColor="Red" />

            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-box" placeholder="Email"></asp:TextBox>
            <asp:RequiredFieldValidator ControlToValidate="txtEmail" runat="server" ErrorMessage="*" ForeColor="Red" />

            <asp:TextBox ID="txtUsername" runat="server" CssClass="input-box" placeholder="Username"></asp:TextBox>
            <asp:RequiredFieldValidator ControlToValidate="txtUsername" runat="server" ErrorMessage="*" ForeColor="Red" />

            <asp:TextBox ID="txtPassword" runat="server" CssClass="input-box" TextMode="Password" placeholder="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ControlToValidate="txtPassword" runat="server" ErrorMessage="*" ForeColor="Red" />

            <br />
            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-register" OnClick="btnRegister_Click" OnClientClick="return validatePassword();" />            <br /><br />

            <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>

        </div>
    </form>
</body>
</html>

