# ShopEasy - E-commerce QA Automation Project

## Requirements
- Python 3.10+
- Google Chrome
- Internet connection for pip installation and Selenium Manager driver setup

## Install
```bash
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

## Start the application
From the project root, Terminal 1:
```bash
python app.py
```
Expected: `ShopEasy running at http://127.0.0.1:8000`

Keep Terminal 1 open. This app uses Python's built-in ThreadingHTTPServer (no Flask).

## Verify server
In Terminal 2:
```bash
curl.exe http://127.0.0.1:8000/health
```
Expected JSON: `{"status":"ok","application":"ShopEasy"}`

Open `http://127.0.0.1:8000/` in Chrome.

## Run UI tests (10)
```bash
robot -d Results TestCases/UI/Product_UI.robot
```

## Run API tests (10)
```bash
robot -d Results TestCases/API/Product_Cart_Order_API.robot
```

## Run database tests (10)
Start the app once first (to initialize the database), then:
```bash
robot -d Results TestCases/Database/Product_DB.robot
```

## Reports
Open `Results/report.html` and `Results/log.html`.

## Notes and known demo scope
- Local demo/training app, not a production e-commerce system.
- UI suite tests home and product catalogue display. The UI Add to Cart buttons are visual placeholders; cart mutation is covered through API tests.
- API test users use unique email addresses and can be rerun only after changing emails or deleting `ecommerce.db` while the server is stopped.
- The demo stores plaintext passwords only to keep the training example small. Never copy this design into production.
- DB test cases validate seeded product data and integrity conditions. They are designed to be repeatable.
- Test execution creates Robot Framework reports under Results.
