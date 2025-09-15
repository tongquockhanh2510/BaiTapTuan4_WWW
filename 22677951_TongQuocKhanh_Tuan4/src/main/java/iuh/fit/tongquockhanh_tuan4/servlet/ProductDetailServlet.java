package iuh.fit.tongquockhanh_tuan4.servlet;

import iuh.fit.tongquockhanh_tuan4.dao.ProductDAO;
import iuh.fit.tongquockhanh_tuan4.model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/product")
public class ProductDetailServlet extends HttpServlet {
    private ProductDAO dao = new ProductDAO();

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String id = req.getParameter("id");
        Product p = dao.findById(id);
        req.setAttribute("product", p);
        req.getRequestDispatcher("/chitietsach.jsp").forward(req, resp);
    }
}
