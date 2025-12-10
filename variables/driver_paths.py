import os

try:
    # webdriver-manager will download a ChromeDriver that matches installed Chrome
    from webdriver_manager.chrome import ChromeDriverManager
    CHROME_DRIVER_PATH = ChromeDriverManager().install()
except Exception:
    # Fallback: use environment variable or a common default path
    CHROME_DRIVER_PATH = os.environ.get('CHROME_DRIVER_PATH', r'C:/Program Files/Leapwork/Studio/chromedriver.exe')
