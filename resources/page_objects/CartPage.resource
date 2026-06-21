*** Settings ***
Documentation     Page Object - Trang Giỏ hàng (/cart/)
Resource          ../common_keywords.resource
Variables         ../locators/CartPageLocators.py

*** Keywords ***
Go To Cart Page
    [Documentation]    Điều hướng đến trang giỏ hàng
    Go To URL    /cart/
    Wait Until Page Contains Element    css:body    timeout=${TIMEOUT}

Verify Cart Has Items
    [Documentation]    Xác nhận giỏ hàng có ít nhất 1 sản phẩm
    Wait Until Element Is Visible    ${CART_ITEMS}    timeout=${TIMEOUT}
    ${count}=    Get Element Count    ${CART_ITEMS}
    Should Be True    ${count} > 0

Verify Cart Is Empty
    [Documentation]    Xác nhận giỏ hàng không có sản phẩm
    Page Should Not Contain Element    ${CART_ITEMS}

Get Item Quantity
    [Documentation]    Lấy số lượng hiện tại của sản phẩm trong giỏ
    ${qty}=    Get Text    ${CART_QTY_NUMBER}
    RETURN    ${qty}

Click Increase Quantity
    [Documentation]    Bấm nút tăng số lượng (+)
    Click Element    ${CART_BTN_INCREASE}
    Sleep    1s
    Reload Page
    Wait Until Page Contains Element    css:body    timeout=${TIMEOUT}

Click Decrease Quantity
    [Documentation]    Bấm nút giảm số lượng (−)
    Click Element    ${CART_BTN_DECREASE}
    Sleep    1s
    Reload Page

Click Delete Item
    [Documentation]    Bấm nút xóa sản phẩm khỏi giỏ
    Click Element    ${CART_BTN_DELETE}
    Sleep    1s
    Reload Page
