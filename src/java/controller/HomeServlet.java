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

@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Lấy danh mục
        CategoriesDAO categoriesDAO = new CategoriesDAO();
        List<Categories> categories = categoriesDAO.getAllCategories();
        request.setAttribute("categories", categories);

        // Lấy sản phẩm mới nhất (hiện tất cả, sau này có thể giới hạn)
        ProductDAO productDAO = new ProductDAO();
        List<Product> newProducts = productDAO.getAllProducts();
        request.setAttribute("newProducts", newProducts);

        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
