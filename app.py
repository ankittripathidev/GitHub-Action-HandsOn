# This code is from https://github.com/ankittripathidev/flask-app-ec2.git
from flask import Flask, render_template


app = Flask(__name__)


@app.route('/')
def hello_world():
    return render_template('index.html')


@app.route('/health')
def health():
    return 'Server is up and running'


@app.route('/static')
def static_page():
    return send_file('index.html')