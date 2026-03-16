package controller;

import dao.ProductDAO;
import dao.CategoriesDAO;
import model.Product;
import model.Categories;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "ProductDetailServlet", urlPatterns = {"/product-detail"})
public class ProductDetailServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String productIdStr = request.getParameter("id");

        if (productIdStr == null || productIdStr.isEmpty()) {
            response.sendRedirect("products");
            return;
        }

        int productId = Integer.parseInt(productIdStr);
        ProductDAO productDAO = new ProductDAO();
        Product product = productDAO.getProductById(productId);

        if (product == null) {
            response.sendRedirect("products");
            return;
        }

        // Lấy tên danh mục
        CategoriesDAO categoriesDAO = new CategoriesDAO();
        Categories category = categoriesDAO.getCategoryById(product.getCategoryId());

        request.setAttribute("product", product);
        request.setAttribute("category", category);
        request.getRequestDispatcher("product-detail.jsp").forward(request, response);
    }
}
