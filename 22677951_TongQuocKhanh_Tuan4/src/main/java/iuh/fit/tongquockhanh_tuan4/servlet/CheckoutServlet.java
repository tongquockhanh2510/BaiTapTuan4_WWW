package iuh.fit.tongquockhanh_tuan4.servlet;

import iuh.fit.tongquockhanh_tuan4.model.Cart;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/thanhtoan.jsp").forward(req, resp);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String fullname = req.getParameter("fullname");
        String address = req.getParameter("address");
        HttpSession session = req.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        // TODO: Lưu đơn hàng và order_items vào DB (OrderDAO)
        // Ở đây tạm clear cart và hiển thị thông báo
        if (cart != null) session.removeAttribute("cart");
        req.setAttribute("message", "Thanh toán thành công. Cảm ơn " + fullname);
        req.getRequestDispatcher("/products").forward(req, resp);
    }
}