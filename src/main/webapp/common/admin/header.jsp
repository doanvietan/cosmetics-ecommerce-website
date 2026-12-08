<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.title != null ? param.title : 'TheFace Admin'}</title>

    <!-- FontAwesome 6 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

    <!-- Bootstrap 5 & Admin Base -->
    <link href="${pageContext.request.contextPath}/template/admin/css/styles.css" rel="stylesheet" />

    <!-- Google Fonts: Plus Jakarta Sans -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --ad-bg: #f8f9fb;
            --ad-surface: #ffffff;
            --ad-ink: #111827;
            --ad-ink-2: #374151;
            --ad-muted: #6b7280;
            --ad-border: #e5e7eb;
            --ad-primary: #e91e63;
            --ad-primary-hover: #d81b60;
            --ad-ring: rgba(233, 30, 99, 0.2);
            --ad-sidebar: #111827;
            --ad-sidebar-dark: #0b0f19;
        }

        body {
            font-family: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
            background-color: var(--ad-bg);
            color: var(--ad-ink);
            -webkit-font-smoothing: antialiased;
        }

        a:focus-visible, button:focus-visible, input:focus-visible, select:focus-visible, textarea:focus-visible {
            outline: 3px solid var(--ad-ring);
            outline-offset: 2px;
        }

        #wrapper {
            min-height: 100vh;
        }

        #sidebar-wrapper {
            width: 256px;
            min-height: 100vh;
            background: var(--ad-sidebar);
            color: #cbd5e1;
            transition: margin-left 0.25s ease;
            flex-shrink: 0;
        }

        #wrapper.is-collapsed #sidebar-wrapper {
            margin-left: -256px;
        }

        .sidebar-brand {
            padding: 20px 20px;
            display: flex;
            align-items: center;
            gap: 12px;
            background: var(--ad-sidebar-dark);
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
        }

        .sidebar-brand h4 {
            font-weight: 800;
            margin: 0;
            font-size: 19px;
            color: #ffffff;
            letter-spacing: 0.3px;
        }

        .sidebar-brand span {
            color: var(--ad-primary);
        }

        .sidebar-menu {
            padding: 14px 12px;
        }

        .sidebar-label {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: #94a3b8;
            padding: 14px 12px 6px;
        }

        .sidebar-link {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 11px 14px;
            color: #cbd5e1;
            text-decoration: none;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 4px;
            transition: background 0.18s ease, color 0.18s ease;
        }

        .sidebar-link i {
            font-size: 16px;
            width: 20px;
            text-align: center;
            color: #94a3b8;
            transition: color 0.18s ease;
        }

        .sidebar-link:hover {
            color: #ffffff;
            background: rgba(255, 255, 255, 0.08);
        }

        .sidebar-link:hover i {
            color: #f472b6;
        }

        .sidebar-link.active {
            color: #ffffff;
            background: var(--ad-primary);
            font-weight: 700;
            box-shadow: 0 4px 14px rgba(233, 30, 99, 0.35);
        }

        .sidebar-link.active i {
            color: #ffffff;
        }

        #page-content-wrapper {
            flex: 1;
            min-width: 0;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background: var(--ad-bg);
        }

        .admin-navbar {
            background: var(--ad-surface);
            padding: 13px 28px;
            border-bottom: 1px solid var(--ad-border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .admin-page-content {
            padding: 28px;
            flex: 1;
        }

        .stat-card {
            background: var(--ad-surface);
            border-radius: 16px;
            padding: 22px;
            border: 1px solid var(--ad-border);
            box-shadow: 0 4px 18px rgba(17, 24, 39, 0.035);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            height: 100%;
        }

        .stat-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(17, 24, 39, 0.07);
        }

        .stat-card .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .admin-card {
            background: var(--ad-surface);
            border-radius: 16px;
            border: 1px solid var(--ad-border);
            box-shadow: 0 4px 18px rgba(17, 24, 39, 0.035);
            overflow: hidden;
            margin-bottom: 24px;
        }

        .admin-card-header {
            padding: 18px 24px;
            border-bottom: 1px solid #f0f2f5;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: var(--ad-surface);
        }

        .admin-table th {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 700;
            color: var(--ad-muted);
            background: #f9fafb;
            border-bottom: 1px solid var(--ad-border);
            padding: 14px 18px;
            vertical-align: middle;
        }

        .admin-table td {
            padding: 14px 18px;
            vertical-align: middle;
            color: var(--ad-ink-2);
            border-bottom: 1px solid #f3f4f6;
            font-size: 14px;
        }

        .admin-table tbody tr:hover {
            background-color: #fafbfc;
        }

        .form-control, .form-select {
            border-radius: 10px;
            border-color: #d1d5db;
            min-height: 42px;
            font-size: 14px;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--ad-primary);
            box-shadow: 0 0 0 3px var(--ad-ring);
        }

        @media (max-width: 991px) {
            .admin-page-content {
                padding: 18px 16px;
            }
            .admin-navbar {
                padding: 12px 16px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after {
                transition-duration: 0.01ms !important;
                animation-duration: 0.01ms !important;
            }
        }
    </style>
</head>
<body>
    <div class="d-flex" id="wrapper">
        <!-- Sidebar -->
        <aside id="sidebar-wrapper" aria-label="Menu quản trị">
            <div class="sidebar-brand">
                <div style="width: 38px; height: 38px; border-radius: 10px; background: var(--ad-primary); display: flex; align-items: center; justify-content: center; color: #fff; font-size: 17px;">
                    <i class="fa-solid fa-wand-magic-sparkles"></i>
                </div>
                <div>
                    <h4>TheFace<span>.</span></h4>
                    <small style="color: #94a3b8; font-size: 11px; text-transform: uppercase; font-weight: 700;">Quản trị hệ thống</small>
                </div>
            </div>

            <div class="sidebar-menu">
                <c:set var="uri" value="${requestScope['jakarta.servlet.forward.request_uri'] != null ? requestScope['jakarta.servlet.forward.request_uri'] : pageContext.request.requestURI}" />

                <div class="sidebar-label">Tổng Quan</div>
                <a href="${pageContext.request.contextPath}/admin-dashboard" class="sidebar-link ${fn:contains(uri, 'dashboard') || fn:endsWith(uri, '/admin') ? 'active' : ''}">
                    <i class="fa-solid fa-chart-pie"></i>
                    <span>Bảng Điều Khiển</span>
                </a>

                <div class="sidebar-label mt-2">Quản Lý Bán Hàng</div>
                <a href="${pageContext.request.contextPath}/admin-product" class="sidebar-link ${fn:contains(uri, 'product') ? 'active' : ''}">
                    <i class="fa-solid fa-boxes-stacked"></i>
                    <span>Sản Phẩm</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin-category" class="sidebar-link ${fn:contains(uri, 'category') ? 'active' : ''}">
                    <i class="fa-solid fa-tags"></i>
                    <span>Danh Mục</span>
                </a>
                <a href="${pageContext.request.contextPath}/admin-order" class="sidebar-link ${fn:contains(uri, 'order') ? 'active' : ''}">
                    <i class="fa-solid fa-receipt"></i>
                    <span>Đơn Hàng</span>
                </a>

                <div class="sidebar-label mt-2">Hệ Thống</div>
                <a href="${pageContext.request.contextPath}/admin-user" class="sidebar-link ${fn:contains(uri, 'user') ? 'active' : ''}">
                    <i class="fa-solid fa-users"></i>
                    <span>Người Dùng</span>
                </a>

                <div class="sidebar-label mt-2">Tiện Ích</div>
                <a href="${pageContext.request.contextPath}/home" target="_blank" class="sidebar-link">
                    <i class="fa-solid fa-store"></i>
                    <span>Xem Website Shop</span>
                </a>
                <a href="${pageContext.request.contextPath}/login?action=logout" class="sidebar-link" style="color: #fda4af;">
                    <i class="fa-solid fa-arrow-right-from-bracket" style="color: #fb7185;"></i>
                    <span>Đăng Xuất</span>
                </a>
            </div>
        </aside>

        <!-- Page content wrapper -->
        <div id="page-content-wrapper">
            <!-- Top navbar -->
            <nav class="admin-navbar">
                <div class="d-flex align-items-center gap-3">
                    <button class="btn btn-light btn-sm border" id="sidebarToggle" type="button" title="Thu gọn / Mở rộng menu" aria-label="Đóng mở thanh bên">
                        <i class="fa-solid fa-bars"></i>
                    </button>
                    <span class="fw-bold" style="font-size: 15px; color: var(--ad-ink);">
                        Quản Trị TheFace Cosmetics
                    </span>
                </div>

                <div class="d-flex align-items-center gap-3">
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary btn-sm rounded-pill px-3" target="_blank">
                        <i class="fa-solid fa-arrow-up-right-from-square me-1"></i> Mở cửa hàng
                    </a>
                    <div class="dropdown">
                        <a href="#" class="d-flex align-items-center text-decoration-none dropdown-toggle text-dark" id="userMenuDropdown" data-bs-toggle="dropdown" aria-expanded="false">
                            <div style="width: 36px; height: 36px; border-radius: 50%; background: var(--ad-primary); color: #fff; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 14px;" class="me-2">
                                ${(not empty sessionScope.userName) ? fn:toUpperCase(fn:substring(sessionScope.userName, 0, 1)) : 'A'}
                            </div>
                            <div class="d-none d-md-block text-start">
                                <div class="fw-bold" style="font-size: 13.5px; line-height: 1.2;"><c:out value="${sessionScope.userName != null ? sessionScope.userName : 'Admin'}" /></div>
                                <small class="text-muted" style="font-size: 11px;">Quản trị viên</small>
                            </div>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow-sm border" aria-labelledby="userMenuDropdown" style="border-radius: 12px;">
                            <li><a class="dropdown-item py-2" href="${pageContext.request.contextPath}/home"><i class="fa fa-home me-2 text-muted"></i> Trang chủ khách hàng</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item py-2 text-danger fw-semibold" href="${pageContext.request.contextPath}/login?action=logout"><i class="fa fa-sign-out me-2"></i> Đăng xuất</a></li>
                        </ul>
                    </div>
                </div>
            </nav>

            <!-- Admin page inner content container -->
            <div class="admin-page-content">
