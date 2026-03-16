package controller;

import dao.ProductDAO;
import dao.CategoriesDAO;
import model.Product;
import model.Categories;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "AdminProductServlet", urlPatterns = {"/admin/products"})
public class AdminProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) action = "list";

        ProductDAO productDAO = new ProductDAO();
        CategoriesDAO categoriesDAO = new CategoriesDAO();

        switch (action) {
            case "add":
                // Hiển thị form thêm sản phẩm
                request.setAttribute("categories", categoriesDAO.getAllCategories());
                request.getRequestDispatcher("/admin/add-product.jsp").forward(request, response);
                break;

            case "edit":
                // Hiển thị form sửa sản phẩm
                int editId = Integer.parseInt(request.getParameter("id"));
                Product product = productDAO.getProductById(editId);
                request.setAttribute("product", product);
                request.setAttribute("categories", categoriesDAO.getAllCategories());
                request.getRequestDispatcher("/admin/edit-product.jsp").forward(request, response);
                break;

            case "delete":
                // Xóa sản phẩm (soft delete)
                int deleteId = Integer.parseInt(request.getParameter("id"));
                productDAO.deleteProduct(deleteId);
                response.sendRedirect(request.getContextPath() + "/admin/products");
                break;

            default:
                // Danh sách sản phẩm
                List<Product> products = productDAO.getAllProductsAdmin();
                request.setAttribute("products", products);
                request.getRequestDispatcher("/admin/manage-products.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        ProductDAO productDAO = new ProductDAO();

        if ("add".equals(action)) {
            Product p = new Product();
            p.setProductName(request.getParameter("productName"));
            p.setPrice(new BigDecimal(request.getParameter("price")));
            p.setQuantity(Integer.parseInt(request.getParameter("quantity")));
            p.setDescription(request.getParameter("description"));
            p.setImage(request.getParameter("image"));
            p.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
            productDAO.addProduct(p);

        } else if ("edit".equals(action)) {
            Product p = new Product();
            p.setProductId(Integer.parseInt(request.getParameter("productId")));
            p.setProductName(request.getParameter("productName"));
            p.setPrice(new BigDecimal(request.getParameter("price")));
            p.setQuantity(Integer.parseInt(request.getParameter("quantity")));
            p.setDescription(request.getParameter("description"));
            p.setImage(request.getParameter("image"));
            p.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
            productDAO.updateProduct(p);
        }

        response.sendRedirect(request.getContextPath() + "/admin/products");
    }
}
