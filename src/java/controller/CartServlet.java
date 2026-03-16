package controller;

import dao.ProductDAO;
import model.Product;
import model.CartItem;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "CartServlet", urlPatterns = {"/cart"})
public class CartServlet extends HttpServlet {

    /**
     * GET: Hiển thị giỏ hàng
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }

    /**
     * POST: Thêm / Xóa / Cập nhật giỏ hàng
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String action = request.getParameter("action");

        // Lấy giỏ hàng từ session (nếu chưa có thì tạo mới)
        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new HashMap<>();
        }

        switch (action) {
            case "add": {
                // Thêm sản phẩm vào giỏ
                int productId = Integer.parseInt(request.getParameter("productId"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));

                if (cart.containsKey(productId)) {
                    // Đã có trong giỏ → tăng số lượng
                    CartItem item = cart.get(productId);
                    item.setQuantity(item.getQuantity() + quantity);
                } else {
                    // Chưa có → lấy product từ DB rồi thêm vào
                    ProductDAO productDAO = new ProductDAO();
                    Product product = productDAO.getProductById(productId);
                    if (product != null) {
                        cart.put(productId, new CartItem(product, quantity));
                    }
                }
                break;
            }
            case "update": {
                // Cập nhật số lượng
                int productId = Integer.parseInt(request.getParameter("productId"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));
                if (quantity <= 0) {
                    cart.remove(productId);
                } else {
                    CartItem item = cart.get(productId);
                    if (item != null) {
                        item.setQuantity(quantity);
                    }
                }
                break;
            }
            case "remove": {
                // Xóa sản phẩm khỏi giỏ
                int productId = Integer.parseInt(request.getParameter("productId"));
                cart.remove(productId);
                break;
            }
            case "clear": {
                // Xóa toàn bộ giỏ hàng
                cart.clear();
                break;
            }
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart");
    }
}
