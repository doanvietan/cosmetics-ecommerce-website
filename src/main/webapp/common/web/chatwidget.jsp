<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/common/taglib.jsp"%>

<!-- AI Chatbot Floating Widget -->
<div id="ai-chat-widget">
    <!-- Floating Launcher Button -->
    <button id="ai-chat-launcher" type="button" title="Tư vấn viên AI" aria-label="Mở cửa sổ tư vấn AI">
        <i class="fa fa-comments" id="ai-launcher-icon"></i>
        <span class="ai-launcher-badge">AI</span>
    </button>

    <!-- Chat Box Window -->
    <div id="ai-chat-box" style="display: none;">
        <!-- Header -->
        <div class="ai-chat-header">
            <div class="ai-chat-title">
                <span class="ai-header-icon">🤖</span>
                <div>
                    <strong>Tư vấn viên AI - TheFace</strong>
                    <div class="ai-status"><span class="ai-status-dot"></span> Sẵn sàng hỗ trợ</div>
                </div>
            </div>
            <button id="ai-chat-close" type="button" aria-label="Đóng">&times;</button>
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
    width: 380px;
    max-width: calc(100vw - 30px);
    height: 520px;
    max-height: calc(100vh - 100px);
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    display: flex;
    flex-direction: column;
    overflow: hidden;
    animation: aiSlideUp 0.3s ease-out;
    border: 1px solid #ebebeb;
}

@keyframes aiSlideUp {
    from {
        opacity: 0;
        transform: translateY(20px) scale(0.95);
    }
    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}

.ai-chat-header {
    background: linear-gradient(135deg, #e91e63, #d81b60);
    color: #fff;
    padding: 12px 16px;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.ai-chat-title {
    display: flex;
    align-items: center;
    gap: 10px;
}

.ai-header-icon {
    font-size: 24px;
}

.ai-status {
    font-size: 11px;
    opacity: 0.9;
    display: flex;
    align-items: center;
    gap: 5px;
    margin-top: 2px;
}

.ai-status-dot {
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background-color: #00e676;
    display: inline-block;
}

#ai-chat-close {
    background: transparent;
    border: none;
    color: #fff;
    font-size: 26px;
    line-height: 1;
    cursor: pointer;
    padding: 0 4px;
    opacity: 0.85;
    transition: opacity 0.2s;
}

#ai-chat-close:hover {
    opacity: 1;
}

.ai-chat-body {
    flex: 1;
    overflow-y: auto;
    padding: 16px;
    background: #f9f9fb;
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.ai-msg-row {
    display: flex;
    gap: 8px;
    max-width: 88%;
}

.ai-msg-user {
    align-self: flex-end;
    flex-direction: row-reverse;
}

.ai-msg-bot {
    align-self: flex-start;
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
    padding: 10px 14px;
    border-radius: 14px;
    line-height: 1.45;
    word-break: break-word;
    font-size: 13.5px;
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
}

.ai-bubble p {
    margin: 0;
    line-height: 1.45;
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
}

.ai-product-card {
    display: flex;
    background: #ffffff;
    border: 1px solid #e5e7eb;
    border-radius: 8px;
    padding: 8px;
    gap: 10px;
    align-items: center;
    text-decoration: none !important;
    color: inherit !important;
    transition: transform 0.15s, box-shadow 0.15s;
}

.ai-product-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.08);
    border-color: #e91e63;
}

.ai-product-img {
    width: 50px;
    height: 50px;
    object-fit: cover;
    border-radius: 6px;
    background-color: #f7f7f7;
    flex-shrink: 0;
}

.ai-product-info {
    flex: 1;
    min-width: 0;
}

.ai-product-name {
    font-weight: 600;
    font-size: 12.5px;
    color: #333;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
    margin-bottom: 2px;
}

.ai-product-price {
    font-size: 12.5px;
    color: #ff2d55;
    font-weight: 700;
}

.ai-product-btn {
    font-size: 11px;
    color: #fff;
    background: #c8a27a;
    padding: 4px 10px;
    border-radius: 12px;
    font-weight: 700;
    white-space: nowrap;
}

/* Typing Indicator Animation */
#ai-typing-indicator {
    padding: 0 16px 12px 16px;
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
    border: 1px solid #dcdcdc;
    border-radius: 20px;
    padding: 8px 16px;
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

@media (max-width: 480px) {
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
    #ai-chat-box {
        width: calc(100vw - 30px);
        height: calc(100vh - 120px);
        right: 0;
    }
}
</style>

<script>
(function() {
    var contextPath = '${not empty ctx ? ctx : pageContext.request.contextPath}';
    var userId = '${sessionScope.userId}';
    // Khóa lưu trữ session riêng cho từng tài khoản (hoặc khách vãng lai)
    var STORAGE_KEY_SESSION = userId && userId !== '' ? ('theface_ai_session_' + userId) : 'theface_ai_session_guest';
    var STORAGE_KEY_STATE = 'theface_ai_chat_open';

    // Giữ nguyên sessionId qua các lần tải lại trang hoặc sinh mới nếu chưa có
    var chatSessionId = localStorage.getItem(STORAGE_KEY_SESSION);
    if (!chatSessionId) {
        chatSessionId = 'session_' + (userId ? ('u' + userId + '_') : '') + Date.now() + '_' + Math.random().toString(36).substring(2, 9);
        localStorage.setItem(STORAGE_KEY_SESSION, chatSessionId);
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
        
        // Message text
        if (data.message) {
            var formattedMsg = escapeHtml(data.message).replace(/\n/g, '<br/>');
            contentHtml += '<p>' + formattedMsg + '</p>';
        }

        // Follow up question
        if (data.followUpQuestion) {
            contentHtml += '<p style="margin-top: 8px; font-style: italic; color: #555;">' + escapeHtml(data.followUpQuestion) + '</p>';
        }

        // Product recommendations
        var products = data.products || [];
        if (products.length > 0) {
            contentHtml += '<div class="ai-product-grid">';
            for (var i = 0; i < products.length; i++) {
                var p = products[i];
                var imgUrl = p.productImage ? (contextPath + '/template/web/images/products/' + p.productImage) : (contextPath + '/template/web/images/logo.png');
                var priceStr = (typeof p.productPrice === 'number') ? p.productPrice.toLocaleString() + 'đ' : (p.productPrice + 'đ');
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

    // Tải lại lịch sử tin nhắn từ database khi khởi động lại trang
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
                        // Đã có lịch sử chat, làm sạch tin nhắn mặc định ban đầu
                        var container = document.getElementById('ai-chat-messages');
                        if (container) {
                            container.innerHTML = '';
                        }

                        // Đồng bộ sessionId theo tin nhắn mới nhất trong DB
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

        // Tự động khôi phục lịch sử trò chuyện khi load trang
        loadChatHistory();

        // Nếu người dùng trước đó đang mở khung chat thì giữ nguyên trạng thái mở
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
