package com.javaweb.controller.admin;

import java.io.File;
import java.io.IOException;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.javaweb.dao.ICategoryDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.model.CategoryModel;
import com.javaweb.model.ProductModel;
import com.javaweb.service.ai.RagRetrievalService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class EditProductController {

    @Autowired
    private IProductDAO productDAO;

    @Autowired
    private ICategoryDAO categoryDAO;

    @Autowired
    private RagRetrievalService ragRetrievalService;

    @GetMapping({"/admin-edit-product", "/admin-editproduct"})
    public String showEditProduct(@RequestParam(value = "action", required = false) String action,
                                  @RequestParam(value = "productId", required = false) Integer productId,
                                  Model model) {
        if ("delete".equalsIgnoreCase(action) && productId != null) {
            try {
                productDAO.productDelete(productId);
                ragRetrievalService.invalidateIndex();
            } catch (Exception e) {
                e.printStackTrace();
            }
            return "redirect:/admin-product";
        }

        List<CategoryModel> categories = categoryDAO.findAllCategory();
        model.addAttribute("categories", categories);

        if ("edit".equalsIgnoreCase(action) && productId != null) {
            ProductModel product = productDAO.productFindById(productId);
            model.addAttribute("product", product);
            model.addAttribute("productId", productId);
        }

        return "admin/editproduct";
    }

    @PostMapping({"/admin-edit-product", "/admin-editproduct"})
    public String saveProduct(@RequestParam(value = "productId", required = false) Integer productId,
                              @RequestParam("productName") String name,
                              @RequestParam(value = "productDescription", required = false) String description,
                              @RequestParam("productPrice") int price,
                              @RequestParam(value = "productQuantity", defaultValue = "0") int quantity,
                              @RequestParam(value = "categoryId", defaultValue = "1") int categoryId,
                              @RequestParam(value = "productBrand", required = false) String brand,
                              @RequestParam(value = "productOrigin", required = false) String origin,
                              @RequestParam(value = "discountPercent", defaultValue = "0") int discountPercent,
                              @RequestParam(value = "existingImage", required = false) String existingImage,
                              @RequestParam(value = "productImage", required = false) MultipartFile filePart,
                              HttpServletRequest req,
                              Model model) {

        if (name == null || name.trim().isEmpty() || price <= 0) {
            model.addAttribute("error", "Vui lòng nhập đầy đủ tên và giá sản phẩm!");
            model.addAttribute("categories", categoryDAO.findAllCategory());
            return "admin/editproduct";
        }

        String imageFileName = (existingImage != null && !existingImage.trim().isEmpty()) ? existingImage.trim() : "default.jpg";
        if (filePart != null && !filePart.isEmpty()) {
            String submittedFileName = filePart.getOriginalFilename();
            if (submittedFileName != null && !submittedFileName.trim().isEmpty()) {
                imageFileName = submittedFileName;
                try {
                    String uploadPath = req.getServletContext().getRealPath("template/web/images/products");
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdirs();
                    filePart.transferTo(new File(uploadDir, imageFileName));
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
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

        if (productId != null && productId > 0) {
            product.setProductId(productId);
            ProductModel oldProduct = productDAO.productFindById(productId);
            if (oldProduct != null) {
                product.setProductSoldQuantity(oldProduct.getProductSoldQuantity());
            }
            productDAO.productUpdate(product);
        } else {
            productDAO.productInsert(product);
        }
        ragRetrievalService.invalidateIndex();

        return "redirect:/admin-product";
    }
}
