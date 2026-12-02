# Google Landmark Recognition

A deep learning computer vision project built using TensorFlow and Keras to classify images into specific landmark categories from the [Google Landmark Recognition 2021](https://www.kaggle.com/competitions/landmark-recognition-2021) dataset.

## Overview

The full competition dataset contains **1,580,470 images** across **81,313 unique landmark classes**, exhibiting a severe long-tail class imbalance. To enable efficient experimentation and model training, this notebook filters a subset of classes (`landmark_id` 1 to 500) and applies class-balancing techniques alongside a custom Convolutional Neural Network (CNN).

## Dataset & Preprocessing Pipeline

1. **Subset Filtering:** Filtered the original dataset to include `landmark_id` values between `1` and `500`, resulting in **3,218 images** across **186 unique classes**.
2. **Undersampling:** Capped classes with high sample counts at a maximum threshold of **80 images per class** (`UNDERSAMPLING_THRESHOLD = 80`) to reduce majority-class dominance.
3. **Image Resizing & Normalization:** Resized all images to **128 × 128 × 3** RGB dimensions and normalized pixel intensities to the `[0, 1]` range.
4. **Label Encoding & Splitting:** Encoded sparse landmark IDs into contiguous integers (`0` to `185`) using `LabelEncoder` and split the data into:
   - **Training Set:** 2,751 images (before oversampling)
   - **Validation Set:** 322 images (10% split)
   - **Test Set:** 145 images (5% split from training)
5. **Oversampling & Class Weighting:** 
   - Oversampled minority classes in the training set up to a threshold of **16 images per class** (`0.2 * UNDERSAMPLING_THRESHOLD`), expanding the training set to **4,040 images**.
   - Computed balanced `class_weight` dictionaries using `scikit-learn` to further penalize misclassifications on underrepresented classes during training.
6. **Data Augmentation:** Applied real-time augmentation layers including random zoom (`±20%`), random contrast (`0.4`), random height/width translation (`±20%`), and random rotation (`±10%`).

## Model Architecture & Training

- **Architecture:** Custom multi-block Convolutional Neural Network (CNN) utilizing `3×3` Conv2D layers (up to 512 filters), ReLU activations, `2×2` MaxPooling, Batch Normalization, L2 weight regularization (`0.01`), Dropout (`0.5`), and a 186-unit Softmax classification head.
- **Optimizer & Loss:** Trained with **SGD** (`learning_rate = 0.01`, `momentum = 0.9`) and `sparse_categorical_crossentropy` loss.
- **Training Configuration:**
  - **Batch Size:** 256
  - **Max Epochs:** 1000
  - **Callbacks:** `EarlyStopping` (patience = 150, monitoring `val_loss`), `ReduceLROnPlateau` (factor = 0.7, patience = 40, min_lr = 0.0005), and `ModelCheckpoint` saving the best model weights (`best-weights.weights.h5`).

## Tech Stack

- **Deep Learning:** TensorFlow, Keras
- **Data Processing & ML:** NumPy, Pandas, Scikit-Learn, OpenCV (`cv2`)
- **Visualization:** Matplotlib, Seaborn
- **Environment:** Kaggle Notebooks (Python 3.13)

## How to Run

1. Open the notebook in Kaggle or a local Python environment with the [Google Landmark Recognition 2021](https://www.kaggle.com/competitions/landmark-recognition-2021) dataset attached at `/kaggle/input/competitions/landmark-recognition-2021/`.
2. Install required dependencies if running locally:
   ```bash
   pip install numpy pandas matplotlib seaborn tensorflow opencv-python scikit-learn

## Screenshots
![alt text](screenshots/image-3.png)
![alt text](screenshots/image-1.png)
![alt text](screenshots/image.png)
![alt text](screenshots/image-2.png)