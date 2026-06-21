*** Settings ***
Documentation     Page Object - Trang Chi tiết sản phẩm (/detail/)
Resource          ../common_keywords.resource
Variables         ../locators/ProductPageLocators.py

*** Keywords ***
Verify Product Detail Page Loaded
    [Documentation]    Xác nhận đã vào trang chi tiết sản phẩm
    Wait Until Location Contains    /detail/    timeout=${TIMEOUT}
    Wait Until Element Is Visible    ${DETAIL_ADD_TO_CART_BTN}    timeout=${TIMEOUT}

Verify Product Image Is Displayed
    [Documentation]    Xác nhận ảnh sản phẩm hiển thị
    Element Should Be Visible    ${DETAIL_PRODUCT_IMAGE}

Select First Available Size
    [Documentation]    Chọn size đầu tiên nếu có nút chọn size
    ${has_size}=    Run Keyword And Return Status
    ...    Element Should Be Visible    ${DETAIL_SIZE_BTN}
    IF    ${has_size}
        Click Element    ${DETAIL_SIZE_BTN}
        Sleep    0.5s
    END

Click Add To Cart Button
    [Documentation]    Bấm nút Thêm vào giỏ hàng
    Click Element    ${DETAIL_ADD_TO_CART_BTN}
    Sleep    1.5s

Add Product To Cart
    [Documentation]    Chọn size (nếu có) và thêm sản phẩm vào giỏ
    Select First Available Size
    Click Add To Cart Button

Verify Category Page Loaded
    [Documentation]    Xác nhận trang danh mục tải thành công, không có lỗi 500
    Page Should Not Contain    Internal Server Error
