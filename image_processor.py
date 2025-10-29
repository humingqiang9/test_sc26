import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.png'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Load an image
    image_path = 'test_image.png'
    if not os.path.exists(image_path):
        print(f"Image {image_path} does not exist. Creating a test image...")
        # Create a simple test image (a blue square)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[50:250, 50:250] = [255, 0, 0]  # Blue square
        cv2.imwrite(image_path, img)
    
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Could not load image from {image_path}")
        return
    
    # Skip displaying image in headless environments
    print("Image loaded successfully (skipping display in headless environment)")
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename('.png')
    cv2.imwrite(random_filename, img)
    print(f"Image saved as {random_filename}")

if __name__ == "__main__":
    main()