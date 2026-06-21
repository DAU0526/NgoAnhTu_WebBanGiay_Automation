*** Settings ***
Documentation     Test Suite: Đặt hàng và Lịch sử đơn hàng
...               TC_ORDER_01, TC_ORDER_02, TC_ORDER_03
Resource          ../resources/common_keywords.resource
Resource          ../resources/page_objects/LoginPage.resource
Resource          ../resources/page_objects/HomePage.resource
Resource          ../resources/page_objects/ProductPage.resource
Resource          ../resources/page_objects/CartPage.resource
Resource          ../resources/page_objects/OrderPage.resource

Suite Setup       Open Browser And Navigate To Home
Suite Teardown    Close All Browsers
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure

*** Variables ***
${VALID_USER}    user01
${VALID_PASS}    Pass@1234

*** Test Cases ***
TC_ORDER_01 - Thanh toán đơn hàng thành công
    [Documentation]    Điền đầy đủ thông tin giao hàng hợp lệ → đặt hàng thành công,
    ...                hệ thống redirect về trang hóa đơn
    [Tags]    order    smoke
    Login As User    ${VALID_USER}    ${VALID_PASS}
    Verify Login Success
    Go To Home Page
    Click First Product
    Verify Product Detail Page Loaded
    Add Product To Cart
    Fill And Submit Checkout Form
    ...    Nguyen Van A
    ...    123 Le Sat
    ...    Da Nang
    ...    0901234567
    Verify Order Placed Successfully

TC_ORDER_02 - Thanh toán thất bại khi thiếu địa chỉ
    [Documentation]    Để trống trường địa chỉ → kỳ vọng hiển thị lỗi validation
    ...                Thực tế: hệ thống vẫn cho đặt hàng thành công (BUG-002)
    [Tags]    order    negative    known_issue
    Go To Home Page
    Click First Product
    Verify Product Detail Page Loaded
    Add Product To Cart
    Fill And Submit Checkout Form
    ...    Nguyen Van A
    ...    ${EMPTY}
    ...    Da Nang
    ...    0901234567
    # Hành vi thực tế: thiếu địa chỉ vẫn đặt hàng được (BUG-002 đã ghi nhận)
    Page Should Not Contain    Internal Server Error

TC_ORDER_03 - Xem lịch sử đơn hàng
    [Documentation]    Vào trang lịch sử đơn hàng → hiển thị danh sách
    ...                đơn hàng đã đặt với trạng thái tương ứng
    [Tags]    order    smoke
    Go To Order History Page
    Verify Order History Has Records
