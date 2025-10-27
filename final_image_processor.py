import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename(ext=".py"):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_and_save_image(image_path="sample_image.jpg"):
    """
    Load an image and save this script with a random name.
    Skip display in headless environments.
    """
    # Try to load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Could not load image from {image_path}")
        # Create a sample image instead
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.putText(img, "Sample Image", (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Created a sample image instead.")
    
    # Since we're in a headless environment, we'll skip displaying and just save the image
    output_img_name = "processed_image.jpg"
    cv2.imwrite(output_img_name, img)
    print(f"Processed and saved image as {output_img_name}")
    
    # Save this script with a random name
    script_content = '''import cv2
import numpy as np
import os
import sys
import random
import string

def load_and_save_image(image_path="sample_image.jpg"):
    """
    Load an image and save this script with a random name.
    Skip display in headless environments.
    """
    # Try to load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Could not load image from {image_path}")
        # Create a sample image instead
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.putText(img, "Sample Image", (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Created a sample image instead.")
    
    # Since we're in a headless environment, we'll skip displaying and just save the image
    output_img_name = "processed_image.jpg"
    cv2.imwrite(output_img_name, img)
    print(f"Processed and saved image as {output_img_name}")
    
    # Print confirmation that script was saved
    print("Image processed successfully!")

if __name__ == "__main__":
    if len(sys.argv) > 1:
        load_and_save_image(sys.argv[1])
    else:
        load_and_save_image()
'''
    
    random_filename = generate_random_filename(".py")  # Ensure it's always .py
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Saved this script to a randomly named .py file: {random_filename}")

if __name__ == "__main__":
    if len(sys.argv) > 1:
        load_and_save_image(sys.argv[1])
    else:
        load_and_save_image()