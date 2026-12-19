package com.example.ejb;

import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * A web client that invokes the EJB and displays the result in a browser.
 */
@WebServlet("/calculator")
public class CalculatorServlet extends HttpServlet {

    @EJB
    private CalculatorBean calculator;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response) throws IOException {
        int result = calculator.add(10, 20);

        response.setContentType("text/plain; charset=UTF-8");
        response.getWriter().println("Result = " + result);
    }
}
