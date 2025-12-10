#--------------------------- Virtual Assistant ----------------------------
# Login Page Virtual Assistant Locators
CookiesPopupAcceptButton = "xpath=//button[contains(@id,'notice-agree-button')]"
LoginSSOButton = "xpath=//div[text()='Login with Festo Single Sign-on']"

# Login Popup Virtual Assistant Locators
LoginUserIdInputBox = "xpath=//input[@type='email']"
LoginNextButton = "xpath=//input[@type='submit']"

# Login Linux Virtual Assistant Username and Password Locators
LinuxUsernameInputBox = "id=userNameInput"
LinuxPasswordInputBox = "id=passwordInput"
LinuxSubmitButton = "id=submitButton"

# Home Page Virtual Assistant Locators
UserProfileButton = "xpath=//button/i[contains(@class,'people-user')]"
LogoutButton = "xpath=//button[text()='Logout']"
SerachInput = "xpath=//div/form/div/textarea"

#SerachInput = "xpath=//div/textarea[contains(@placeholder,'ask your question')]"
SearchSendButton = "xpath=//button[@type='submit']"
ResultFeedbackIcon = "xpath=(//div[@class='feedback undefined'])[last()]"
ResultLastLink = "xpath=(//a)[last()]"
LastSubLink = "xpath=(//span[@class='urlText'])[last()]"


#--------------------------- Denodo ----------------------------
# Login Page Virtual Assistant Locators
DenodoLoginUserIdInputBox = "id=username"
DenodoLoginPasswordIdInputBox = "id=password"
DenodoSignInButton = "xpath=//button/span[text()='Sign in']/.."

# Home Page Virtual Assistant Locators
DenodoUserProfileButton = "xpath=//a[@class='has-submenu']/i"