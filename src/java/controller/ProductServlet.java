package controller;

import dao.ProductDAO;
import dao.CategoriesDAO;
import model.Product;
import model.Categories;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "ProductServlet", urlPatterns = {"/products"})
public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ProductDAO productDAO = new ProductDAO();
        CategoriesDAO categoriesDAO = new CategoriesDAO();

        // Lấy tất cả danh mục (để hiện bộ lọc)
        List<Categories> categories = categoriesDAO.getAllCategories();
        request.setAttribute("categories", categories);

        // Kiểm tra có lọc theo danh mục không
        String categoryIdStr = request.getParameter("categoryId");
        // Kiểm tra có tìm kiếm không
        String keyword = request.getParameter("keyword");

        List<Product> products;

        if (keyword != null && !keyword.trim().isEmpty()) {
            // Tìm kiếm theo từ khóa
            products = productDAO.searchProducts(keyword.trim());
            request.setAttribute("keyword", keyword);
        } else if (categoryIdStr != null && !categoryIdStr.isEmpty()) {
            // Lọc theo danh mục
            int categoryId = Integer.parseInt(categoryIdStr);
            products = productDAO.getProductsByCategory(categoryId);
            request.setAttribute("selectedCategoryId", categoryId);
        } else {
            // Lấy tất cả sản phẩm
            products = productDAO.getAllProducts();
        }

        request.setAttribute("products", products);
        request.getRequestDispatcher("product-list.jsp").forward(request, response);
    }
}
