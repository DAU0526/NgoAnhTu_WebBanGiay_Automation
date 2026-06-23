# WebBanGiay – Automated Test Suite

## Project Overview

This repository contains an automated test suite for **WebBanGiay** — a Django-based shoe retail web application deployed on Railway. The tests are written using **Robot Framework** with **Page Object Model (POM)** architecture to ensure maintainability, reusability, and clear separation of concerns.

- **Application under test:** WebBanGiay (E-commerce web app)
- **Live URL:** https://web-production-fa88.up.railway.app
- **Total test cases:** 20
- **Total modules covered:** 7
- **Test design pattern:** Page Object Model (POM)

---

## Technology Stack

| Technology | Version | Purpose |
|---|---|---|
| Python | 3.12+ | Programming language |
| Robot Framework | 7.0 | Test automation framework |
| SeleniumLibrary | 6.3.0 | Browser automation library |
| Selenium | 4.21.0 | WebDriver core |
| Google Chrome | Latest | Test browser |
| PyYAML | 6.0.1 | Read environment variables file |

---

## Requirements

- Python 3.12 or higher
- Google Chrome browser (latest version)
- ChromeDriver (auto-managed by Selenium 4.x)
- Git

---

## Installation

**1. Clone the repository**

```bash
git clone https://github.com/DAU0526/NgoAnhTu_WebBanGiay_Automation.git
```

**2. Install dependencies**

```bash
python -m pip install -r requirements.txt
```

**3. Verify installation**

```bash
robot --version
```

---

## Project Structure

```
NgoAnhTu_WebBanGiay_Automation/
├── resources/
│   ├── common_keywords.resource          # Global setup and teardown actions
│   ├── environment.variables.yml         # Environment variables (URL, credentials)
│   ├── locators/
│   │   ├── HomePageLocators.py           # Shared locators (navbar, banner, product grid)
│   │   ├── LoginPageLocators.py          # Login page locators
│   │   ├── RegisterPageLocators.py       # Register page locators
│   │   ├── ProductPageLocators.py        # Product detail page locators
│   │   ├── CartPageLocators.py           # Cart page locators
│   │   ├── OrderPageLocators.py          # Checkout and order history locators
│   │   ├── ChatbotPageLocators.py        # Chatbot page locators
│   │   └── AdminPageLocators.py          # Admin panel locators
│   └── page_objects/
│       ├── HomePage.resource             # Home page actions and keywords
│       ├── LoginPage.resource            # Login and logout actions
│       ├── RegisterPage.resource         # Registration actions
│       ├── ProductPage.resource          # Product detail and add-to-cart actions
│       ├── CartPage.resource             # Cart management actions
│       ├── OrderPage.resource            # Checkout and order history actions
│       ├── ChatbotPage.resource          # Chatbot interaction actions
│       └── AdminPage.resource            # Admin panel actions
├── tests/
│   ├── RegisterTests.robot               # TC_REG_01 ~ TC_REG_03
│   ├── LoginTests.robot                  # TC_LOGIN_01 ~ TC_LOGIN_03
│   ├── ProductTests.robot                # TC_PROD_01 ~ TC_PROD_03
│   ├── CartTests.robot                   # TC_CART_01 ~ TC_CART_04
│   ├── OrderTests.robot                  # TC_ORDER_01 ~ TC_ORDER_03
│   ├── ChatbotTests.robot                # TC_CHAT_01 ~ TC_CHAT_02
│   └── AdminTests.robot                  # TC_ADMIN_01 ~ TC_ADMIN_02
├── results/                              # Test output (auto-generated)
├── requirements.txt
└── README.md
```

---

## Test Coverage

### 1. Register — `RegisterTests.robot`

| Test Case ID | Test Case Name | Expected Result | Status |
|---|---|---|---|
| TC_REG_01 | Đăng ký thành công với thông tin hợp lệ | Tài khoản được tạo, redirect về trang login | Pass |
| TC_REG_02 | Đăng ký thất bại khi để trống username | Hiển thị lỗi "This field is required." | Pass |
| TC_REG_03 | Đăng ký thất bại khi username đã tồn tại | Hiển thị lỗi "A user with that username already exists." | Pass |

### 2. Login — `LoginTests.robot`

| Test Case ID | Test Case Name | Expected Result | Status |
|---|---|---|---|
| TC_LOGIN_01 | Đăng nhập thành công với tài khoản hợp lệ | Redirect về trang chủ | Pass |
| TC_LOGIN_02 | Đăng nhập thất bại với mật khẩu sai | Hiển thị thông báo lỗi, ở lại trang login | Pass |
| TC_LOGIN_03 | Đăng xuất thành công | Redirect về trang login, session bị xóa | Pass |

### 3. Product — `ProductTests.robot`

