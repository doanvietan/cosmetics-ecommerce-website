<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
            </div> <!-- .admin-page-content End -->

            <!-- Footer -->
            <footer class="py-3 bg-white border-top text-center text-muted" style="font-size: 13px;">
                <div class="container-fluid">
                    <span>&copy; 2026 <strong>TheFace Cosmetics</strong> · Hệ thống quản trị thương mại điện tử mỹ phẩm AI</span>
                </div>
            </footer>
        </div> <!-- #page-content-wrapper End -->
    </div> <!-- #wrapper End -->

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        var toggleBtn = document.getElementById('sidebarToggle');
        var wrapper = document.getElementById('wrapper');
        if (toggleBtn && wrapper) {
            toggleBtn.addEventListener('click', function(e) {
                e.preventDefault();
                wrapper.classList.toggle('is-collapsed');
            });
        }
    });
    </script>
</body>
</html>
