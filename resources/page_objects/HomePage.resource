*** Settings ***
Documentation     Page Object - Trang Chủ (/) và các actions dùng chung trên navbar
Resource          ../common_keywords.resource
Variables         ../locators/HomePageLocators.py

*** Keywords ***
Go To Home Page
    [Documentation]    Điều hướng về trang chủ
    Go To URL    /
    Wait Until Element Is Visible    ${BANNER_CAROUSEL}    timeout=${TIMEOUT}

Verify Home Page Loaded
    [Documentation]    Xác nhận trang chủ tải thành công
    Page Should Not Contain    Internal Server Error

Verify Banner Is Displayed
    [Documentation]    Xác nhận banner carousel hiển thị ảnh
    Element Should Be Visible    ${BANNER_ACTIVE_IMAGE}

Verify Product Grid Is Displayed
    [Documentation]    Xác nhận có sản phẩm hiển thị trên trang chủ
    Wait Until Element Is Visible    ${PRODUCTS_GRID}    timeout=${TIMEOUT}
    ${count}=    Get Element Count    ${PRODUCT_CARDS}
    Should Be True    ${count} > 0
    RETURN    ${count}

Click First Product
    [Documentation]    Bấm vào sản phẩm đầu tiên trong grid
    Wait Until Element Is Visible    ${PRODUCT_FIRST_LINK}    timeout=${TIMEOUT}
    Click Element    ${PRODUCT_FIRST_LINK}

Search Via Navbar
    [Documentation]    Tìm kiếm sản phẩm qua thanh tìm kiếm trên navbar
    [Arguments]    ${keyword}
    Wait Until Element Is Visible    ${NAVBAR_SEARCH_INPUT}    timeout=${TIMEOUT}
    Input Text      ${NAVBAR_SEARCH_INPUT}    ${keyword}
    Click Element   ${NAVBAR_SEARCH_BTN}
    Wait Until Location Contains    /search/    timeout=${TIMEOUT}

Filter By Category
    [Documentation]    Lọc sản phẩm theo slug danh mục
    [Arguments]    ${slug}
    Go To URL    /category/?category=${slug}
    Wait Until Page Contains Element    css:body    timeout=${TIMEOUT}
    Page Should Not Contain    Internal Server Error
