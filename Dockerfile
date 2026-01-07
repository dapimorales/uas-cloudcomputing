# Menggunakan Runtime Python versi slim agar image ringann
FROM python:3.9-slim

# Menentukan direktori kerja di dalam container
WORKDIR /app

# Menginstal dependency aplikasi 
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Menyalin seluruh file source aplikasi ke dalam image 
COPY . .

# Membuka port 5000 
EXPOSE 5000

# Menjalankan aplikasi Flask 
CMD ["python", "app.py"]