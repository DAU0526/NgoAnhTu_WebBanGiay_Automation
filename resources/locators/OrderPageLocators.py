# ──────────────────────────────────────────────────────────────────
# OrderPageLocators.py
# Locators của trang Checkout (/checkout/) và Order History (/order-history/)
# ──────────────────────────────────────────────────────────────────

# ── Checkout Page ─────────────────────────────────────────────────
CHECKOUT_NAME_INPUT     = "css:input[name='name']"
CHECKOUT_ADDRESS_INPUT  = "css:input[name='address']"
CHECKOUT_CITY_INPUT     = "css:input[name='city']"
CHECKOUT_MOBILE_INPUT   = "css:input[name='mobile']"
CHECKOUT_NOTE_INPUT     = "css:input[name='note']"
CHECKOUT_SUBMIT_BTN     = "css:button.btn-order"

# ── Order History Page ────────────────────────────────────────────
ORDER_HISTORY_TITLE     = "css:h1.text-center"
ORDER_HISTORY_TABLE     = "css:table"
ORDER_HISTORY_ROWS      = "css:table tbody tr"
ORDER_EMPTY_MSG         = "css:p.text-muted"
