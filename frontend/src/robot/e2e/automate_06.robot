*** Settings ***
Documentation    Test cases for Simple Cipher function
Library          ../../python/simple_cipher_06.py

*** Test Cases ***
TC01 - Basic Example From Problem Description
    [Documentation]    Test with the example provided: VTAOG with k=2 should return TRYME
    [Tags]    basic    example
    ${result}=    simple_cipher_06.simpleCipher    VTAOG    2
    Should Be Equal    ${result}    TRYME

TC02 - Single Character Decryption
    [Documentation]    Test decryption of a single character
    [Tags]    basic    boundary
    ${result}=    simple_cipher_06.simpleCipher    C    2
    Should Be Equal    ${result}    A

TC03 - Zero Shift
    [Documentation]    Test with k=0, string should remain unchanged
    [Tags]    basic    edge
    ${result}=    simple_cipher_06.simpleCipher    HELLO    0
    Should Be Equal    ${result}    HELLO

TC04 - Full Alphabet Shift
    [Documentation]    Test with k=26, should return same string (full rotation)
    [Tags]    edge    rotation
    ${result}=    simple_cipher_06.simpleCipher    TESTING    26
    Should Be Equal    ${result}    TESTING

TC05 - Wrap Around At Beginning
    [Documentation]    Test wrapping when going past 'A' (A-1=Z, B-2=Z)
    [Tags]    boundary    wraparound
    ${result}=    simple_cipher_06.simpleCipher    ABC    3
    Should Be Equal    ${result}    XYZ

TC06 - Large Shift Value
    [Documentation]    Test with shift larger than 26
    [Tags]    edge    large_value
    ${result}=    simple_cipher_06.simpleCipher    HELLO    28
    Should Be Equal    ${result}    FCJJM
    [Teardown]    Log    k=28 is equivalent to k=2 (28 % 26 = 2)

TC07 - All Same Letters
    [Documentation]    Test string with repeated same character
    [Tags]    basic
    ${result}=    simple_cipher_06.simpleCipher    AAAAA    5
    Should Be Equal    ${result}    VVVVV

TC08 - Maximum Shift Within Alphabet
    [Documentation]    Test with k=25 (almost full rotation)
    [Tags]    boundary
    ${result}=    simple_cipher_06.simpleCipher    BANANA    25
    Should Be Equal    ${result}    CBOBOB

TC09 - Long String Decryption
    [Documentation]    Test with a longer encrypted message
    [Tags]    stress
    ${result}=    simple_cipher_06.simpleCipher    KHOORPAALJHHNSLKFGQ    3
    Should Be Equal    ${result}    HELLOMXXIGEEKPIHCDN

TC10 - All Z Characters
    [Documentation]    Test edge case with all Z's
    [Tags]    boundary    edge
    ${result}=    simple_cipher_06.simpleCipher    ZZZZ    1
    Should Be Equal    ${result}    YYYY

TC11 - Alphabet In Order
    [Documentation]    Test complete alphabet
    [Tags]    comprehensive
    ${result}=    simple_cipher_06.simpleCipher    ABCDEFGHIJKLMNOPQRSTUVWXYZ    1
    Should Be Equal    ${result}    ZABCDEFGHIJKLMNOPQRSTUVWXY

TC12 - Shift By 13 (ROT13 Equivalent)
    [Documentation]    Test with k=13, similar to ROT13 cipher
    [Tags]    special
    ${result}=    simple_cipher_06.simpleCipher    URYYBJBEYQ    13
    Should Be Equal    ${result}    HELLOWORLD

TC13 - Empty String Edge Case
    [Documentation]    Test behavior with empty string
    [Tags]    edge    negative
    ${result}=    simple_cipher_06.simpleCipher    ${EMPTY}    5
    Should Be Equal    ${result}    ${EMPTY}

TC14 - Palindrome Pattern
    [Documentation]    Test with palindromic pattern
    [Tags]    pattern
    ${result}=    simple_cipher_06.simpleCipher    ABCBA    1
    Should Be Equal    ${result}    ZABAZ

TC15 - Consecutive Letters Backward
    [Documentation]    Test shifting consecutive letters
    [Tags]    pattern
    ${result}=    simple_cipher_06.simpleCipher    DCBA    1
    Should Be Equal    ${result}    CBAZ