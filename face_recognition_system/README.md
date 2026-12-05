# Face Recognition System using FaceNet & Support Vector Machines (SVM)

An end-to-end, pipeline-based Face Recognition system utilizing the **Labeled Faces in the Wild (LFW)** dataset. It leverages Multi-task Cascaded Convolutional Networks (**MTCNN**) for face detection, **FaceNet** (via TensorFlow Hub) for high-quality facial embedding extraction, and a Support Vector Classifier (**SVC**) for identity classification.


## Project Overview
This project demonstrates how to identify individuals in photographs. It implements a full ML pipeline:
* **Face Detection**: Localizing faces within raw images.
* **Feature Extraction**: Translating localized facial structures into a dense, representative 1280-dimensional feature vector.
* **Classification**: Using a linear support vector machine to map embeddings to target identity classes.
* **Interactive Demo**: Restoring the trained model state and applying it to unseen random test images with visual results.





## System Architecture
```
  [ Raw Image ]
        │ 
        ▼ 
  [ MTCNN Detector ] ──► Extracts Bounding Box
        │ 
        ▼
  [ Preprocessed Face Face (160x160) ]
        │ 
        ▼
  [ FaceNet (EfficientNet-Lite0) ] ──► 1280-D Embedding
        │
        ▼
  [ Linear SVM Classifier ] ──► Predicted Identity + Confidence score
```

1. **Preprocessing**: Normalizes pixel values into the range `[-1.0, 1.0]` as expected by the EfficientNet backbone.
2. **Feature Extractor**: Maps high-dimensional pixel inputs to robust representation spaces where face similarities translate mathematically to vector distances.
3. **Classifier**: Multi-class Linear Support Vector Classification with probability calibrations enabled to produce confidence scores.



## Dependencies
The system requires the following core Python libraries:
* `tensorflow` & `tensorflow_hub` (for FaceNet feature extraction)
* `mtcnn` (for bounding-box face detection)
* `scikit-learn` (for data splitting, label encoding, and SVM classification)
* `opencv-python` (for image loading, resizing, and color space transformations)
* `matplotlib` (for visual diagnostics and validation plotting)


## Dataset Information
The system uses the popular **Labeled Faces in the Wild (LFW)** dataset containing thousands of face photographs of public figures. The training script automatically isolates people with **at least 5 samples**, ensuring sufficient representation for target classes.


## How to Run
1. **Setup & Installation**:
   Install the dependencies in your environment:
   ```bash
   pip install tensorflow mtcnn scikit-learn tensorflow_hub opencv-python matplotlib
   ```

2. **Run Training**:
   * Run the primary notebook flow to download the LFW dataset.
   * Execute the `FaceRecognition` training cell to detect faces, extract representations, and train the SVM classifier.

3. **Run Interactive Evaluation/Demo**:
   * Execute the validation code containing the patched `FaceRecognitionDemo` class to load the serialized model (`face_recognition_system.pkl`) and evaluate its predictions against random test samples.


## Model Serialization & Deployment
Upon completing the training phase, the system serializes vital model components to a single binary file using `pickle`:
* **`classifier`**: The trained Support Vector Machine classifier.
* **`le`**: The LabelEncoder containing original name-to-integer target mappings.

Saved path default: `/content/drive/MyDrive/face_recognition_system.pkl`

## Evaluation & Results
* **Feature Vector Output**: 1280-dimensional dense arrays per face image.
* **Visual Diagnostics**: An interactive plot showing test predictions, true label matches, bounding boxes drawn around detected faces, and confidence metrics.

## Accuracy of model using different datasets
* **fetch_lfw_people of sklearn.datasets:** 0.00%
* **Kaggle LFW - People (Face Recognition):** 20.00%



### Screenshot
![alt text](<FRS_Screenshot-1.png>)
![alt text](<FRS_Screenshot-2.png>)