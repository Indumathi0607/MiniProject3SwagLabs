SwagLabs UI Automation (Robot Framework + Selenium)
---------------------------
Automated end-to-end UI test framework for SauceDemo (SwagLabs), built using Robot Framework and SeleniumLibrary.

Tested Features
-------------
- Full login workflow (positive + negative)
- Sorting products
- Reset app
- Add products to cart and checkout


Project Structure
--------------
project/
 - resources/
    - keywords/
          - loginpage_keywords.robot
          - inventorypage_keywords.robot
          - productpage_keywords.robot
          - cartpage_keywords.robot
          - checkoutpage_keywords.robot
          - common_keywords.robot
    - variables.robot
          
 tests/ 
    - test_login.robot
    - test_inventory.robot
          
 README.md

⚙️ Setup Instructions
1. Install Python

Python 3.10+ recommended.

2. Install dependencies
pip install robotframework
pip install robotframework-seleniumlibrary

pip install -r requirements.txt to install the plugins from requirements.txt to new project setup.


3. Run Tests 
    - robot tests/
    - Run only smoke tests: robot --include smoke tests/
    - Run using tags: robot --include smoke tests/test_inventory.robot