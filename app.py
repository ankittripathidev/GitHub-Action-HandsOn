# This code is from https://github.com/ankittripathidev/flask-app-ec2.git
from flask import Flask, render_template, send_from_directory,  send_file


app = Flask(__name__)


@app.route('/')
def hello_world():
    return render_template('index.html')


@app.route('/style.css')
def css():
    return send_from_directory('templates', 'style.css')


@app.route('/script.js')
def js():
    return send_from_directory('templates', 'script.js')


@app.route('/static')
def static_page():
    return send_file('index.html')


@app.route('/health')
def health():
    return 'Server is up and running'
