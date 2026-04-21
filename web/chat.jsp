<%
String otherId = request.getParameter("id");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Chat</title>
    <style>
        body { font-family: Arial; background: #fdecec; }
        .chat-box {
            max-width: 600px;
            margin: 50px auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
        }
        input {
            width: 80%;
            padding: 10px;
        }
        button {
            padding: 10px;
            background: #a6163a;
            color: white;
            border: none;
        }
    </style>
</head>
<body>

<div class="chat-box">
    <h3>Chat</h3>

    <div id="messages">
        <p><b>You:</b> Hello!</p>
    </div>

    <input type="text" placeholder="Type message...">
    <button>Send</button>
</div>

</body>
</html>