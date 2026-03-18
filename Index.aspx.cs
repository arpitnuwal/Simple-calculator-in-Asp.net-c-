using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Index : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblResult.Text = "—"; // Default value
        }
    }

    // ===============================
    // 🔹 INPUT VALIDATION METHOD
    // ===============================
    private bool TryGetInputs(out double num1, out double num2)
    {
        num1 = 0;
        num2 = 0;

        // Check empty fields
        if (string.IsNullOrWhiteSpace(txtNum1.Text) || string.IsNullOrWhiteSpace(txtNum2.Text))
        {
            ShowError("⚠ Please enter both numbers.");
            return false;
        }

        // Convert Number 1
        if (!double.TryParse(txtNum1.Text.Trim(), out num1))
        {
            ShowError("⚠ Invalid input in Number 1.");
            return false;
        }

        // Convert Number 2
        if (!double.TryParse(txtNum2.Text.Trim(), out num2))
        {
            ShowError("⚠ Invalid input in Number 2.");
            return false;
        }

        return true;
    }

    // ===============================
    // 🔹 SHOW ERROR
    // ===============================
    private void ShowError(string message)
    {
        lblResult.Text = message;
    }

    // ===============================
    // 🔹 SHOW RESULT
    // ===============================
    private void ShowResult(double result, string expression)
    {
        string formatted = result.ToString("G10");
        lblResult.Text = expression + " = " + formatted;
    }

    // ===============================
    // 🔹 ADDITION
    // ===============================
    protected void btnAdd_Click(object sender, EventArgs e)
    {
        double a, b;
        if (!TryGetInputs(out a, out b))
            return;

        ShowResult(a + b, a + " + " + b);
    }

    // ===============================
    // 🔹 SUBTRACTION
    // ===============================
    protected void btnSubtract_Click(object sender, EventArgs e)
    {
        double a, b;
        if (!TryGetInputs(out a, out b))
            return;

        ShowResult(a - b, a + " - " + b);
    }

    // ===============================
    // 🔹 MULTIPLICATION
    // ===============================
    protected void btnMultiply_Click(object sender, EventArgs e)
    {
        double a, b;
        if (!TryGetInputs(out a, out b))
            return;

        ShowResult(a * b, a + " * " + b);
    }

    // ===============================
    // 🔹 DIVISION
    // ===============================
    protected void btnDivide_Click(object sender, EventArgs e)
    {
        double a, b;
        if (!TryGetInputs(out a, out b))
            return;

        if (b == 0)
        {
            ShowError("⚠ Cannot divide by zero.");
            return;
        }

        ShowResult(a / b, a + " / " + b);
    }
}