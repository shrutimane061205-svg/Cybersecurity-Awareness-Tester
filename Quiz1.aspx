<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Quiz1.aspx.cs" Inherits="Practice2registration.Quiz1" %>

<!DOCTYPE html>
<html>
<head>
    <title>Cybersecurity Quiz</title>
   <style>

    body {
        margin: 0;
        font-family: Arial, sans-serif;

        background: url('background.jpeg') no-repeat center center/cover;

        /* center everything */
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        position: relative;
    }

    body::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;

        backdrop-filter: blur(6px);
        background: rgba(0,0,0,0.35);
        z-index: 0;
    }

    .quiz-box {
        width: 450px;
        max-width: 90%;
        background: rgba(255,255,255,0.95);

        padding: 35px;
        border-radius: 15px;

        box-shadow: 0 20px 45px rgba(0,0,0,0.35);
        position: relative;
        z-index: 1;
        animation: fadeIn 0.6s ease;
    }

    .question {
        font-size: 19px;
        font-weight: bold;
        margin-bottom: 18px;
    }

    li {
        list-style: none;
        margin-bottom: 12px;
        font-size: 16px;
    }

    input[type="radio"] {
        margin-right: 8px;
    }

    button {
        width: 100%;
        padding: 12px;
        background: linear-gradient(45deg,#1abc9c,#16a085);
        color: white;
        border: none;
        font-size: 17px;
        margin-top: 18px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        transform: scale(1.03);
        box-shadow: 0 8px 18px rgba(0,0,0,0.3);
    }

    @keyframes fadeIn {
        from { opacity:0; transform: translateY(30px);}
        to { opacity:1; transform: translateY(0);}
    }

</style>

</head>
<body>

<form runat="server">

    <div class="quiz-box">
        <h2 align="center">Cybersecurity Quiz</h2>

        <div id="question" class="question"></div>
        <ul id="options"></ul>

        <button type="button" onclick="nextQuestion()">Next</button>

        <asp:HiddenField ID="hfScore" runat="server" />
        <asp:Button ID="btnSubmit" runat="server" Text="Submit Quiz"
            OnClick="btnSubmit_Click" Style="display:none;" />
    </div>

</form>

<script>
    const quiz = [
        { q: "1. What is phishing?", o: ["Virus", "Fake email", "Firewall", "VPN"], a: 1 },
        { q: "2. Which one is the strong password?", o: ["123", "abc", "Qw!9Lp@", "pass"], a: 2 },
        { q: "3. What is malware?", o: ["Hardware", "Virus", "Software", "OS"], a: 1 },
        { q: "4. What is firewall is used for?", o: ["Speed", "Protection", "Storage", "Email"], a: 1 },
        { q: "5. What is Ransomware?", o: ["Backup", "Locks data", "Firewall", "VPN"], a: 1 },
        { q: "6. What is safest on public WiFi?", o: ["Banking", "VPN", "Sharing", "None"], a: 1 },
        { q: "7. What does 2FA means?", o: ["Two passwords", "Two checks", "Two users", "Two PCs"], a: 1 },
        { q: "8. What is a Social engineering attack?", o: ["Phishing", "Firewall", "VPN", "Patch"], a: 0 },
        { q: "9. What does Encryption do?", o: ["Delete", "Hide", "Secure data", "Copy"], a: 2 },
        { q: "10. What should you do with suspicious mail?", o: ["Reply", "Click", "Report/Delete", "Forward"], a: 2 }
    ];

    let i = 0, score = 0;

    function load() {
        document.getElementById("question").innerText = quiz[i].q;
        let html = "";
        quiz[i].o.forEach((x, idx) => {
            html += `<li><input type="radio" name="opt" value="${idx}"> ${x}</li>`;
        });
        document.getElementById("options").innerHTML = html;
    }

    function nextQuestion() {
        let sel = document.querySelector('input[name="opt"]:checked');
        if (!sel) { alert("Select an option"); return; }

        if (parseInt(sel.value) === quiz[i].a) score++;

        i++;
        if (i < quiz.length) load();
        else {
            document.getElementById("<%=hfScore.ClientID%>").value = score;
            document.getElementById("<%=btnSubmit.ClientID%>").click();
        }
    }

    load();
</script>

</body>
</html>
