# Tesla Stock Price Prediction using LSTM

This project implements a Deep Learning model using Long Short-Term Memory (LSTM) networks to predict the daily opening stock price of Tesla using historical data.

## Project Overview
- **Objective**: Forecast the `Open` price of Tesla stock using sequence data.
- **Dataset**: `Tesla.csv` containing daily stock metrics (Open, High, Low, Close, Volume, Adj Close) from 2010 to 2017.
- **Model**: Stacked LSTM architecture built with TensorFlow/Keras.
- **Performance Metric**: Root Mean Squared Error (RMSE).

## Pipeline Workflow
1. **Data Preprocessing & EDA**:
   - Load historical CSV data.
   - Visualize price trends and correlation metrics.
   - Clean dataset and handle missing values.
2. **Feature Engineering**:
   - Extract the `Open` stock price.
   - Normalize features to a $[0, 1]$ range using `MinMaxScaler`.
   - Construct 60-day rolling sequence structures ($X$) to predict the next day's price ($y$).
3. **Model Architecture**:
   - Stacked LSTM layers with a final dense projection.
   - Regularization utilizing callbacks like `EarlyStopping` to avoid overfitting.
4. **Evaluation & Visualization**:
   - Re-scale predictions back to the original USD currency ranges.
   - Plot historical train, validation, and simulated predictive trends.
   - Compute evaluation performance (RMSE).

## Screenshots

70:30 Train-Test Split: <br>
![alt text](<screenshots/loss visualization (70-30) split.png>)

80:20 Train-Test Split: <br>
![alt text](<screenshots/loss visualization (80-20) split.png>)

Prediction Output:<br>
![alt text](<screenshots/tesla stock prediction output.png>)