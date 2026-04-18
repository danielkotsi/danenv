import pyautogui
import time
from pynput import mouse, keyboard
import threading

target = None
running = False


# --- CLICK LOOP ---
def click_loop():
    global running, target

    while True:
        if running and target:
            pyautogui.click(target)
            print(f"clicked at {target}")
        time.sleep(10)  # interval


# --- MOUSE HANDLER ---
def on_click(x, y, button, pressed):
    global target, running

    if pressed:
        # DOUBLE CLICK DETECT (simple approximation)
        target = (x, y)
        print(f"Target set: {target}")


# --- KEYBOARD CONTROL ---
def on_press(key):
    global running

    try:
        if key.char == 's':   # START/STOP toggle
            running = not running
            print("Running:", running)

        if key.char == 'q':   # emergency quit
            print("Stopping program")
            exit()

    except:
        pass


# --- START THREADS ---
threading.Thread(target=click_loop, daemon=True).start()

mouse_listener = mouse.Listener(on_click=on_click)
keyboard_listener = keyboard.Listener(on_press=on_press)

mouse_listener.start()
keyboard_listener.start()

mouse_listener.join()
keyboard_listener.join()
