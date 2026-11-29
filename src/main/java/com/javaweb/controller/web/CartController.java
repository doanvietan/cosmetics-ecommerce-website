package com.javaweb.controller.web;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.inject.Inject;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.gson.JsonObject;
import com.javaweb.dao.ICartDAO;
import com.javaweb.dao.IProductDAO;
import com.javaweb.dao.IProductInCartDAO;
import com.javaweb.dto.ProductInCartDTO;
import com.javaweb.model.ProductModel;

@WebServlet(urlPatterns = {"/cart"})
public class CartController extends HttpServlet{
	private static final long serialVersionUID = 1L;
	@Inject
	private IProductInCartDAO productInCartDAO;
	@Inject
	private ICartDAO cartDAO;
	@Inject
	private IProductDAO productDAO;

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String action = req.getParameter("action");
		HttpSession session = req.getSession();
		Integer userId = (Integer) session.getAttribute("userId");

		boolean isAjax = "XMLHttpRequest".equalsIgnoreCase(req.getHeader("X-Requested-With"))
				|| "true".equalsIgnoreCase(req.getParameter("ajax"));

		if (action != null) {
			if (userId == null) {
				if (isAjax) {
					resp.setContentType("application/json;charset=UTF-8");
					resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
					resp.getWriter().write("{\"success\":false,\"message\":\"Vui lòng đăng nhập!\"}");
					return;
				}
				resp.sendRedirect("login");
				return;
			}

			String productIdParam = req.getParameter("productId");
			if (productIdParam != null) {
				try {
					int productId = Integer.parseInt(productIdParam);
					if ("delete".equals(action)) {
						cartDAO.cartDelete(userId, productId);
						if (isAjax) {
							sendCartJson(resp, userId, productId, "delete");
							return;
						}
						resp.sendRedirect("cart");
						return;
					} else if ("inc".equals(action)) {
						ProductModel prod = productDAO.productFindById(productId);
						int productQuantity = prod != null ? prod.getProductQuantity() : 999;
						cartDAO.cartUpdateQuantity(userId, productId, 1, productQuantity);
						if (isAjax) {
							sendCartJson(resp, userId, productId, "inc");
							return;
						}
						resp.sendRedirect("cart");
						return;
					} else if ("dec".equals(action)) {
						ProductModel prod = productDAO.productFindById(productId);
						int productQuantity = prod != null ? prod.getProductQuantity() : 999;
						cartDAO.cartUpdateQuantity(userId, productId, -1, productQuantity);
						if (isAjax) {
							sendCartJson(resp, userId, productId, "dec");
							return;
						}
						resp.sendRedirect("cart");
						return;
					}
				} catch (NumberFormatException e) {
					if (isAjax) {
						resp.setContentType("application/json;charset=UTF-8");
						resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
						resp.getWriter().write("{\"success\":false,\"message\":\"Mã sản phẩm không hợp lệ\"}");
						return;
					}
					resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid product ID");
					return;
				}
			} else {
				if (isAjax) {
					resp.setContentType("application/json;charset=UTF-8");
					resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
					resp.getWriter().write("{\"success\":false,\"message\":\"Thiếu mã sản phẩm\"}");
					return;
				}
				resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing product ID");
				return;
			}
		}
		cartView(req, resp);
	}

	private void sendCartJson(HttpServletResponse resp, int userId, int targetProductId, String action) throws IOException {
		resp.setContentType("application/json;charset=UTF-8");
		List<ProductInCartDTO> items = productInCartDAO.getProductsInCart(userId);
		if (items != null) {
			items.removeIf(item -> {
				if (item.getCartQuantity() <= 0) {
					cartDAO.cartDelete(userId, item.getProduct().getProductId());
					return true;
				}
				return false;
			});
		} else {
			items = new ArrayList<>();
		}

		long totalAmount = 0;
		int totalItems = 0;
		int itemQuantity = 0;
		long itemSubtotal = 0;
		boolean itemExists = false;

		for (ProductInCartDTO item : items) {
			long sub = (long) item.getProduct().getProductPrice() * item.getCartQuantity();
			totalAmount += sub;
			totalItems += item.getCartQuantity();
			if (item.getProduct().getProductId() == targetProductId) {
				itemQuantity = item.getCartQuantity();
				itemSubtotal = sub;
				itemExists = true;
			}
		}

		boolean isDeleted = !itemExists || "delete".equals(action);

		JsonObject json = new JsonObject();
		json.addProperty("success", true);
		json.addProperty("action", action);
		json.addProperty("productId", targetProductId);
		json.addProperty("isDeleted", isDeleted);
		json.addProperty("quantity", itemQuantity);
		json.addProperty("subtotal", itemSubtotal);
		json.addProperty("totalAmount", totalAmount);
		json.addProperty("totalItems", totalItems);
		json.addProperty("cartSize", items.size());
		json.addProperty("isEmpty", items.isEmpty());

		resp.getWriter().write(json.toString());
	}

	@Override	
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}

	private void cartView(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		Integer userId = (Integer) session.getAttribute("userId");

		if (userId != null) {
			req.setAttribute("ProductInCart", productInCartDAO.getProductsInCart(userId));
			req.getRequestDispatcher("/views/web/cart.jsp").forward(req, resp);
		} else {
			req.setAttribute("errorMessage", "Tên đăng nhập hoặc mật khẩu không đúng!");
			req.getRequestDispatcher("/views/web/login.jsp").forward(req, resp);
		}
	}
}
