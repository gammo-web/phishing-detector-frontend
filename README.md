# Phishing Detector App

**AI-powered mobile app that detects phishing emails in real time.**

---

##  Overview

Phishing Detector is a mobile application that uses a **machine learning model** to analyze emails and determine whether they are phishing or legitimate. The app provides a **probability score** and displays results instantly.  

The **Flutter frontend** connects to a **Python Flask backend**, which hosts the trained AI model.

---

##  Features

- Detects phishing emails with high accuracy
- Probability-based predictions
- Simple and clean mobile interface
- Cloud backend (hosted on Render)
- Works offline once installed (APK mode)

---

##  Tech Stack

- **Frontend:** Flutter  
- **Backend:** Python Flask  
- **Machine Learning:** scikit-learn, TF-IDF vectorization  
- **Deployment:** Render (backend), Android APK (frontend)

##  Installation (Frontend)

1. Clone this repository:  
   ```bash
   git clone https://github.com/gammo-web/phishing-detector-frontend.git

