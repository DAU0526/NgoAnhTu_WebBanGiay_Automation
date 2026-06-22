*** Settings ***
Documentation     Global/Shared setup and teardown actions
Library           SeleniumLibrary    run_on_failure=Nothing
Library           Collections
Library           String

*** Variables ***
${BASE_URL}     https://web-production-fa88.up.railway.app
${BROWSER}      chrome
${TIMEOUT}      15s
${DELAY}        0
${HEADLESS}     ${False}

*** Keywords ***
Open Browser And Navigate To Home
    [Documentation]    Mở trình duyệt, tối đa hóa cửa sổ và điều hướng về trang chủ
    ${options}=    Evaluate    selenium.webdriver.ChromeOptions()    selenium
    Call Method    ${options}    add_argument    --disable-notifications
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage
    IF    '${HEADLESS}' == 'True'
        Call Method    ${options}    add_argument    --headless=new
        Call Method    ${options}    add_argument    --window-size=1920,1080
    END
    Open Browser    ${BASE_URL}    ${BROWSER}    options=${options}
    Maximize Browser Window
    Set Selenium Speed      ${DELAY}
    Set Selenium Timeout    ${TIMEOUT}

Close All Browsers
    [Documentation]    Đóng tất cả trình duyệt sau khi chạy xong suite
    Close All Browsers

Go To URL
    [Documentation]    Điều hướng đến đường dẫn tương đối
    [Arguments]    ${path}
    Go To    ${BASE_URL}${path}

Take Screenshot On Failure
    [Documentation]    Không chụp màn hình khi test case thất bại
    No Operation

Logout If Logged In
    [Documentation]    Đăng xuất nếu đang có phiên đăng nhập
    ${logged_in}=    Run Keyword And Return Status
    ...    Page Should Contain Element    css:a[href*="logout"]
    IF    ${logged_in}
        Go To URL    /logout/
    END
