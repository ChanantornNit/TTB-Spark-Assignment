*** Variables ***
# URL and Credentials
${Url}            http://the-internet.herokuapp.com/login
${Browser}        Chrome
${Username}       tomsmith
${Not_Exist_Username}       tomholland
${Password}       SuperSecretPassword!
${Incorrect_Password}       Password!
${Delay}          0.5

# Locators
${Username_Field}         id:username
${Password_Field}         id:password
${Login_Button}           css:button[type='submit']
${Logout_Button}          css:a[href='/logout']
${Login_Message}        id:flash
${Expected_Login_Msg}     You logged into a secure area!
${Expected_Logout_Msg}    You logged out of the secure area!
${Password_Msg_Err}        Your password is invalid!
${Username_Msg_Err}        Your username is invalid!
${Title}                  css:h2
${Title_Description}      class:subheader