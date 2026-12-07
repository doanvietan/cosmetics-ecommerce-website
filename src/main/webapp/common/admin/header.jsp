<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.title != null ? param.title : 'TheFace Admin'}</title>

    <!-- FontAwesome 6 / 5 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

    <!-- Bootstrap 5 & Admin Style -->
    <link href="${pageContext.request.contextPath}/template/admin/css/styles.css" rel="stylesheet" />

    <!-- Google Fonts: Inter / Roboto -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: #f4f6f9;
            color: #333;
        }

        #sidebar-wrapper {
            width: 260px;
            min-height: 100vh;
            background: #1e1e2d;
            color: #a2a3b7;
            transition: all 0.3s ease;
        }

        .sidebar-brand {
            padding: 24px 20px;
            display: flex;
            align-items: center;
            gap: 12px;
            background: #1b1b28;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .sidebar-brand h4 {
            font-weight: 800;
            margin: 0;
            font-size: 19px;
            color: #fff;
            letter-spacing: 0.5px;
        }

        .sidebar-brand span {
            color: #e91e63;
        }

        .sidebar-menu {
            padding: 15px 10px;
        }

        .sidebar-label {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: #565674;
            padding: 12px 14px 6px;
        }

        .sidebar-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 16px;
            color: #a2a3b7;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 4px;
            transition: all 0.2s ease;
        }

        .sidebar-link i {
            font-size: 17px;
            width: 22px;
            text-align: center;
            color: #636674;
            transition: color 0.2s ease;
        }

        .sidebar-link:hover {
            color: #fff;
            background: rgba(255, 255, 255, 0.06);
        }

        .sidebar-link:hover i {
            color: #e91e63;
        }

        .sidebar-link.active {
            color: #fff;
            background: linear-gradient(135deg, #e91e63, #ff4081);
            font-weight: 600;
            box-shadow: 0 4px 12px rgba(233, 30, 99, 0.35);
        }

        .sidebar-link.active i {
            color: #fff;
        }

        /* Main Content */
        #page-content-wrapper {
            flex: 1;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: #f8f9fa;
        }

        .admin-navbar {
            background: #fff;
            padding: 14px 28px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.03);
            border-bottom: 1px solid #ebebeb;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .admin-page-content {
            padding: 28px;
            flex: 1;
        }

        /* Stat cards */
        .stat-card {
            background: #fff;
            border-radius: 14px;
            padding: 22px;
            border: 1px solid #eaeaea;
            box-shadow: 0 4px 12px rgba(0,0,0,0.02);
            transition: transform 0.2s, box-shadow 0.2s;
            position: relative;
            overflow: hidden;
        }

        .stat-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.06);
        }

        .stat-card .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
        }

        /* Modern Table */
        .admin-card {
            background: #fff;
            border-radius: 14px;
            border: 1px solid #eaeaea;
            box-shadow: 0 4px 12px rgba(0,0,0,0.02);
            overflow: hidden;
            margin-bottom: 25px;
        }

        .admin-card-header {
            padding: 18px 24px;
            border-bottom: 1px solid #f0f0f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: #fff;
        }

        .admin-table th {
            font-size: 12.5px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 700;
            color: #6c757d;
            background: #fbfbfb;
            border-bottom: 1px solid #eee;
            padding: 14px 18px;
            vertical-align: middle;
        }

        .admin-table td {
            padding: 14px 18px;
            vertical-align: middle;
            color: #444;
            border-bottom: 1px solid #f2f2f2;
            font-size: 14px;
        }

        .admin-table tbody tr:hover {
            background-color: #fafbfc;
        }

        /* Custom Badges */
        .badge-status {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            display: inline-block;
        }
    </style>
