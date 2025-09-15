package iuh.fit.tongquockhanh_tuan4.servlet;

import iuh.fit.tongquockhanh_tuan4.dao.ProductDAO;
import iuh.fit.tongquockhanh_tuan4.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/products")
public class ProductListServlet extends HttpServlet {
    private ProductDAO dao = new ProductDAO();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Product> products = dao.findAll();
        req.setAttribute("products", products);
        req.getRequestDispatcher("/danhsach.jsp").forward(req, resp);
    }
}
