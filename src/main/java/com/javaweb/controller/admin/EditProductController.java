package com.javaweb.controller.admin;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.javaweb.dao.ICategoryDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.model.CategoryModel;
import com.javaweb.model.ProductModel;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2, // 2MB
    maxFileSize = 1024 * 1024 * 10,      // 10MB
    maxRequestSize = 1024 * 1024 * 50    // 50MB
)
@WebServlet(urlPatterns = { "/admin-edit-product" })
public class EditProductController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Inject
    private IProductDAO productDAO;

    @Inject
    private ICategoryDAO categoryDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String productIdStr = req.getParameter("productId");

        if ("delete".equalsIgnoreCase(action) && productIdStr != null) {
            try {
                int productId = Integer.parseInt(productIdStr.trim());
                productDAO.productDelete(productId);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
            resp.sendRedirect("admin-product");
            return;
        }

        List<CategoryModel> categories = categoryDAO.findAllCategory();
        req.setAttribute("categories", categories);

        if ("edit".equalsIgnoreCase(action) && productIdStr != null) {
            try {
                int productId = Integer.parseInt(productIdStr.trim());
                ProductModel product = productDAO.productFindById(productId);
                req.setAttribute("product", product);
                req.setAttribute("productId", productId);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        req.getRequestDispatcher("/views/admin/editproduct.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String productIdStr = req.getParameter("productId");
        String name = req.getParameter("productName");
        String description = req.getParameter("productDescription");
        String priceParam = req.getParameter("productPrice");
        String quantityParam = req.getParameter("productQuantity");
        String categoryIdParam = req.getParameter("categoryId");
        String brand = req.getParameter("productBrand");
        String origin = req.getParameter("productOrigin");
        String discountParam = req.getParameter("discountPercent");
        String existingImage = req.getParameter("existingImage");

        if (name == null || name.trim().isEmpty() || priceParam == null || priceParam.trim().isEmpty()) {
            req.setAttribute("error", "Vui lòng nhập đầy đủ tên và giá sản phẩm!");
            req.setAttribute("categories", categoryDAO.findAllCategory());
            req.getRequestDispatcher("/views/admin/editproduct.jsp").forward(req, resp);
            return;
        }

        int price = 0;
        int quantity = 0;
        int categoryId = 1;
        int discountPercent = 0;
        int productId = 0;

        try {
            if (priceParam != null && !priceParam.trim().isEmpty()) price = Integer.parseInt(priceParam.trim());
            if (quantityParam != null && !quantityParam.trim().isEmpty()) quantity = Integer.parseInt(quantityParam.trim());
            if (categoryIdParam != null && !categoryIdParam.trim().isEmpty()) categoryId = Integer.parseInt(categoryIdParam.trim());
            if (discountParam != null && !discountParam.trim().isEmpty()) discountPercent = Integer.parseInt(discountParam.trim());
            if (productIdStr != null && !productIdStr.trim().isEmpty()) productId = Integer.parseInt(productIdStr.trim());
        } catch (NumberFormatException e) {
            e.printStackTrace();
        }

        // Xử lý upload ảnh
        String imageFileName = (existingImage != null && !existingImage.trim().isEmpty()) ? existingImage.trim() : "default.jpg";
        try {
            Part filePart = req.getPart("productImage");
            if (filePart != null && filePart.getSize() > 0) {
                String submittedFileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                if (submittedFileName != null && !submittedFileName.trim().isEmpty()) {
                    imageFileName = submittedFileName;
                    String uploadPath = getServletContext().getRealPath("template/web/images/products");
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdirs();
                    filePart.write(uploadPath + File.separator + imageFileName);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        ProductModel product = new ProductModel();
        product.setProductName(name);
        product.setProductDescription(description);
        product.setProductPrice(price);
        product.setProductQuantity(quantity);
        product.setProductImage(imageFileName);
        product.setCategoryId(categoryId);
        product.setProductBrand(brand);
        product.setProductOrigin(origin);
        product.setDiscountPercent(discountPercent);
        product.setActive(true);

        if (productId > 0) {
            product.setProductId(productId);
            // Giữ số lượng đã bán cũ
            ProductModel oldProduct = productDAO.productFindById(productId);
            if (oldProduct != null) {
                product.setProductSoldQuantity(oldProduct.getProductSoldQuantity());
            }
            productDAO.productUpdate(product);
        } else {
            productDAO.productInsert(product);
        }

        resp.sendRedirect("admin-product");
    }
}
