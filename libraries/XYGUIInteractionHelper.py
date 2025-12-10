import pytesseract
import pyautogui
import time
from PIL import Image

#pytesseract.pytesseract.tesseract_cmd = r'C:\Users\IN0JNYK\AppData\Local\Programs\Tesseract-OCR\tesseract.exe'

class XYGUIInteractionHelper:
    def __init__(self):
        print("XYGUIInteractionHelper Library Loaded")
    
    def move_mouse_to(self, x, y, duration=0.5):
        pyautogui.moveTo(int(x), int(y), duration=float(duration))
    
    
    def click_at(self, x, y):
        pyautogui.click(int(x), int(y))
    
    
    def type_text(self, text):
        pyautogui.write(text, interval=0.05)
    
    
    def press_key(self, key):
        pyautogui.press(key)
    
    
    def wait(self, seconds):
        time.sleep(float(seconds))
    
 

    def press_key(self, key):
        pyautogui.press(key)
    
    #def press_enter(self):
    #    pyautogui.press('enter')
 
       
    def wait_until_text_appears(self, expected_text, region=None, timeout=15, interval=0.5):
        if isinstance(region, str):
            region = tuple(map(int, region.split(',')))

        end_time = time.time() + float(timeout)
        while time.time() < end_time:
            screenshot = pyautogui.screenshot(region=region)
            text = pytesseract.image_to_string(screenshot)
            if expected_text.lower() in text.lower():
                return
            time.sleep(interval)

        raise AssertionError(f"Text '{expected_text}' not found in region {region} within {timeout} seconds.")



