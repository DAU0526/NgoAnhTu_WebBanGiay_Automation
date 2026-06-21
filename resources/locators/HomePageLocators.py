# ──────────────────────────────────────────────────────────────────
# HomePageLocators.py
# Locators dùng chung trên toàn trang (Navbar, Search, Banner)
# Các phần tử này nằm trong base.html nên xuất hiện ở mọi trang
# ──────────────────────────────────────────────────────────────────

# ── Navbar ────────────────────────────────────────────────────────
NAVBAR_SEARCH_INPUT     = "id:searchInput"
NAVBAR_SEARCH_BTN       = "css:.nav-search button"
NAVBAR_CART_LINK        = "css:a[href*='cart']"

# ── Banner / Hero Carousel ────────────────────────────────────────
BANNER_CAROUSEL         = "id:heroCarousel"
BANNER_ACTIVE_IMAGE     = "css:.carousel-item.active img"

# ── Category Section ──────────────────────────────────────────────
CATEGORY_CARDS          = "css:.cat-card"

# ── Product Grid (Home) ───────────────────────────────────────────
PRODUCTS_GRID           = "css:.products-grid"
PRODUCT_CARDS           = "css:.product-card"
PRODUCT_FIRST_LINK      = "css:.products-grid a:first-child"
PRODUCT_CARD_TITLE      = "css:.product-card h5"
PRODUCT_CARD_PRICE      = "css:.product-card .price"
PRODUCT_CARD_IMAGE      = "css:.product-card img"
