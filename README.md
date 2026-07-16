<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>S-Store Key Features</title>
    <style>
        :root {
            --bg-color: #0f172a;
            --card-bg: #1e293b;
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
            --accent-color: #38bdf8;
            --icon-bg: rgba(56, 189, 248, 0.1);
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: var(--bg-color);
            color: var(--text-main);
            margin: 0;
            padding: 40px 20px;
            display: flex;
            justify-content: center;
        }

        .container {
            max-width: 800px;
            width: 100%;
        }

        .header {
            margin-bottom: 32px;
        }

        .header h2 {
            font-size: 2rem;
            margin: 0 0 8px 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .features-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .feature-item {
            background-color: var(--card-bg);
            border: 1px solid #334155;
            border-radius: 12px;
            padding: 20px;
            display: flex;
            align-items: flex-start;
            gap: 16px;
            transition: transform 0.2s ease, border-color 0.2s ease;
        }

        .feature-item:hover {
            transform: translateY(-2px);
            border-color: var(--accent-color);
        }

        .feature-icon {
            background-color: var(--icon-bg);
            color: var(--accent-color);
            font-size: 1.5rem;
            width: 48px;
            height: 48px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .feature-content h3 {
            font-size: 1.2rem;
            margin: 0 0 6px 0;
            color: var(--text-main);
        }

        .feature-content p {
            font-size: 0.95rem;
            margin: 0;
            line-height: 1.5;
            color: var(--text-muted);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="header">
        <h2>🔥 Key Features</h2>
    </div>

    <div class="features-list">
        <!-- Feature 1 -->
        <div class="feature-item">
            <div class="feature-icon">🔐</div>
            <div class="feature-content">
                <h3>Advanced Authentication</h3>
                <p>Secure Email/Password registration along with biometric login and social authentication (Google & Apple Sign-In).</p>
            </div>
        </div>

        <!-- Feature 2 -->
        <div class="feature-item">
            <div class="feature-icon">🔍</div>
            <div class="feature-content">
                <h3>Dynamic Product Catalog</h3>
                <p>Real-time search processing, multi-attribute filtering, dynamic sorting, and grid/list layout switching.</p>
            </div>
        </div>

        <!-- Feature 3 -->
        <div class="feature-item">
            <div class="feature-icon">💾</div>
            <div class="feature-content">
                <h3>Persistent Cart & Wishlist</h3>
                <p>Optimized local data caching to retain cart state and user wishlists even when offline.</p>
            </div>
        </div>

        <!-- Feature 4 -->
        <div class="feature-item">
            <div class="feature-icon">💳</div>
            <div class="feature-content">
                <h3>Secure Checkout Pipeline</h3>
                <p>Native integration with secure payment gateways (Stripe, Razorpay, or local alternatives) with a multi-step checkout workflow.</p>
            </div>
        </div>

        <!-- Feature 5 -->
        <div class="feature-item">
            <div class="feature-icon">📍</div>
            <div class="feature-content">
                <h3>Real-Time Order Tracking</h3>
                <p>Live order lifecycle tracking (Processing, Shipped, Delivered) with localized status updates.</p>
            </div>
        </div>

        <!-- Feature 6 -->
        <div class="feature-item">
            <div class="feature-icon">🔔</div>
            <div class="feature-content">
                <h3>Push Notifications</h3>
                <p>Instant contextual alerts for order confirmations, promotional campaigns, and flash sales.</p>
            </div>
        </div>

        <!-- Feature 7 -->
        <div class="feature-item">
            <div class="feature-icon">🎨</div>
            <div class="feature-content">
                <h3>Dynamic Theming</h3>
                <p>Seamless runtime switching between Light and Dark mode using system preferences.</p>
            </div>
        </div>
    </div>
</div>

</body>
</html>
