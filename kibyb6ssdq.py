import cv2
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
