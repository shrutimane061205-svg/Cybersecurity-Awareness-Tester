<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Practice2registration.Home" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Cybersecurity Portal</title>

    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family: Arial, sans-serif;
        }

        body{
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background:url("background.jpeg") no-repeat center/cover;
        }

        /* Dark blur overlay */
        body::before{
            content:"";
            position:absolute;
            width:100%;
            height:100%;
            backdrop-filter: blur(8px);
            background: rgba(0,0,0,0.6);
            z-index:0;
        }

        /* Main layout */
        .main{
            position:relative;
            z-index:1;
            display:flex;
            gap:40px;
        }

        /* Cards */
        .card{
            width:400px;
            padding:40px;
            border-radius:20px;
            background:rgba(255,255,255,0.1);
            backdrop-filter: blur(12px);
            box-shadow:0 8px 30px rgba(0,0,0,0.4);
            color:white;
            text-align:center;
        }

        h1{
            font-size:32px;
            margin-bottom:15px;
        }

        h2{
            font-size:26px;
            margin-bottom:15px;
        }

        p{
            font-size:16px;
            line-height:1.6;
            margin-bottom:25px;
        }

        .btn{
            background:#1da1f2;
            border:none;
            padding:12px 25px;
            margin:10px;
            border-radius:8px;
            color:white;
            font-size:15px;
            cursor:pointer;
            transition:0.3s;
        }

        .btn:hover{
            background:#0d8ddb;
            transform:scale(1.05);
        }
    </style>

    <script>
        function showLoginAlert() {
            alert("⚠ Please login first to continue.");
            window.location.href = "Login.aspx";
        }
    </script>

</head>

<body>
<form id="form1" runat="server">

    <div class="main">

        <!-- LEFT CARD -->
        <div class="card">
            <h1>Cybersecurity Awareness Tester</h1>

            <p>
                Test your cybersecurity knowledge through quizzes or learn important 
                security topics to stay safe online.
            </p>

            <button type="button" class="btn" onclick="showLoginAlert()">Start Quiz</button>
            <button type="button" class="btn" onclick="showLoginAlert()">Learn Topics</button>
        </div>

        <!-- RIGHT CARD -->
        <div class="card">
            <h2>Welcome to Cybersecurity Awareness Portal</h2>

            <p>
                Cybersecurity is the practice of protecting systems, networks, and programs 
                from digital attacks. These attacks aim to access, change, or destroy sensitive data.
            </p>

            <p>
                This portal helps you learn cybersecurity through quizzes, reports, and real-time awareness training.
            </p>

            <asp:Button ID="btnLogin" runat="server" CssClass="btn" Text="Login" OnClick="btnLogin_Click" />
            <asp:Button ID="btnRegister" runat="server" CssClass="btn" Text="Register" OnClick="btnRegister_Click" />
        </div>

    </div>

</form>
</body>
</html>