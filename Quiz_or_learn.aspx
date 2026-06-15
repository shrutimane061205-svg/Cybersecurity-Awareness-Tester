<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Quiz_or_learn.aspx.cs" Inherits="Practice2registration.Quiz_or_learn" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cybersecurity Learning Portal</title>

    <style>
        body {
            margin:0;
            font-family: 'Segoe UI', sans-serif;
            height:100vh;
            display:flex;
            justify-content:center;
            align-items:center;
            background:
                linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
                url('https://images.unsplash.com/photo-1510511233900-1982d92bd835');
            background-size:cover;
            background-position:center;
        }

        .card {
            width:420px;
            background:white;
            padding:40px;
            border-radius:18px;
            text-align:center;
            box-shadow:0 15px 40px rgba(0,0,0,0.4);
            animation: fadeIn 0.7s ease;
        }

        h1 {
            margin-bottom:25px;
            color:#2c3e50;
        }

        .btn {
            width:100%;
            padding:14px;
            margin-top:15px;
            border:none;
            border-radius:10px;
            font-size:16px;
            cursor:pointer;
            transition:0.3s;
        }

        .quiz-btn {
            background:#3498db;
            color:white;
        }
        .quiz-btn:hover {
            background:#217dbb;
            transform:scale(1.03);
        }

        .learn-btn {
            background:#2ecc71;
            color:white;
        }
        .learn-btn:hover {
            background:#27ae60;
            transform:scale(1.03);
        }

        select {
            width:100%;
            padding:12px;
            margin-top:18px;
            border-radius:8px;
            border:1px solid #ccc;
            font-size:15px;
            display:none;
        }

        @keyframes fadeIn {
            from {opacity:0; transform:translateY(20px);}
            to {opacity:1; transform:translateY(0);}
        }
    </style>
</head>

<body>

<div class="card">
    <h1>Cybersecurity Portal</h1>

    <button class="btn quiz-btn" onclick="goQuiz()">Take Quiz</button>

    <button class="btn learn-btn" onclick="showTopics()">Learn First</button>

    <select id="topics" onchange="openVideo(this.value)">
        <option value="">Select Topic</option>
        <option value="https://www.youtube.com/watch?v=3Kq1MIfTWCE">What is Cybersecurity</option>
        <option value="https://www.youtube.com/watch?v=ZxAwQB8TZsM">Phishing Attack</option>
        <option value="https://www.youtube.com/watch?v=0u4n5jF0nXg">Malware Explained</option>
        <option value="https://www.youtube.com/watch?v=sQzjR0f7kWk">Password Security</option>
        <option value="https://www.youtube.com/watch?v=7U-RbOKanYs">Ransomware</option>
        <option value="https://www.youtube.com/watch?v=2Ra1CCG8Guo">Safe Internet Usage</option>
    </select>
</div>

<script>
    function goQuiz() {
        window.location.href = "Quiz1.aspx";  
    }

    function showTopics() {
        document.getElementById("topics").style.display="block";
    }

    function openVideo(link) {
        if(link!="") {
            window.open(link, "_blank");
        }
    }
</script>

</body>
</html>
