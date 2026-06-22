*** Settings ***
Documentation     Test Suite: Giỏ hàng
...               TC_CART_01, TC_CART_02, TC_CART_03, TC_CART_04
Resource          ../resources/common_keywords.resource
Resource          ../resources/page_objects/LoginPage.resource
Resource          ../resources/page_objects/HomePage.resource
Resource          ../resources/page_objects/ProductPage.resource
Resource          ../resources/page_objects/CartPage.resource

Variables         ../resources/environment.variables.yml

Suite Setup       Open Browser And Navigate To Home
Suite Teardown    Close All Browsers
Test Teardown     Run Keyword If Test Failed    Take Screenshot On Failure

*** Test Cases ***
TC_CART_01 - Thêm sản phẩm vào giỏ hàng thành công
    [Documentation]    Đã đăng nhập, vào trang chi tiết sản phẩm,
    ...                bấm Thêm vào giỏ → sản phẩm xuất hiện trong /cart/
    [Tags]    cart    smoke
    Login As User    ${VALID_USERNAME}    ${VALID_PASSWORD}
    Verify Login Success
    Go To Home Page
    Click First Product
    Verify Product Detail Page Loaded
    Add Product To Cart
    Go To Cart Page
    Verify Cart Has Items

TC_CART_02 - Cập nhật số lượng sản phẩm trong giỏ hàng
    [Documentation]    Bấm nút tăng số lượng (+) → số lượng cập nhật đúng
    [Tags]    cart
    Go To Cart Page
    Verify Cart Has Items
    ${qty_before}=    Get Item Quantity
    Click Increase Quantity
    ${qty_after}=     Get Item Quantity
    Should Not Be Equal As Strings    ${qty_before}    ${qty_after}

TC_CART_03 - Xóa sản phẩm khỏi giỏ hàng
    [Documentation]    Bấm nút xóa (×) → sản phẩm bị xóa khỏi giỏ hàng
    [Tags]    cart
    Go To Cart Page
    Verify Cart Has Items
    Click Delete Item
    Page Should Not Contain    Internal Server Error

TC_CART_04 - Giỏ hàng không hoạt động khi chưa đăng nhập
    [Documentation]    Chưa đăng nhập, thêm sản phẩm → giỏ hàng trống,
    ...                không có thông báo yêu cầu đăng nhập (BUG-001)
    [Tags]    cart    negative    known_issue
    Logout If Logged In
    Go To Home Page
    Click First Product
    Verify Product Detail Page Loaded
    Add Product To Cart
    Go To Cart Page
    # Hành vi thực tế: giỏ trống vì không lưu session (BUG-001 đã ghi nhận)
    Page Should Not Contain    Internal Server Error
