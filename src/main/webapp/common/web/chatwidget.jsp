<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<!-- AI Chatbot Floating Widget -->
<div id="ai-chat-widget">
    <!-- Floating Launcher Button -->
    <button id="ai-chat-launcher" type="button" title="Tư vấn viên AI" aria-label="Mở cửa sổ tư vấn AI">
        <i class="fa fa-comments" id="ai-launcher-icon"></i>
        <span class="ai-launcher-badge">AI</span>
    </button>

    <!-- Chat Box Window (Draggable & Resizable) -->
    <div id="ai-chat-box" style="display: none;">
        <!-- Resize Handles (8 directions) -->
        <div class="ai-resize-handle ai-resize-n" data-dir="n"></div>
        <div class="ai-resize-handle ai-resize-s" data-dir="s"></div>
        <div class="ai-resize-handle ai-resize-e" data-dir="e"></div>
        <div class="ai-resize-handle ai-resize-w" data-dir="w"></div>
        <div class="ai-resize-handle ai-resize-nw" data-dir="nw" title="Kéo để phóng to / thu nhỏ"></div>
        <div class="ai-resize-handle ai-resize-ne" data-dir="ne" title="Kéo để phóng to / thu nhỏ"></div>
        <div class="ai-resize-handle ai-resize-sw" data-dir="sw" title="Kéo để phóng to / thu nhỏ"></div>
        <div class="ai-resize-handle ai-resize-se" data-dir="se" title="Kéo để phóng to / thu nhỏ"></div>

        <!-- Header (Drag Handle) -->
        <div class="ai-chat-header" id="ai-chat-drag-handle" title="Giữ và kéo để di chuyển khung chat">
            <div class="ai-chat-title">
                <span class="ai-header-icon">🤖</span>
                <div>
                    <strong>Tư vấn viên AI - TheFace</strong>
                    <div class="ai-status"><span class="ai-status-dot"></span> Sẵn sàng hỗ trợ · Kéo để di chuyển</div>
                </div>
            </div>
            <div class="ai-header-actions">
                <button id="ai-chat-zoom-out" class="ai-header-btn" type="button" title="Thu nhỏ khung chat" aria-label="Thu nhỏ khung chat">
                    <i class="fa fa-search-minus"></i>
                </button>
                <button id="ai-chat-zoom-in" class="ai-header-btn" type="button" title="Phóng to khung chat" aria-label="Phóng to khung chat">
                    <i class="fa fa-search-plus"></i>
                </button>
                <button id="ai-chat-expand" class="ai-header-btn" type="button" title="Mở rộng / Thu gọn" aria-label="Mở rộng khung chat">
                    <i class="fa fa-expand" id="ai-chat-expand-icon"></i>
                </button>
                <button id="ai-chat-close" class="ai-header-btn ai-close-btn" type="button" title="Đóng" aria-label="Đóng">&times;</button>
            </div>
        </div>

        <!-- Messages Body -->
        <div id="ai-chat-messages" class="ai-chat-body">
            <!-- Welcome message -->
            <div class="ai-msg-row ai-msg-bot">
                <div class="ai-avatar">🤖</div>
                <div class="ai-bubble">
                    <p>Xin chào! Mình là trợ lý AI của <strong>TheFace</strong>. Mình có thể giúp bạn tìm kiếm mỹ phẩm phù hợp với loại da và nhu cầu. Bạn đang quan tâm đến sản phẩm nào?</p>
                </div>
            </div>
        </div>

        <!-- Typing Indicator -->
        <div id="ai-typing-indicator" style="display: none;">
            <div class="ai-msg-row ai-msg-bot">
                <div class="ai-avatar">🤖</div>
                <div class="ai-bubble ai-typing-bubble">
                    <span class="ai-dot"></span>
                    <span class="ai-dot"></span>
                    <span class="ai-dot"></span>
                </div>
            </div>
        </div>

        <!-- Footer / Input Area -->
        <div class="ai-chat-footer">
            <form id="ai-chat-form" onsubmit="return false;">
                <input type="text" id="ai-chat-input" placeholder="Hỏi về sản phẩm, tình trạng da..." autocomplete="off" />
                <button type="submit" id="ai-chat-send" title="Gửi tin nhắn">
                    <i class="fa fa-paper-plane"></i>
                </button>
            </form>
        </div>
    </div>
