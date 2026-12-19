package com.example.cart;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import javax.naming.InitialContext;
import javax.naming.NamingException;
import java.io.IOException;

@WebServlet("/cart")
public class ShoppingCartServlet extends HttpServlet {

    private ShoppingCartBean getCart(HttpSession session)
            throws NamingException {

        ShoppingCartBean cart =
                (ShoppingCartBean) session.getAttribute("shoppingCart");

        if (cart == null) {
            // The EJB reference is created once and retained in this
            // browser's HTTP session for subsequent requests.
            cart = (ShoppingCartBean) new InitialContext().lookup(
                "java:module/ShoppingCartBean!com.example.cart.ShoppingCartBean"
            );
            session.setAttribute("shoppingCart", cart);
        }

        return cart;
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {
        try {
            ShoppingCartBean cart = getCart(request.getSession());
            request.setAttribute("items", cart.getItems());
            request.getRequestDispatcher("/index.jsp")
                   .forward(request, response);
        } catch (NamingException e) {
            throw new ServletException("Could not find ShoppingCartBean", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        try {
            ShoppingCartBean cart = getCart(request.getSession());
            String action = request.getParameter("action");

            if ("clear".equals(action)) {
                cart.clearCart();
            } else if ("add".equals(action)) {
                cart.addItem(request.getParameter("item"));
            }

            response.sendRedirect(request.getContextPath() + "/cart");
        } catch (NamingException e) {
            throw new ServletException("Could not find ShoppingCartBean", e);
        }
    }
}