</head>
<body>
    <div class="d-flex" id="wrapper">
        <!-- Sidebar -->
        <div id="sidebar-wrapper">
            <div class="sidebar-brand">
                <div style="width: 38px; height: 38px; border-radius: 10px; background: linear-gradient(135deg, #e91e63, #ff4081); display: flex; align-items: center; justify-content: center; color: #fff; font-size: 18px;">
                    <i class="fa fa-sparkles"></i>
                </div>
                <div>
                    <h4>TheFace<span>.</span></h4>
                    <small style="color: #6c757d; font-size: 11px; text-transform: uppercase; font-weight: 700;">Quản trị hệ thống</small>
                </div>
            </div>

            <div class="sidebar-menu">
                <div class="sidebar-label">Tổng Quan</div>
                <c:set var="uri" value="${requestScope['javax.servlet.forward.request_uri']}" />

                <a href="${pageContext.request.contextPath}/admin-dashboard" class="sidebar-link ${uri.endsWith('admin-dashboard') || uri.endsWith('/admin') ? 'active' : ''}">
                    <i class="fa-solid fa-chart-pie"></i>
                    <span>Bảng Điều Khiển</span>
                </a>

                <div class="sidebar-label mt-3">Quản Lý Bán Hàng</div>
                <a href="${pageContext.request.contextPath}/admin-product" class="sidebar-link ${uri.contains('product') ? 'active' : ''}">
                    <i class="fa-solid fa-boxes-stacked"></i>
                    <span>Sản Phẩm</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin-category" class="sidebar-link ${uri.contains('category') ? 'active' : ''}">
                    <i class="fa-solid fa-tags"></i>
                    <span>Danh Mục</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin-order" class="sidebar-link ${uri.contains('order') ? 'active' : ''}">
                    <i class="fa-solid fa-receipt"></i>
                    <span>Đơn Hàng</span>
                </a>

                <div class="sidebar-label mt-3">Hệ Thống</div>
                <a href="${pageContext.request.contextPath}/admin-user" class="sidebar-link ${uri.contains('user') ? 'active' : ''}">
                    <i class="fa-solid fa-users"></i>
                    <span>Người Dùng</span>
                </a>

                <div class="sidebar-label mt-3">Liên Kết Ngoài</div>
                <a href="${pageContext.request.contextPath}/home" target="_blank" class="sidebar-link">
                    <i class="fa-solid fa-store"></i>
                    <span>Xem Website Shop</span>
                </a>
                <a href="${pageContext.request.contextPath}/login?action=logout" class="sidebar-link text-danger">
                    <i class="fa-solid fa-arrow-right-from-bracket text-danger"></i>
                    <span>Đăng Xuất</span>
                </a>
            </div>
        </div>

        <!-- Page content wrapper -->
        <div id="page-content-wrapper">
            <!-- Top navbar -->
            <nav class="admin-navbar">
                <div class="d-flex align-items-center gap-3">
                    <button class="btn btn-light btn-sm border" id="sidebarToggle" title="Thu gọn / Mở rộng menu">
                        <i class="fa-solid fa-bars"></i>
                    </button>
                    <span class="fw-bold text-secondary" style="font-size: 15px;">
                        <i class="fa-solid fa-shield-halved text-primary me-1"></i> Trang Quản Trị TheFace Cosmetics
                    </span>
                </div>

                <div class="d-flex align-items-center gap-3">
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary btn-sm" target="_blank">
                        <i class="fa-solid fa-arrow-up-right-from-square me-1"></i> Xem Shop
                    </a>
                    <div class="dropdown">
                        <a href="#" class="d-flex align-items-center text-decoration-none dropdown-toggle text-dark" id="userMenuDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                            <div style="width: 36px; height: 36px; border-radius: 50%; background: linear-gradient(135deg, #e91e63, #ff4081); color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 15px;" class="me-2">
                                ${(not empty sessionScope.userName) ? sessionScope.userName.substring(0, 1).toUpperCase() : 'A'}
                            </div>
                            <div class="d-none d-md-block text-start">
                                <div class="fw-bold" style="font-size: 13.5px; line-height: 1.2;">${sessionScope.userName != null ? sessionScope.userName : 'Admin'}</div>
                                <small class="text-muted" style="font-size: 11px;">Quản trị viên</small>
                            </div>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow border-0" aria-labelledby="userMenuDropdown" style="border-radius: 10px;">
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/home"><i class="fa fa-home me-2 text-muted"></i> Trang chủ Khách</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item py-2 text-danger" href="${pageContext.request.contextPath}/login?action=logout"><i class="fa fa-sign-out me-2"></i> Đăng xuất</a></li>
                        </ul>
                    </div>
                </div>
            </nav>

            <!-- Admin page inner content container -->
            <div class="admin-page-content">