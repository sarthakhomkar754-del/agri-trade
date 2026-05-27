# How to Share AGRI TRADE with your Friend 🚀

Sharing this project is very easy! Follow these steps to ensure everything works perfectly on your friend's laptop.

### 1. Prepare the Project
Close any running instances of the server on your laptop first.

### 2. What to Send
You should send the entire `AGRI TRADE` folder. To keep the file size small, you can delete the `target` folder before zipping (it will be regenerated on your friend's side).

**Folders to Include:**
*   `src/` (Source code)
*   `tools/` (Includes local Maven)
*   `pom.xml` (Project configuration)
*   `agritrade.db` (The database file with your current data)
*   `setup_and_run.bat` (The magic one-click script)

### 3. Zipping the Project
1.  Right-click the `AGRI TRADE` folder.
2.  Select **Compress to ZIP file** (Windows 11) or **Send to > Compressed (zipped) folder**.
3.  Send this `.zip` file to your friend via Google Drive, WhatsApp, or USB.

---

### 4. Instructions for your Friend
Tell your friend to follow these 3 simple steps:

1.  **Extract the ZIP**: Unzip the folder to the Desktop or any location.
2.  **Check Java**: Ensure **JDK 11** or higher is installed. If not, they can get it from [Adoptium](https://adoptium.net/).
3.  **Run the App**: Simply double-click the `setup_and_run.bat` file inside the folder.
    *   The script will automatically check their environment.
    *   It will install everything needed.
    *   The app will start at `http://localhost:8080/`.

**That's it! They are now running your professional marketplace.**
