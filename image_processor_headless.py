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

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display it (or save it), and save this script with a random name.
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
    
    # Try to display the image, but handle headless environments
    try:
        cv2.imshow('Image', img)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        print("Could not display image (likely running in headless environment)")
        # Save the image to file instead
        cv2.imwrite("displayed_image.jpg", img)
        print("Saved image as 'displayed_image.jpg' since display is not available")
    
    # Save this script with a random name
    script_content = '''import cv2
import numpy as np
import os
import sys
import random
import string

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display it (or save it), and save this script with a random name.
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
    
    # Try to display the image, but handle headless environments
    try:
        cv2.imshow('Image', img)
        print("Displaying image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except cv2.error:
        print("Could not display image (likely running in headless environment)")
        # Save the image to file instead
        cv2.imwrite("displayed_image.jpg", img)
        print("Saved image as 'displayed_image.jpg' since display is not available")
    
    # Print confirmation that script was saved
    print("Image displayed and processed successfully!")

if __name__ == "__main__":
    if len(sys.argv) > 1:
        load_display_save_image(sys.argv[1])
    else:
        load_display_save_image()
'''
    
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Saved this script to a randomly named file: {random_filename}")

if __name__ == "__main__":
    if len(sys.argv) > 1:
        load_display_save_image(sys.argv[1])
    else:
        load_display_save_image()