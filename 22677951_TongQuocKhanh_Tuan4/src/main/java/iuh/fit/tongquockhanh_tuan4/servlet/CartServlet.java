package iuh.fit.tongquockhanh_tuan4.servlet;

import iuh.fit.tongquockhanh_tuan4.dao.ProductDAO;
import iuh.fit.tongquockhanh_tuan4.model.Cart;
import iuh.fit.tongquockhanh_tuan4.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private ProductDAO productDAO = new ProductDAO();

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        if ("add".equals(action)) {
            String id = req.getParameter("id");
            int qty = Integer.parseInt(req.getParameter("qty") == null ? "1" : req.getParameter("qty"));
            Product p = productDAO.findById(id);
            if (p != null) {
                cart.add(p, qty);
            }
            resp.sendRedirect(req.getContextPath() + "/products");
        } else if ("remove".equals(action)) {
            String id = req.getParameter("id");
            cart.remove(id);
            resp.sendRedirect(req.getContextPath() + "/giohang.jsp");
        } else if ("update".equals(action)) {
            String id = req.getParameter("id");
            int qty = Integer.parseInt(req.getParameter("qty"));
            cart.update(id, qty);
            resp.sendRedirect(req.getContextPath() + "/giohang.jsp");
        } else {
            resp.sendRedirect(req.getContextPath() + "/products");
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/giohang.jsp").forward(req, resp);
    }
}
