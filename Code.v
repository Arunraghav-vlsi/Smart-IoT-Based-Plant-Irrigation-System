# 1️⃣ Install & import packages
!pip install -q opencv-python matplotlib

import cv2
import numpy as np
import matplotlib.pyplot as plt
from google.colab import files
# 2️⃣ Upload a leaf image
print("📷 Please upload a photo of the leaf")
uploaded = files.upload()

img_path = list(uploaded.keys())[0]
img = cv2.imread(img_path)
img_rgb = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)

plt.imshow(img_rgb)
plt.title("Uploaded Leaf")
plt.axis("off")
plt.show()

# ---------------------------------------------------------
# 3️⃣ Dummy infection-level detector
#    (Replace this part with your ML model later)
# ---------------------------------------------------------
# → We just check how many brown pixels are present
hsv = cv2.cvtColor(img_rgb, cv2.COLOR_RGB2HSV)
brown_mask = cv2.inRange(hsv, (5, 40, 20), (20, 255, 200))
infection_ratio = brown_mask.sum() / (255 * brown_mask.size)

# classify severity
if infection_ratio < 0.02:
    level = "Healthy"
    pesticide = "None"
    dose = "0%"
    timing = "No spray needed"
elif infection_ratio < 0.07:
    level = "Mild infection"
    pesticide = "Organic neem spray"
    dose = "1–2%"
    timing = "Spray early morning"
elif infection_ratio < 0.15:
    level = "Moderate infection"
    pesticide = "Copper-based fungicide"
    dose = "3–4%"
    timing = "Spray morning or evening"
else:
    level = "Severe infection"
    pesticide = "Systemic pesticide"
    dose = "5%"
    timing = "Immediate spray; repeat after 7 days"

# 4️⃣ Show result
print("====================================")
print(f"📝 Infection level : {level}")
print(f"💧 Recommended pesticide : {pesticide}")
print(f"📌 Dosage : {dose}")
print(f"⏰ Spray timing : {timing}")
print("====================================")