</div>

<style>
#ai-chat-widget {
    position: fixed;
    bottom: 25px;
    right: 25px;
    z-index: 99999;
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
    font-size: 14px;
}

/* Nút cuộn lên đầu trang (scrollUp) - Đặt phía trên nút trợ lý AI để không bị che khuất */
#scrollUp {
    background: #222 !important;
    width: 48px !important;
    height: 48px !important;
    line-height: 46px !important;
    border-radius: 50% !important;
    bottom: 95px !important;
    right: 31px !important;
    color: #fff !important;
    text-align: center !important;
    font-size: 20px !important;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.25) !important;
    z-index: 9990 !important;
    transition: all 0.3s ease-in-out !important;
}

#scrollUp:hover {
    background: #e91e63 !important;
    color: #fff !important;
    transform: translateY(-3px) !important;
    box-shadow: 0 6px 16px rgba(233, 30, 99, 0.4) !important;
}

#ai-chat-launcher {
    position: relative;
    width: 60px;
    height: 60px;
    border-radius: 50%;
    background: linear-gradient(135deg, #e91e63, #ff4081);
    color: #fff;
    border: none;
    box-shadow: 0 4px 15px rgba(233, 30, 99, 0.4);
    cursor: pointer;
    font-size: 26px;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
    outline: none;
}

#ai-chat-launcher:hover {
    transform: scale(1.08);
    box-shadow: 0 6px 20px rgba(233, 30, 99, 0.5);
}

.ai-launcher-badge {
    position: absolute;
    top: -2px;
    right: -2px;
    background: #00e676;
    color: #111;
    font-size: 10px;
    font-weight: 700;
    padding: 2px 5px;
    border-radius: 10px;
    border: 2px solid #fff;
    letter-spacing: 0.5px;
}

#ai-chat-box {
    position: fixed;
    width: 400px;
    height: 540px;
    min-width: 310px;
    min-height: 380px;
    max-width: calc(100vw - 16px);
    max-height: calc(100vh - 16px);
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 14px 40px rgba(0, 0, 0, 0.22);
    display: flex;
    flex-direction: column;
    overflow: hidden;
    border: 1px solid #e5e7eb;
    z-index: 100000;
    box-sizing: border-box;
}

#ai-chat-box.ai-animating {
    transition: width 0.22s ease, height 0.22s ease, left 0.22s ease, top 0.22s ease;
}

#ai-chat-box.ai-dragging,
#ai-chat-box.ai-resizing {
    user-select: none;
    box-shadow: 0 18px 48px rgba(233, 30, 99, 0.25);
}

/* Resize handles */
.ai-resize-handle {
    position: absolute;
    z-index: 20;
}
.ai-resize-n { top: 0; left: 12px; right: 12px; height: 6px; cursor: ns-resize; }
.ai-resize-s { bottom: 0; left: 12px; right: 12px; height: 6px; cursor: ns-resize; }
.ai-resize-e { right: 0; top: 12px; bottom: 12px; width: 6px; cursor: ew-resize; }
.ai-resize-w { left: 0; top: 12px; bottom: 12px; width: 6px; cursor: ew-resize; }
.ai-resize-nw { top: 0; left: 0; width: 14px; height: 14px; cursor: nwse-resize; }
.ai-resize-ne { top: 0; right: 0; width: 14px; height: 14px; cursor: nesw-resize; }
.ai-resize-sw { bottom: 0; left: 0; width: 14px; height: 14px; cursor: nesw-resize; }
.ai-resize-se {
    bottom: 0;
    right: 0;
    width: 16px;
    height: 16px;
    cursor: nwse-resize;
    background: linear-gradient(135deg, transparent 55%, rgba(233, 30, 99, 0.35) 55%, rgba(233, 30, 99, 0.35) 70%, transparent 70%, transparent 82%, rgba(233, 30, 99, 0.5) 82%);
    border-bottom-right-radius: 16px;
}

