*** Settings ***
Documentation     Page Object - Trang Quản trị Admin (/admin/)
Resource          ../common_keywords.resource
Variables         ../locators/AdminPageLocators.py

*** Keywords ***
Go To Admin Login Page
    [Documentation]    Điều hướng đến trang đăng nhập admin
    Go To URL    /admin/login/
    Wait Until Element Is Visible    ${ADMIN_USERNAME_INPUT}    timeout=${TIMEOUT}

Input Admin Username
    [Arguments]    ${username}
    Input Text    ${ADMIN_USERNAME_INPUT}    ${username}

Input Admin Password
    [Arguments]    ${password}
    Input Text    ${ADMIN_PASSWORD_INPUT}    ${password}

Click Admin Login Button
    Click Element    ${ADMIN_LOGIN_BTN}

Login As Admin
    [Documentation]    Đăng nhập với tài khoản admin
    [Arguments]    ${username}    ${password}
    Go To Admin Login Page
    Input Admin Username    ${username}
    Input Admin Password    ${password}
    Click Admin Login Button
    Wait Until Location Contains    /admin/    timeout=${TIMEOUT}

Go To Add Product Page
    [Documentation]    Điều hướng đến trang thêm sản phẩm mới
    Go To URL    /admin/app/product/add/
    Wait Until Element Is Visible    ${ADMIN_PRODUCT_NAME}    timeout=${TIMEOUT}

Input Product Name
    [Arguments]    ${name}
    Input Text    ${ADMIN_PRODUCT_NAME}    ${name}

Input Product Price
    [Arguments]    ${price}
    Input Text    ${ADMIN_PRODUCT_PRICE}    ${price}

Click Save Product Button
    Click Element    ${ADMIN_SAVE_BTN}

Add New Product
    [Documentation]    Thêm sản phẩm mới qua trang admin
    [Arguments]    ${name}    ${price}
    Go To Add Product Page
    Input Product Name     ${name}
    Input Product Price    ${price}
    Click Save Product Button

Verify Product Created
    [Documentation]    Xác nhận sản phẩm vừa tạo xuất hiện trong danh sách
    [Arguments]    ${name}
    Wait Until Location Contains    /admin/app/product/    timeout=${TIMEOUT}
    Page Should Contain    ${name}

Go To Order Admin Page
    [Documentation]    Điều hướng đến trang quản lý đơn hàng
    Go To URL    /admin/app/order/
    Wait Until Element Is Visible    ${ADMIN_RESULT_LIST}    timeout=${TIMEOUT}

Select First Order
    [Documentation]    Chọn checkbox của đơn hàng đầu tiên
    Click Element    ${ADMIN_FIRST_ROW_CB}

Choose Approve Action
    [Documentation]    Chọn action duyệt đơn hàng và bấm thực hiện
    Select From List By Label    ${ADMIN_ACTION_SELECT}    Duyệt các đơn hàng đã chọn
    Click Button    ${ADMIN_ACTION_SUBMIT}

Verify Order Approved
    [Documentation]    Xác nhận thông báo duyệt đơn hàng thành công
    Wait Until Page Contains    đã được duyệt    timeout=${TIMEOUT}
