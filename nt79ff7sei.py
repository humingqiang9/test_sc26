import cv2
import numpy as np

# Load an image
image = cv2.imread('test_image.jpg')

if image is not None:
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # NOTE: In a headless environment, we can't display the image window
    # So we'll skip the display part but keep the code for environments that support it
    
    # If running in an environment with GUI support, uncomment the following lines:
    # cv2.imshow('Loaded Image', image)
    # print("Press any key to close the image window...")
    # cv2.waitKey(0)
    # cv2.destroyAllWindows()
    
    # Generate a random filename for output
    import random
    import string
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"{{random_name}}.jpg"
    
    # Save the image with random name
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Image saved successfully as: {output_path}")
    else:
        print("Error: Could not save the image")
else:
    print("Error: Could not load image")