.ai-chat-header {
    background: linear-gradient(135deg, #e91e63, #d81b60);
    color: #fff;
    padding: 12px 14px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
    cursor: grab;
    user-select: none;
    touch-action: none;
}

.ai-chat-header:active {
    cursor: grabbing;
}

.ai-chat-title {
    display: flex;
    align-items: center;
    gap: 10px;
    min-width: 0;
    flex: 1;
}

.ai-chat-title > div {
    min-width: 0;
}

.ai-chat-title strong {
    display: block;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
    font-size: 14px;
}

.ai-header-icon {
    font-size: 22px;
    flex-shrink: 0;
}

.ai-status {
    font-size: 11px;
    opacity: 0.9;
    display: flex;
    align-items: center;
    gap: 5px;
    margin-top: 2px;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
}

.ai-status-dot {
    width: 7px;
    height: 7px;
    border-radius: 50%;
    background-color: #00e676;
    display: inline-block;
    flex-shrink: 0;
}

.ai-header-actions {
    display: flex;
    align-items: center;
    gap: 4px;
    flex-shrink: 0;
}

.ai-header-btn {
    background: rgba(255, 255, 255, 0.16);
    border: none;
    color: #fff;
    width: 28px;
    height: 28px;
    border-radius: 8px;
    font-size: 13px;
    line-height: 1;
    cursor: pointer;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    transition: background 0.18s ease, transform 0.15s ease;
    outline: none;
    padding: 0;
}

.ai-header-btn:hover {
    background: rgba(255, 255, 255, 0.3);
}

.ai-close-btn {
    font-size: 20px;
    font-weight: 500;
}

.ai-chat-body {
    flex: 1;
    overflow-y: auto;
    overflow-x: hidden;
    padding: 14px;
    background: #f9f9fb;
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.ai-msg-row {
    display: flex;
    gap: 8px;
    max-width: 94%;
    min-width: 0;
}

.ai-msg-user {
    align-self: flex-end;
    flex-direction: row-reverse;
}

.ai-msg-bot {
    align-self: flex-start;
    width: 100%;
    max-width: 96%;
}

.ai-avatar {
    width: 32px;
    height: 32px;
    border-radius: 50%;
    background: #ffe4ec;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 16px;
    flex-shrink: 0;
}

.ai-bubble {
    padding: 10px 13px;
    border-radius: 14px;
    line-height: 1.48;
    word-break: break-word;
    overflow-wrap: anywhere;
    font-size: 13.5px;
    min-width: 0;
    box-sizing: border-box;
}

.ai-msg-user .ai-bubble {
    background: #0084ff;
    color: #ffffff;
    border-bottom-right-radius: 3px;
}

.ai-msg-bot .ai-bubble {
    background: #f0f2f5;
    color: #1c1e21;
    border-bottom-left-radius: 3px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
    max-width: calc(100% - 40px);
    overflow: hidden;
}

.ai-bubble p {
    margin: 0;
    line-height: 1.48;
}

.ai-bubble p + p {
    margin-top: 6px;
}

/* Product Cards Container */
.ai-product-grid {
    display: flex;
    flex-direction: column;
    gap: 8px;
    margin-top: 10px;
    width: 100%;
}

.ai-product-card {
    display: flex;
    width: 100%;
    box-sizing: border-box;
    background: #ffffff;
    border: 1px solid #e5e7eb;
    border-radius: 10px;
    padding: 8px 10px;
    gap: 10px;
    align-items: center;
    text-decoration: none !important;
    color: inherit !important;
    transition: transform 0.15s, box-shadow 0.15s, border-color 0.15s;
    overflow: hidden;
}

.ai-product-card:hover {
    transform: translateY(-1px);
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
    border-color: #e91e63;
}

.ai-product-img {
    width: 48px;
    height: 48px;
    object-fit: cover;
    border-radius: 6px;
    background-color: #f7f7f7;
    flex-shrink: 0;
}

.ai-product-info {
    flex: 1;
    min-width: 0;
    overflow: hidden;
}

.ai-product-name {
    font-weight: 600;
    font-size: 12.5px;
    color: #222;
    line-height: 1.35;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
    white-space: normal;
    margin-bottom: 3px;
}

.ai-product-price {
    font-size: 12.5px;
    color: #e91e63;
    font-weight: 700;
}

.ai-product-btn {
    font-size: 11px;
    color: #fff;
    background: #c8a27a;
    padding: 5px 10px;
    border-radius: 12px;
    font-weight: 700;
    white-space: nowrap;
    flex-shrink: 0;
}

/* Typing Indicator Animation */
#ai-typing-indicator {
    padding: 0 14px 12px 14px;
    background: #f9f9fb;
}

.ai-typing-bubble {
    display: inline-flex;
    align-items: center;
    gap: 4px;
    padding: 8px 12px !important;
}

.ai-dot {
    width: 7px;
    height: 7px;
    background: #999;
    border-radius: 50%;
    animation: aiWave 1.3s linear infinite;
}

.ai-dot:nth-child(2) {
    animation-delay: -1.1s;
}

.ai-dot:nth-child(3) {
    animation-delay: -0.9s;
}

@keyframes aiWave {
    0%, 60%, 100% {
        transform: initial;
    }
    30% {
        transform: translateY(-6px);
    }
}

.ai-chat-footer {
    padding: 10px 12px;
    background: #ffffff;
    border-top: 1px solid #ebebeb;
}

#ai-chat-form {
    display: flex;
    gap: 8px;
    margin: 0;
}