| Test Case ID | Test Case Name | Expected Result | Status |
|---|---|---|---|
| TC_PROD_01 | Xem danh sách sản phẩm trên trang chủ | Hiển thị banner, danh sách sản phẩm với ảnh, tên, giá | Pass |
| TC_PROD_02 | Xem chi tiết sản phẩm | Hiển thị trang chi tiết với ảnh, tên, giá và nút thêm vào giỏ | Pass |
| TC_PROD_03 | Lọc sản phẩm theo danh mục | Hiển thị đúng sản phẩm thuộc danh mục được chọn | Pass |

### 4. Cart — `CartTests.robot`

| Test Case ID | Test Case Name | Expected Result | Status |
|---|---|---|---|
| TC_CART_01 | Thêm sản phẩm vào giỏ hàng thành công | Sản phẩm xuất hiện trong giỏ hàng | Pass |
| TC_CART_02 | Cập nhật số lượng sản phẩm trong giỏ hàng | Số lượng và tổng tiền được cập nhật đúng | Pass |
| TC_CART_03 | Xóa sản phẩm khỏi giỏ hàng | Sản phẩm bị xóa khỏi giỏ hàng | Pass |
| TC_CART_04 | Giỏ hàng không hoạt động khi chưa đăng nhập | Yêu cầu đăng nhập hoặc lưu tạm vào session | **Fail** |

> **BUG-1 (TC_CART_04):** Hệ thống không lưu sản phẩm vào giỏ hàng khi chưa đăng nhập và không hiển thị thông báo yêu cầu đăng nhập.

### 5. Order — `OrderTests.robot`

| Test Case ID | Test Case Name | Expected Result | Status |
|---|---|---|---|
| TC_ORDER_01 | Thanh toán đơn hàng thành công | Đặt hàng thành công, redirect về trang hóa đơn | Pass |
| TC_ORDER_02 | Thanh toán thất bại khi thiếu địa chỉ | Hiển thị lỗi validation, không cho đặt hàng | **Fail** |
| TC_ORDER_03 | Xem lịch sử đơn hàng | Hiển thị danh sách đơn hàng với trạng thái | Pass |

> **BUG-2 (TC_ORDER_02):** Hệ thống không validate trường địa chỉ, vẫn cho phép đặt hàng khi để trống địa chỉ.

### 6. Chatbot — `ChatbotTests.robot`

| Test Case ID | Test Case Name | Expected Result | Status |
|---|---|---|---|
| TC_CHAT_01 | Chatbot phản hồi khi hỏi về sản phẩm | Gợi ý sản phẩm phù hợp theo yêu cầu | **Fail** |
| TC_CHAT_02 | Chatbot xử lý câu hỏi ngoài chủ đề | Trả lời lịch sự, hướng về chủ đề mua sắm | **Fail** |

> **BUG-3 (TC_CHAT_01):** Chatbot hiển thị toàn bộ danh sách sản phẩm thay vì lọc theo yêu cầu người dùng.  
> **BUG-4 (TC_CHAT_02):** Chatbot chỉ phản hồi cứng nhắc theo kịch bản cố định, không nhận diện được câu hỏi ngoài chủ đề.

### 7. Admin — `AdminTests.robot`

| Test Case ID | Test Case Name | Expected Result | Status |
|---|---|---|---|
| TC_ADMIN_01 | Admin thêm sản phẩm mới thành công | Sản phẩm được tạo và hiển thị trong danh sách | Pass |
| TC_ADMIN_02 | Admin duyệt đơn hàng thành công | Trạng thái đơn hàng cập nhật thành "Đã duyệt" | Pass |

---

## Test Summary

| Module | Total | Pass | Fail |
|---|---|---|---|
| Register | 3 | 3 | 0 |
| Login | 3 | 3 | 0 |
| Product | 3 | 3 | 0 |
| Cart | 4 | 3 | 1 |
| Order | 3 | 2 | 1 |
| Chatbot | 2 | 0 | 2 |
| Admin | 2 | 2 | 0 |
| **Total** | **20** | **16** | **4** |

---

## Running Tests

```bash
# Run all 20 test cases
robot --outputdir results tests/

# Run a specific module
robot --outputdir results tests/RegisterTests.robot
robot --outputdir results tests/LoginTests.robot
robot --outputdir results tests/ProductTests.robot
robot --outputdir results tests/CartTests.robot
robot --outputdir results tests/OrderTests.robot
robot --outputdir results tests/ChatbotTests.robot
robot --outputdir results tests/AdminTests.robot

# Run only smoke tests
robot --outputdir results --include smoke tests/

# Exclude known bugs
robot --outputdir results --exclude known_issue tests/
```

---

## Viewing Results

After running, open the following files in your browser:

- `results/report.html` — overall Pass/Fail summary
- `results/log.html` — detailed step-by-step log with screenshots on failure

Author: Ngô Anh Tú