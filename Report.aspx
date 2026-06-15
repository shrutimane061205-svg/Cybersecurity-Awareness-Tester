<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Report.aspx.cs" Inherits="Practice2registration.Report" %>

<!DOCTYPE html>
<html>
<head>
    <title>Your Quiz Report</title>

    <style>
        body{
            margin:0;
            font-family:'Segoe UI',sans-serif;
            background: linear-gradient(135deg,#1d2b64,#f8cdda);
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
        }

        .report-card{
            width:750px;
            max-width:95%;
            background:white;
            padding:35px;
            border-radius:18px;
            box-shadow:0 20px 45px rgba(0,0,0,0.35);
            animation:fadeIn 0.6s ease;
        }

        h2{
            text-align:center;
            margin-bottom:25px;
            color:#2c3e50;
        }

        .username{
            text-align:center;
            font-size:18px;
            margin-bottom:20px;
            color:#555;
        }

        table{
            width:100%;
            border-collapse:collapse;
            margin-top:10px;
        }

        th{
            background:#3498db;
            color:white;
            padding:12px;
            text-align:center;
        }

        td{
            padding:12px;
            text-align:center;
            border-bottom:1px solid #ddd;
        }

        tr:hover{
            background:#f2f9ff;
        }

        .no-data{
            text-align:center;
            font-size:18px;
            padding:20px;
            color:#888;
        }

        .btn{
            display:block;
            width:100%;
            margin-top:25px;
            padding:12px;
            border:none;
            border-radius:8px;
            background:#2ecc71;
            color:white;
            font-size:16px;
            cursor:pointer;
            transition:0.3s;
        }

        .btn:hover{
            background:#27ae60;
            transform:scale(1.02);
        }

        @keyframes fadeIn{
            from{opacity:0; transform:translateY(20px);}
            to{opacity:1; transform:translateY(0);}
        }
    </style>
</head>

<body>

<form runat="server">

<div class="report-card">

    <h2>Your Quiz Report</h2>

    <div class="username">
        Welcome, <asp:Label ID="lblUser" runat="server"></asp:Label>
    </div>

    <asp:GridView ID="gvReport" runat="server" AutoGenerateColumns="false" Width="100%">
        <Columns>
            <asp:BoundField DataField="Score" HeaderText="Score" />
            <asp:BoundField DataField="TotalQue" HeaderText="Total Questions" />
            <asp:BoundField DataField="DateAttempted" HeaderText="Attempt Date" 
                            DataFormatString="{0:dd MMM yyyy hh:mm tt}" />
        </Columns>
    </asp:GridView>

    <asp:Label ID="lblNoData" runat="server" CssClass="no-data"></asp:Label>


</div>

</form>
</body>
</html>
