# Tesla Autopilot Clone – KITTI Object Detection

A computer-vision project using **YOLOv8** to detect vehicles and road users in images from the **KITTI object detection dataset**. The notebook prepares image/label splits, configures an Ultralytics YOLOv8 model, and includes cells for training, visualizing results, and running predictions.


## Features

- Loads KITTI training images and their label files.
- Splits paired data into training and validation sets (90% / 10%).
- Defines eight detection classes.
- Creates a dataset YAML file for Ultralytics.
- Initializes pretrained `yolov8n.pt`.
- Configures training for 10 epochs, patience of 3, and MixUp of 0.1.
- Includes plotting and prediction cells.

## Dataset

The notebook expects the dataset in Kaggle at:

```text
/kaggle/input/datasets/klemenko/kitti-dataset/
├── data_object_image_2/
│   └── training/
│       └── image_2/
└── data_object_label_2/
    └── training/
        └── label_2/
```

The recorded split contains:

| Subset | Image/label pairs |
|---|---:|
| Training | 6,732 |
| Validation | 749 |
| Total | 7,481 |

The split uses `train_test_split(test_size=0.1, shuffle=True)` without a fixed random seed, so the exact split can vary between runs.

## Detection classes

| Class ID | Class name |
|---:|---|
| 0 | Car |
| 1 | Pedestrian |
| 2 | Van |
| 3 | Cyclist |
| 4 | Truck |
| 5 | Misc |
| 6 | Tram |
| 7 | Person_sitting |

## Requirements

- Python
- Ultralytics YOLO
- PyTorch
- NumPy
- pandas
- Matplotlib
- scikit-learn
- tqdm
- Pillow
- Ray Tune (installed in the notebook; not required by the shown training call)

The recorded run used a Kaggle Tesla T4 GPU.

## Running the notebook

1. Open the notebook in Kaggle.
2. Attach the KITTI dataset and confirm that its path matches the paths above. Update `base_dir`, `img_path`, and `label_path` if needed.
3. Enable a GPU accelerator.
4. Run the installation and import cells.
5. Convert the KITTI annotations to YOLO format as described below.
6. Prepare the training/validation split and dataset YAML.
7. Train the model, inspect the outputs, and run predictions.



## Annotation format

**This must be fixed before training can succeed.**

KITTI label files are not directly compatible with the YOLO detection format expected by Ultralytics. The notebook currently copies the original `.txt` files into the training and validation folders without converting them. Its recorded training output includes errors such as:

```text
ignoring corrupt image/label: could not convert string to float: 'Pedestrian'
```

YOLO detection labels must contain one object per line in this format:

```text
class_id x_center y_center width height
```

The bounding-box values must be normalized by the image width and height (between 0 and 1). KITTI annotations use a different native layout, including class names and 2D bounding-box coordinates, so they must be parsed and converted before training.

Also match images and labels by filename stem (for example, `000001.png` with `000001.txt`). Avoid relying only on two independently sorted lists and `zip`, because missing files can cause incorrect pairings.

Until the annotations are converted and checked, training metrics and predictions should not be described as results from a successfully trained model.

## Outputs

Ultralytics typically saves artifacts in a run-specific directory under:

```text
/kaggle/working/runs/detect/yolov8n-kitti/<run-name>/
```

Common outputs include:

- `weights/best.pt` – best checkpoint, if training completes.
- `weights/last.pt` – final checkpoint, if training completes.
- `results.png` – training and validation plots.
- `confusion_matrix.png` – confusion matrix, when generated.
- Annotated prediction images – produced when prediction is run with `save=True`.

Use `train_results.save_dir` to locate the actual run directory. Do not assume a fixed folder name such as `yolov8n-kitti/train/`.

## Inference

After a successful training run, load the best checkpoint:


The notebook also references KITTI `testing/image_3` for displaying a test image. This is separate from the `training/image_2` images used to prepare the training data. Test images can be used for inference, but ground-truth evaluation requires corresponding labels.



## Screenshots

![alt text](Screenshot.png)