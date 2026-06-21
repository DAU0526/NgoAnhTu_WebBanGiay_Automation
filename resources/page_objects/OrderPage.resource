*** Settings ***
Documentation     Page Object - Trang Đặt hàng (/checkout/) và Lịch sử đơn hàng (/order-history/)
Resource          ../common_keywords.resource
Variables         ../locators/OrderPageLocators.py

*** Keywords ***
Go To Checkout Page
    [Documentation]    Điều hướng đến trang thanh toán
    Go To URL    /checkout/
    Wait Until Element Is Visible    ${CHECKOUT_NAME_INPUT}    timeout=${TIMEOUT}

Input Recipient Name
    [Arguments]    ${name}
    Input Text    ${CHECKOUT_NAME_INPUT}    ${name}

Input Shipping Address
    [Arguments]    ${address}
    Input Text    ${CHECKOUT_ADDRESS_INPUT}    ${address}

Input City
    [Arguments]    ${city}
    Input Text    ${CHECKOUT_CITY_INPUT}    ${city}

Input Mobile Number
    [Arguments]    ${mobile}
    Input Text    ${CHECKOUT_MOBILE_INPUT}    ${mobile}

Click Place Order Button
    Click Button    ${CHECKOUT_SUBMIT_BTN}

Fill And Submit Checkout Form
    [Documentation]    Điền đầy đủ thông tin giao hàng và đặt hàng
    [Arguments]    ${name}    ${address}    ${city}    ${mobile}
    Go To Checkout Page
    Input Recipient Name    ${name}
    Input Shipping Address  ${address}
    Input City              ${city}
    Input Mobile Number     ${mobile}
    Click Place Order Button

Verify Order Placed Successfully
    [Documentation]    Xác nhận đặt hàng thành công, redirect về trang hóa đơn
    Wait Until Location Contains    /invoice/    timeout=${TIMEOUT}
    Location Should Contain    /invoice/

Go To Order History Page
    [Documentation]    Điều hướng đến trang lịch sử đơn hàng
    Go To URL    /order-history/
    Wait Until Page Contains    Lịch Sử Đơn Hàng    timeout=${TIMEOUT}

Verify Order History Has Records
    [Documentation]    Xác nhận có ít nhất 1 đơn hàng trong lịch sử
    Wait Until Element Is Visible    ${ORDER_HISTORY_TABLE}    timeout=${TIMEOUT}
    Page Should Contain Element      ${ORDER_HISTORY_ROWS}
