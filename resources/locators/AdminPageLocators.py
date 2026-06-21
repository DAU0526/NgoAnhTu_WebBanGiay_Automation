# ──────────────────────────────────────────────────────────────────
# AdminPageLocators.py
# Locators của trang Quản trị Admin (/admin/)
# ──────────────────────────────────────────────────────────────────

# ── Admin Login ───────────────────────────────────────────────────
ADMIN_USERNAME_INPUT    = "css:input[name='username']"
ADMIN_PASSWORD_INPUT    = "css:input[name='password']"
ADMIN_LOGIN_BTN         = "css:input[type='submit']"

# ── Add Product ───────────────────────────────────────────────────
ADMIN_PRODUCT_NAME      = "css:input[name='name']"
ADMIN_PRODUCT_PRICE     = "css:input[name='price']"
ADMIN_SAVE_BTN          = "css:input[name='_save']"
ADMIN_RESULT_LIST       = "css:#result_list"

# ── Approve Order ─────────────────────────────────────────────────
ADMIN_FIRST_ROW_CB      = "css:#result_list tbody tr:first-child input[type='checkbox']"
ADMIN_ACTION_SELECT     = "css:select[name='action']"
ADMIN_ACTION_SUBMIT     = "css:button[name='index']"
