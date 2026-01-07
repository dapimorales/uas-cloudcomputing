from flask import Flask, render_template

app = Flask(__name__)

@app.route('/')
def index():
    # Mengarahkan user ke halaman utama game
    return render_template('index.html')

if __name__ == '__main__':
    # Menjalankan server pada port 5000 agar bisa di-expose oleh Docker
    app.run(host='0.0.0.0', port=5000)