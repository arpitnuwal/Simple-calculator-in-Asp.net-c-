<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="Index" %>

<!DOCTYPE html>
<html>
<head id="Head1" runat="server">
    <title>Modern Calculator</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <!-- Custom CSS -->
    <style>
        body {
            background: linear-gradient(135deg, #667eea, #764ba2);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .calculator-card {
            width: 350px;
            border-radius: 20px;
            padding: 25px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            box-shadow: 0 8px 32px rgba(0,0,0,0.3);
            color: white;
            text-align: center;
        }

        .form-control {
            border-radius: 10px;
            text-align: center;
            font-size: 18px;
        }

        .btn-custom {
            width: 70px;
            height: 50px;
            border-radius: 12px;
            font-size: 18px;
            font-weight: bold;
            transition: 0.3s;
        }

        .btn-custom:hover {
            transform: scale(1.1);
        }

        .result-box {
            margin-top: 15px;
            font-size: 20px;
            font-weight: bold;
            background: rgba(0,0,0,0.3);
            padding: 10px;
            border-radius: 10px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="calculator-card">
            <h2 class="mb-3">🧮 Calculator</h2>

            <!-- Input Fields -->
            <asp:TextBox ID="txtNum1" runat="server" CssClass="form-control mb-2" placeholder="Enter First Number"></asp:TextBox>
            <asp:TextBox ID="txtNum2" runat="server" CssClass="form-control mb-3" placeholder="Enter Second Number"></asp:TextBox>

            <!-- Buttons -->
            <div class="d-flex justify-content-center flex-wrap">
                <asp:Button ID="btnAdd" runat="server" Text="+" CssClass="btn btn-success btn-custom m-1" OnClick="btnAdd_Click" />
                <asp:Button ID="btnSubtract" runat="server" Text="-" CssClass="btn btn-warning btn-custom m-1" OnClick="btnSubtract_Click" />
                <asp:Button ID="btnMultiply" runat="server" Text="×" CssClass="btn btn-primary btn-custom m-1" OnClick="btnMultiply_Click" />
                <asp:Button ID="btnDivide" runat="server" Text="÷" CssClass="btn btn-danger btn-custom m-1" OnClick="btnDivide_Click" />
            </div>

            <!-- Result -->
            <div class="result-box">
                Result: <asp:Label ID="lblResult" runat="server" Text="—"></asp:Label>
            </div>
        </div>

    </form>
</body>
</html>