*** Settings ***
Documentation     Page Object - Trang Chatbot (/chatbot/)
Resource          ../common_keywords.resource
Variables         ../locators/ChatbotPageLocators.py

*** Keywords ***
Go To Chatbot Page
    [Documentation]    Điều hướng đến trang chatbot
    Go To URL    /chatbot/
    Wait Until Element Is Visible    ${CHATBOT_MESSAGE_INPUT}    timeout=${TIMEOUT}

Input Message
    [Documentation]    Nhập tin nhắn vào ô chat
    [Arguments]    ${message}
    Input Text    ${CHATBOT_MESSAGE_INPUT}    ${message}

Click Send Button
    [Documentation]    Bấm nút gửi tin nhắn
    Click Element    ${CHATBOT_SEND_BTN}

Send Message To Chatbot
    [Documentation]    Nhập và gửi tin nhắn đến chatbot, chờ phản hồi
    [Arguments]    ${message}
    Input Message       ${message}
    Click Send Button
    Sleep    3s

Verify Chatbot Has Replied
    [Documentation]    Xác nhận chatbot đã có ít nhất 1 tin nhắn phản hồi
    ${count}=    Get Element Count    ${CHATBOT_BOT_MSG}
    Should Be True    ${count} > 0