#ai-chat-input {
    flex: 1;
    min-width: 0;
    border: 1px solid #dcdcdc;
    border-radius: 20px;
    padding: 8px 14px;
    font-size: 13.5px;
    outline: none;
    transition: border-color 0.2s;
}

#ai-chat-input:focus {
    border-color: #e91e63;
}

#ai-chat-send {
    background: #e91e63;
    color: #fff;
    border: none;
    border-radius: 50%;
    width: 36px;
    height: 36px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    outline: none;
    transition: background 0.2s;
    flex-shrink: 0;
}

#ai-chat-send:hover {
    background: #d81b60;
}

.ai-login-alert {
    background: #fff3cd;
    border: 1px solid #ffeeba;
    color: #856404;
    padding: 8px 12px;
    border-radius: 8px;
    font-size: 12.5px;
    margin-top: 6px;
}

.ai-login-alert a {
    color: #533f03;
    font-weight: 700;
    text-decoration: underline;
}

@media (max-width: 576px) {
    #ai-chat-widget {
        bottom: 15px;
        right: 15px;
    }
    #scrollUp {
        width: 42px !important;
        height: 42px !important;
        line-height: 40px !important;
        font-size: 18px !important;
        bottom: 85px !important;
        right: 24px !important;
    }
    #ai-chat-zoom-in,
    #ai-chat-zoom-out {
        display: none;
    }
}
</style>

