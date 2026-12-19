<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>
<%
    List<String> items = (List<String>) request.getAttribute("items");
    if (items == null) {
        items = java.util.Collections.emptyList();
    }

    int cartCount = items.size();
    String[][] products = {
        {"Laptop", "Powerful performance for work and study", "₹54,999", "💻"},
        {"Wireless Headphones", "Immersive sound, all-day comfort", "₹2,499", "🎧"},
        {"Smart Watch", "Track your day and stay connected", "₹3,999", "⌚"},
        {"Mechanical Keyboard", "A satisfying typing experience", "₹4,499", "⌨️"}
    };
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ShopEase | Stateful Shopping Cart</title>
    <style>
        :root {
            --ink: #172033;
            --muted: #687386;
            --brand: #5b5ce2;
            --brand-dark: #4546c8;
            --surface: #ffffff;
            --page: #f5f6fb;
            --line: #e8eaf2;
            --success: #16865b;
        }
        * { box-sizing: border-box; }
        body {
            margin: 0;
            color: var(--ink);
            background: var(--page);
            font-family: Inter, ui-sans-serif, system-ui, -apple-system, "Segoe UI", sans-serif;
        }
        .topbar {
            height: 72px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 max(6vw, 22px);
            background: var(--surface);
            border-bottom: 1px solid var(--line);
        }
        .logo { font-size: 22px; font-weight: 800; letter-spacing: -1px; }
        .logo span { color: var(--brand); }
        .cart-pill {
            background: #f0f0ff;
            color: var(--brand-dark);
            border-radius: 999px;
            padding: 10px 15px;
            font-weight: 700;
            font-size: 14px;
        }
        .hero {
            padding: 54px 6vw 38px;
            background: linear-gradient(115deg, #ececff, #f8f8ff 58%, #e9f4ff);
        }
        .eyebrow {
            color: var(--brand-dark);
            text-transform: uppercase;
            letter-spacing: 2px;
            font-size: 11px;
            font-weight: 800;
        }
        h1 {
            margin: 12px 0 10px;
            max-width: 650px;
            font-size: clamp(32px, 5vw, 48px);
            line-height: 1.08;
            letter-spacing: -2px;
        }
        .hero p { margin: 0; color: var(--muted); font-size: 16px; }
        .layout {
            width: min(1180px, 88%);
            margin: 36px auto 70px;
            display: grid;
            grid-template-columns: minmax(0, 1fr) 340px;
            gap: 26px;
            align-items: start;
        }
        .section-heading {
            display: flex;
            align-items: end;
            justify-content: space-between;
            margin: 0 0 18px;
        }
        h2 { margin: 0; font-size: 23px; letter-spacing: -.6px; }
        .sub { color: var(--muted); font-size: 13px; }
        .products {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 17px;
        }
        .product, .cart-card {
            background: var(--surface);
            border: 1px solid var(--line);
            border-radius: 17px;
            box-shadow: 0 8px 24px rgba(25, 35, 70, .035);
        }
        .product { padding: 20px; }
        .product-art {
            height: 112px;
            display: grid;
            place-items: center;
            background: #f5f5ff;
            border-radius: 12px;
            font-size: 54px;
            margin-bottom: 17px;
        }
        .product h3 { margin: 0 0 7px; font-size: 17px; }
        .product p { min-height: 38px; margin: 0 0 17px; color: var(--muted); font-size: 13px; line-height: 1.5; }
        .product-bottom { display: flex; align-items: center; justify-content: space-between; gap: 8px; }
        .price { font-size: 17px; font-weight: 800; }
        button {
            border: 0;
            border-radius: 9px;
            padding: 10px 13px;
            color: white;
            background: var(--brand);
            font-weight: 700;
            cursor: pointer;
            transition: background .15s, transform .15s;
        }
        button:hover { background: var(--brand-dark); transform: translateY(-1px); }
        .cart-card { padding: 22px; position: sticky; top: 20px; }
        .cart-title { display: flex; align-items: center; justify-content: space-between; margin-bottom: 18px; }
        .cart-title h2 { font-size: 20px; }
        .count {
            display: grid; place-items: center;
            min-width: 27px; height: 27px; padding: 0 7px;
            border-radius: 50px; background: #f0f0ff; color: var(--brand-dark);
            font-size: 12px; font-weight: 800;
        }
        .cart-list { list-style: none; margin: 0; padding: 0; }
        .cart-list li { padding: 12px 0; border-bottom: 1px solid var(--line); font-size: 14px; }
        .empty {
            padding: 22px 12px; text-align: center;
            color: var(--muted); background: #fafaff; border-radius: 12px;
            font-size: 13px; line-height: 1.6;
        }
        .cart-actions { margin-top: 17px; display: flex; gap: 9px; }
        .clear {
            color: #a33c4b; background: #fff0f1;
        }
        .clear:hover { color: white; background: #b83d50; }
        .session-note {
            margin-top: 17px; padding: 12px;
            border-radius: 10px; background: #effaf5;
            color: var(--success); font-size: 12px; line-height: 1.5;
        }
        footer { text-align: center; padding: 0 20px 30px; color: var(--muted); font-size: 12px; }
        @media (max-width: 800px) {
            .layout { grid-template-columns: 1fr; width: min(620px, 90%); }
            .cart-card { position: static; }
        }
        @media (max-width: 480px) {
            .products { grid-template-columns: 1fr; }
            .hero { padding-top: 38px; }
            .topbar { height: 62px; }
        }
    </style>
</head>
<body>
<header class="topbar">
    <div class="logo">Shop<span>Ease.</span></div>
    <div class="cart-pill">🛒 My Cart · <%= cartCount %></div>
</header>

<section class="hero">
    <div class="eyebrow">A simple EJB demo store</div>
    <h1>Good finds.<br>One happy cart.</h1>
    <p>Add products and refresh the page. Your cart will remember them.</p>
</section>

<main class="layout">
    <section>
        <div class="section-heading">
            <h2>Featured products</h2>
            <span class="sub">Demo catalogue</span>
        </div>

        <div class="products">
            <% for (String[] product : products) { %>
                <article class="product">
                    <div class="product-art"><%= product[3] %></div>
                    <h3><%= product[0] %></h3>
                    <p><%= product[1] %></p>
                    <div class="product-bottom">
                        <span class="price"><%= product[2] %></span>
                        <form action="<%= request.getContextPath() %>/cart" method="post">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="item" value="<%= escapeHtml(product[0]) %>">
                            <button type="submit">Add to cart +</button>
                        </form>
                    </div>
                </article>
            <% } %>
        </div>
    </section>

    <aside class="cart-card">
        <div class="cart-title">
            <h2>Your cart</h2>
            <span class="count"><%= cartCount %></span>
        </div>

        <% if (items.isEmpty()) { %>
            <div class="empty">
                <div style="font-size:34px; margin-bottom:8px;">🛍️</div>
                Your cart is waiting.<br>Choose a product to get started.
            </div>
        <% } else { %>
            <ul class="cart-list">
                <% for (String item : items) { %>
                    <li>✓ &nbsp; <%= escapeHtml(item) %></li>
                <% } %>
            </ul>
            <div class="cart-actions">
                <form action="<%= request.getContextPath() %>/cart" method="post">
                    <input type="hidden" name="action" value="clear">
                    <button class="clear" type="submit">Clear cart</button>
                </form>
            </div>
        <% } %>

        <div class="session-note">
            ✓ Stateful session active<br>
            This cart belongs to your current browser session.
        </div>
    </aside>
</main>

<footer>ShopEase demo · Powered by a Jakarta EE Stateful Session Bean</footer>
</body>
</html>
