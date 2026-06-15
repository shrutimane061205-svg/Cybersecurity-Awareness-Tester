<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Result.aspx.cs" Inherits="Practice2registration.Result" %>
<!DOCTYPE html>
<html>
<head runat="server">
    <title>Your Result</title>

    <style>
        body {
            font-family: Arial;
            background: linear-gradient(135deg,#4facfe,#00f2fe);
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
        }

        .result-card {
            background:white;
            padding:40px;
            width:420px;
            border-radius:18px;
            text-align:center;
            box-shadow:0 12px 35px rgba(0,0,0,0.3);
            animation: pop 0.6s ease;
        }

        @keyframes pop{
            from{transform:scale(0.8);opacity:0}
            to{transform:scale(1);opacity:1}
        }

        h1{
            color:#2c3e50;
            margin-bottom:10px;
        }

        .score{
            font-size:48px;
            font-weight:bold;
            color:#27ae60;
            margin:20px 0;
        }

        .msg{
            font-size:18px;
            color:#555;
            margin-bottom:25px;
        }

        .btn{
            background:#27ae60;
            color:white;
            border:none;
            padding:12px 25px;
            font-size:16px;
            border-radius:8px;
            cursor:pointer;
        }

        .btn:hover{
            background:#1e8449;
        }
    </style>
</head>

<body>
<form runat="server">

    <div class="result-card">
        <h1>🎉 Quiz Completed!</h1>

        <div class="score">
            <asp:Label ID="lblScore" runat="server"></asp:Label>
        </div>

        <div class="msg">
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </div>

        <asp:Button ID="btnReport" runat="server" Text="View Report" CssClass="btn"
            PostBackUrl="~/Report.aspx" />

    </div>

</form>
</body>
</html>