<script>
(function() {
    var contextPath = '${not empty ctx ? ctx : pageContext.request.contextPath}';
    var userId = '${sessionScope.userId}';
    var STORAGE_KEY_SESSION = userId && userId !== '' ? ('theface_ai_session_' + userId) : 'theface_ai_session_guest';
    var STORAGE_KEY_STATE = 'theface_ai_chat_open';
    var STORAGE_KEY_GEOM = 'theface_ai_chat_geom';

    var DEFAULT_W = 400;
    var DEFAULT_H = 540;
    var MIN_W = 310;
    var MIN_H = 380;
    var isExpanded = false;
    var prevGeomBeforeExpand = null;

    var chatSessionId = localStorage.getItem(STORAGE_KEY_SESSION);
    if (!chatSessionId) {
        chatSessionId = 'session_' + (userId ? ('u' + userId + '_') : '') + Date.now() + '_' + Math.random().toString(36).substring(2, 9);
        localStorage.setItem(STORAGE_KEY_SESSION, chatSessionId);
    }

    function clampGeom(g) {
        var vw = window.innerWidth;
        var vh = window.innerHeight;
        var margin = 8;
        var maxW = Math.max(MIN_W, vw - margin * 2);
        var maxH = Math.max(MIN_H, vh - margin * 2);

        var width = Math.min(Math.max(g.width || DEFAULT_W, Math.min(MIN_W, maxW)), maxW);
        var height = Math.min(Math.max(g.height || DEFAULT_H, Math.min(MIN_H, maxH)), maxH);

        var left = (typeof g.left === 'number') ? g.left : (vw - width - 25);
        var top = (typeof g.top === 'number') ? g.top : (vh - height - 25);

        left = Math.min(Math.max(left, margin), vw - width - margin);
        top = Math.min(Math.max(top, margin), vh - height - margin);

        return { left: Math.round(left), top: Math.round(top), width: Math.round(width), height: Math.round(height) };
    }

    function getCurrentGeom() {
        var box = document.getElementById('ai-chat-box');
        if (!box) return clampGeom({ width: DEFAULT_W, height: DEFAULT_H });
        var rect = box.getBoundingClientRect();
        return {
            left: Math.round(rect.left),
            top: Math.round(rect.top),
            width: Math.round(rect.width),
            height: Math.round(rect.height)
        };
    }

    function applyGeom(geom, animate, save) {
        var box = document.getElementById('ai-chat-box');
        if (!box) return;
        var c = clampGeom(geom);
        if (animate) {
            box.classList.add('ai-animating');
            setTimeout(function() { box.classList.remove('ai-animating'); }, 240);
        }
        box.style.left = c.left + 'px';
        box.style.top = c.top + 'px';
        box.style.right = 'auto';
        box.style.bottom = 'auto';
        box.style.width = c.width + 'px';
        box.style.height = c.height + 'px';

        if (save !== false) {
            try {
                localStorage.setItem(STORAGE_KEY_GEOM, JSON.stringify(c));
            } catch (e) {}
        }
        updateExpandIcon(c);
    }

    function updateExpandIcon(geom) {
        var icon = document.getElementById('ai-chat-expand-icon');
        if (!icon) return;
        var vw = window.innerWidth;
        var vh = window.innerHeight;
        var big = geom.width >= Math.min(vw - 40, 620) && geom.height >= Math.min(vh - 60, 620);
        isExpanded = big;
        icon.className = big ? 'fa fa-compress' : 'fa fa-expand';
    }

    function restoreGeometry() {
        var saved = null;
        try {
            var raw = localStorage.getItem(STORAGE_KEY_GEOM);
            if (raw) saved = JSON.parse(raw);
        } catch (e) {}
        if (saved && saved.width && saved.height) {
            applyGeom(saved, false, false);
        } else {
            applyGeom({ width: DEFAULT_W, height: DEFAULT_H }, false, false);
        }
    }

    function initDragAndResize() {
        var box = document.getElementById('ai-chat-box');
        var header = document.getElementById('ai-chat-drag-handle');
        if (!box || !header) return;

        // 1. Dragging (Mouse & Touch)
        var dragState = null;

        function startDrag(clientX, clientY, target) {
            if (target && target.closest && target.closest('.ai-header-actions')) return;
            var rect = box.getBoundingClientRect();
            dragState = {
                startX: clientX,
                startY: clientY,
                origLeft: rect.left,
                origTop: rect.top,
                width: rect.width,
                height: rect.height
            };
            box.classList.add('ai-dragging');
        }

        function moveDrag(clientX, clientY) {
            if (!dragState) return;
            var dx = clientX - dragState.startX;
            var dy = clientY - dragState.startY;
            applyGeom({
                left: dragState.origLeft + dx,
                top: dragState.origTop + dy,
                width: dragState.width,
                height: dragState.height
            }, false, false);
        }

        function endDrag() {
            if (!dragState) return;
            box.classList.remove('ai-dragging');
            applyGeom(getCurrentGeom(), false, true);
            dragState = null;
        }

        header.addEventListener('mousedown', function(e) {
            if (e.button !== 0) return;
            startDrag(e.clientX, e.clientY, e.target);
        });
        header.addEventListener('touchstart', function(e) {
            if (e.touches && e.touches.length === 1) {
                startDrag(e.touches[0].clientX, e.touches[0].clientY, e.target);
            }
        }, { passive: true });

        // 2. Resizing (8 directions)
        var resizeState = null;
        var handles = box.querySelectorAll('.ai-resize-handle');

        handles.forEach(function(handle) {
            handle.addEventListener('mousedown', function(e) {
                if (e.button !== 0) return;
                e.preventDefault();
                e.stopPropagation();
                var rect = box.getBoundingClientRect();
                resizeState = {
                    dir: handle.getAttribute('data-dir'),
                    startX: e.clientX,
                    startY: e.clientY,
                    origLeft: rect.left,
                    origTop: rect.top,
                    origW: rect.width,
                    origH: rect.height
                };
                box.classList.add('ai-resizing');
            });
        });

        function moveResize(clientX, clientY) {
            if (!resizeState) return;
            var dx = clientX - resizeState.startX;
            var dy = clientY - resizeState.startY;
            var dir = resizeState.dir;
            var left = resizeState.origLeft;
            var top = resizeState.origTop;
            var width = resizeState.origW;
            var height = resizeState.origH;

            if (dir.indexOf('e') !== -1) {
                width = resizeState.origW + dx;
            }
            if (dir.indexOf('s') !== -1) {
                height = resizeState.origH + dy;
            }
            if (dir.indexOf('w') !== -1) {
                var newW = resizeState.origW - dx;
                if (newW >= MIN_W) {
                    width = newW;
                    left = resizeState.origLeft + dx;
                } else {
                    width = MIN_W;
                    left = resizeState.origLeft + (resizeState.origW - MIN_W);
                }
            }
            if (dir.indexOf('n') !== -1) {
                var newH = resizeState.origH - dy;
                if (newH >= MIN_H) {
                    height = newH;
                    top = resizeState.origTop + dy;
                } else {
                    height = MIN_H;
                    top = resizeState.origTop + (resizeState.origH - MIN_H);
                }
            }

            applyGeom({ left: left, top: top, width: width, height: height }, false, false);
        }

        function endResize() {
            if (!resizeState) return;
            box.classList.remove('ai-resizing');
            applyGeom(getCurrentGeom(), false, true);
            resizeState = null;
        }

        window.addEventListener('mousemove', function(e) {
            if (dragState) moveDrag(e.clientX, e.clientY);
            else if (resizeState) moveResize(e.clientX, e.clientY);
        });
        window.addEventListener('touchmove', function(e) {
            if (dragState && e.touches && e.touches.length === 1) {
                moveDrag(e.touches[0].clientX, e.touches[0].clientY);
            }
        }, { passive: true });

        window.addEventListener('mouseup', function() {
            endDrag();
            endResize();
        });
        window.addEventListener('touchend', function() {
            endDrag();
            endResize();
        });

        // 3. Zoom In / Zoom Out / Expand buttons
        var zoomInBtn = document.getElementById('ai-chat-zoom-in');
        var zoomOutBtn = document.getElementById('ai-chat-zoom-out');
        var expandBtn = document.getElementById('ai-chat-expand');

        if (zoomInBtn) {
            zoomInBtn.addEventListener('click', function(e) {
                e.stopPropagation();
                var cur = getCurrentGeom();
                var stepW = 80, stepH = 70;
                applyGeom({
                    left: cur.left - stepW,
                    top: cur.top - stepH,
                    width: cur.width + stepW,
                    height: cur.height + stepH
                }, true, true);
            });
        }

        if (zoomOutBtn) {
            zoomOutBtn.addEventListener('click', function(e) {
                e.stopPropagation();
                var cur = getCurrentGeom();
                var stepW = 80, stepH = 70;
                var newW = Math.max(MIN_W, cur.width - stepW);
                var newH = Math.max(MIN_H, cur.height - stepH);
                applyGeom({
                    left: cur.left + (cur.width - newW),
                    top: cur.top + (cur.height - newH),
                    width: newW,
                    height: newH
                }, true, true);
            });
        }

        if (expandBtn) {
            expandBtn.addEventListener('click', function(e) {
                e.stopPropagation();
                var vw = window.innerWidth;
                var vh = window.innerHeight;
                if (!isExpanded) {
                    prevGeomBeforeExpand = getCurrentGeom();
                    var targetW = Math.min(vw - 32, 760);
                    var targetH = Math.min(vh - 48, 720);
                    applyGeom({
                        left: (vw - targetW) / 2,
                        top: (vh - targetH) / 2,
                        width: targetW,
                        height: targetH
                    }, true, true);
                } else {
                    var target = prevGeomBeforeExpand || {
                        width: DEFAULT_W,
                        height: DEFAULT_H,
                        left: vw - DEFAULT_W - 25,
                        top: vh - DEFAULT_H - 25
                    };
                    applyGeom(target, true, true);
                }
            });
        }

        // Re-clamp on window resize
        window.addEventListener('resize', function() {
            if (box.style.display !== 'none') {
                applyGeom(getCurrentGeom(), false, false);
            }
        });
    }

    function scrollToBottom() {
        var msgDiv = document.getElementById('ai-chat-messages');
        if (msgDiv) {
            msgDiv.scrollTop = msgDiv.scrollHeight;
        }
    }

    function escapeHtml(text) {
        if (!text) return '';
        var div = document.createElement('div');
        div.innerText = text;
        return div.innerHTML;
    }

    function toggleChat(show) {
        var chatBox = document.getElementById('ai-chat-box');
        var launcher = document.getElementById('ai-chat-launcher');
        var scrollUpBtn = document.getElementById('scrollUp');
        if (show === undefined) {
            show = chatBox.style.display === 'none';
        }
        if (show) {
            chatBox.style.display = 'flex';
            restoreGeometry();
            launcher.style.display = 'none';
            if (scrollUpBtn) {
                scrollUpBtn.style.setProperty('display', 'none', 'important');
            }
            localStorage.setItem(STORAGE_KEY_STATE, 'open');
            document.getElementById('ai-chat-input').focus();
            scrollToBottom();
        } else {
            chatBox.style.display = 'none';
            launcher.style.display = 'flex';
            if (scrollUpBtn && (window.pageYOffset || document.documentElement.scrollTop) > 300) {
                scrollUpBtn.style.removeProperty('display');
            }
            localStorage.setItem(STORAGE_KEY_STATE, 'closed');
        }
    }

    function showTyping(show) {
        var typing = document.getElementById('ai-typing-indicator');
        if (typing) {
            typing.style.display = show ? 'block' : 'none';
            if (show) scrollToBottom();
        }
    }

    function appendUserMessage(text) {
        var container = document.getElementById('ai-chat-messages');
        var row = document.createElement('div');
        row.className = 'ai-msg-row ai-msg-user';
        row.innerHTML = '<div class="ai-bubble"><p>' + escapeHtml(text) + '</p></div>';
        container.appendChild(row);
        scrollToBottom();
    }

    function appendBotMessage(data) {
        var container = document.getElementById('ai-chat-messages');
        var row = document.createElement('div');
        row.className = 'ai-msg-row ai-msg-bot';

        var contentHtml = '<div class="ai-avatar">🤖</div><div class="ai-bubble">';
        
        if (data.message) {
            var formattedMsg = escapeHtml(data.message).replace(/\n/g, '<br/>');
            contentHtml += '<p>' + formattedMsg + '</p>';
        }

        if (data.followUpQuestion) {
            contentHtml += '<p style="margin-top: 8px; font-style: italic; color: #555;">' + escapeHtml(data.followUpQuestion) + '</p>';
        }

        var products = data.products || [];
        if (products.length > 0) {
            contentHtml += '<div class="ai-product-grid">';
            for (var i = 0; i < products.length; i++) {
                var p = products[i];
                var imgUrl = p.productImage ? (contextPath + '/template/web/images/products/' + p.productImage) : (contextPath + '/template/web/images/logo.png');
                var priceStr = (typeof p.productPrice === 'number') ? p.productPrice.toLocaleString('vi-VN') + 'đ' : (p.productPrice + 'đ');
                var pLink = contextPath + '/single-product?productId=' + p.productId;

                contentHtml += '<a href="' + pLink + '" class="ai-product-card" target="_blank">';
                contentHtml += '  <img src="' + imgUrl + '" alt="' + escapeHtml(p.productName) + '" class="ai-product-img" onerror="this.src=\'' + contextPath + '/template/web/images/logo.png\'" />';
                contentHtml += '  <div class="ai-product-info">';
                contentHtml += '    <div class="ai-product-name" title="' + escapeHtml(p.productName) + '">' + escapeHtml(p.productName) + '</div>';
                contentHtml += '    <div class="ai-product-price">' + priceStr + '</div>';
                contentHtml += '  </div>';
                contentHtml += '  <span class="ai-product-btn">Xem</span>';
                contentHtml += '</a>';
            }
            contentHtml += '</div>';
        }

        contentHtml += '</div>';
        row.innerHTML = contentHtml;
        container.appendChild(row);
        scrollToBottom();
    }

    function appendSystemNotice(html) {
        var container = document.getElementById('ai-chat-messages');
        var row = document.createElement('div');
        row.className = 'ai-msg-row ai-msg-bot';
        row.innerHTML = '<div class="ai-avatar">ℹ️</div><div class="ai-bubble">' + html + '</div>';
        container.appendChild(row);
        scrollToBottom();
    }

    function loadChatHistory() {
        if (!userId || userId === '') {
            return;
        }

        var xhr = new XMLHttpRequest();
        xhr.open('GET', contextPath + '/api/chatbot?sessionId=' + encodeURIComponent(chatSessionId), true);
        xhr.onload = function() {
            if (xhr.status === 200) {
                try {
                    var messages = JSON.parse(xhr.responseText);
                    if (Array.isArray(messages) && messages.length > 0) {
                        var container = document.getElementById('ai-chat-messages');
                        if (container) {
                            container.innerHTML = '';
                        }

                        if (messages[messages.length - 1].sessionId) {
                            chatSessionId = messages[messages.length - 1].sessionId;
                            localStorage.setItem(STORAGE_KEY_SESSION, chatSessionId);
                        }

                        for (var i = 0; i < messages.length; i++) {
                            var item = messages[i];
                            if (item.role === 'user') {
                                appendUserMessage(item.content);
                            } else {
                                appendBotMessage({
                                    message: item.content,
                                    products: item.products || []
                                });
                            }
                        }
                    }
                } catch (e) {
                    console.error('[ChatWidget] Lỗi nạp lịch sử trò chuyện:', e);
                }
            }
        };
        xhr.send();
    }

    function sendMessage() {
        var input = document.getElementById('ai-chat-input');
        var text = (input.value || '').trim();
        if (!text) return;

        appendUserMessage(text);
        input.value = '';
        showTyping(true);

        var payload = {
            message: text,
            sessionId: chatSessionId
        };

        var xhr = new XMLHttpRequest();
        xhr.open('POST', contextPath + '/api/chatbot', true);
        xhr.setRequestHeader('Content-Type', 'application/json;charset=UTF-8');

        xhr.onload = function() {
            showTyping(false);
            if (xhr.status === 200) {
                try {
                    var resp = JSON.parse(xhr.responseText);
                    appendBotMessage(resp);
                } catch (e) {
                    appendBotMessage({ message: xhr.responseText || 'Cảm ơn bạn đã nhắn tin!' });
                }
            } else if (xhr.status === 401) {
                appendSystemNotice(
                    '<p>Bạn cần đăng nhập để sử dụng đầy đủ tính năng tư vấn cá nhân hóa.</p>' +
                    '<div class="ai-login-alert"><a href="' + contextPath + '/login">Đăng nhập ngay</a></div>'
                );
            } else {
                appendBotMessage({
                    message: 'Xin lỗi, hiện tại hệ thống tư vấn AI đang bận. Bạn vui lòng thử lại sau giây lát!'
                });
            }
        };

        xhr.onerror = function() {
            showTyping(false);
            appendBotMessage({
                message: 'Không thể kết nối đến máy chủ. Vui lòng kiểm tra lại kết nối mạng!'
            });
        };

        xhr.send(JSON.stringify(payload));
    }

    document.addEventListener('DOMContentLoaded', function() {
        var launcher = document.getElementById('ai-chat-launcher');
        var closeBtn = document.getElementById('ai-chat-close');
        var form = document.getElementById('ai-chat-form');

        initDragAndResize();

        if (launcher) {
            launcher.addEventListener('click', function() {
                toggleChat(true);
            });
        }
        if (closeBtn) {
            closeBtn.addEventListener('click', function() {
                toggleChat(false);
            });
        }
        if (form) {
            form.addEventListener('submit', function(e) {
                e.preventDefault();
                sendMessage();
            });
        }

        loadChatHistory();

        if (localStorage.getItem(STORAGE_KEY_STATE) === 'open') {
            toggleChat(true);
        }
    });

    window.openAIChat = function(initialText) {
        toggleChat(true);
        if (initialText) {
            var input = document.getElementById('ai-chat-input');
            if (input) {
                input.value = initialText;
                sendMessage();
            }
        }
    };
})();
</script>
