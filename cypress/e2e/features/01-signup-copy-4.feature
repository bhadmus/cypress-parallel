Feature: Signup Feature
    As a user, I should be able to Signup

    # Scenario:A user should be able to signup successfully without referral code after filling all fields.
    #     Given I am on the home page
    #     # When I click on the homepage "Sign up" Button
    #     When I click on the "Sign up" Button
    #     Then I should see the signup form
    #     When I fill in "Ademola Bhadmus" into "#fullname" field
    #     And I fill in "Bhadoo" into "#businessname" field
    #     And I fill in the business email
    #     And I fill in "+234805898290" into "#businessphonenumber" field
    #     And I fill in "RC-682879" into "#businessRegNum" field
    #     And I click on the "Next" Button
    #     And I fill in "https://www.wearetesting.com" into "#website" field
    #     And I fill in "@testing" into "#instagramHandle" field
    #     And I fill in "@testing2" into "#twitterHandle" field
    #     And I select how I heard about mima through "Instagram"
    #     And I fill in "Test@1234" into "#password" field
    #     And I click on the "Sign Up" Button
    #     Then I should see the OTP page
    #     When I insert the OTP
    #     Then I should see the welcome page

    @focus
    Scenario Outline: A user should be able to signup successfully without referral code using any <optional-field> and <info-source>.
        Given I am on the home page
        # When I click on the homepage "Sign up" Button
        When I click on the "Sign up" Button
        Then I should see the signup form
        When I fill in "Ademola Bhadmus" into "#fullname" field
        And I fill in "Bhadoo" into "#businessname" field
        And I fill in the business email
        And I fill in "+234805898290" into "#businessphonenumber" field
        And I fill in an "<optional-field>"
        # And I fill in "RC-682879" into "#businessRegNum" field
        # And I click on the "Next" Button
        # And I fill in "https://www.wearetesting.com" into "#website" field
        # And I fill in "@testing" into "#instagramHandle" field
        # And I fill in "@testing2" into "#twitterHandle" field
        And I select how I heard about mima through "<info-source>"
        And I fill in "Test@1234" into "#password" field
        And I click on the "Sign Up" Button
        Then I should see the OTP page
        When I insert the OTP
        Then I should see the welcome page

        Examples:
            | info-source      | optional-field |
            | Webinar/Seminar  | instagram      |
            | Mima Sales Agent | website        |
            | Instagram        | twitter        |

# Examples:
#     | optional-field |
#     | instagram      |
# | website        |
