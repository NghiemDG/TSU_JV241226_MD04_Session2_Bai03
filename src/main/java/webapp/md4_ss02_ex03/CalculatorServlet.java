package webapp.md4_ss02_ex03;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(name = "calculator", value = "/calculator")
public class CalculatorServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        boolean errorFlag;
        String error = "";
        float result = 0;

        try {
            float num1 = Float.parseFloat(req.getParameter("num1"));
            float num2 = Float.parseFloat(req.getParameter("num2"));
            String operator = req.getParameter("ope");

            errorFlag = false;
            switch (operator) {
                case "add":
                    result = num1 + num2;
                    break;
                case "subtract":
                    result = num1 - num2;
                    break;
                case "multiply":
                    result = num1 * num2;
                    break;
                case "divide":
                    if (num2 == 0) {
                        error = "You don’t divide for 0";
                        errorFlag = true;

                    } else {
                        result = num1 / num2;
                    }
                    break;
            }
        } catch (NumberFormatException e) {
            errorFlag = true;
        }
        if (errorFlag) {
            req.setAttribute("error", error);
            req.getRequestDispatcher("index.jsp").forward(req, resp);
        } else {
            req.setAttribute("result", result);
            req.getRequestDispatcher("result.jsp").forward(req, resp);

        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

    }
}
