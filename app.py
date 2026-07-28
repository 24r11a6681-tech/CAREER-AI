import sqlite3
import os
from flask import Flask, render_template, request, jsonify

app = Flask(__name__)
app.secret_key = 'career_guidance_secret'

def get_db():
    conn = sqlite3.connect('database.db')
    conn.row_factory = sqlite3.Row
    return conn

def init_db():
    conn = get_db()
    with open('schema.sql', mode='r') as f:
        conn.cursor().executescript(f.read())
    conn.commit()
    conn.close()

@app.route('/')
def home():
    return render_template('index.html')

@app.route('/pathways')
def pathways():
    selected_stage = request.args.get('stage', 'after_10th')
    conn = get_db()
    options = conn.execute('SELECT * FROM pathways WHERE stage = ?', (selected_stage,)).fetchall()
    conn.close()
    return render_template('pathways.html', options=options, selected_stage=selected_stage)

@app.route('/api/chatbot', methods=['POST'])
def chatbot():
    data = request.get_json()
    msg = data.get('message', '').lower()

    if '10th' in msg:
        reply = "After 10th, your main paths are Intermediate (MPC, BiPC, MEC, CEC), Diploma/Polytechnic, or ITI Courses."
    elif '12th' in msg or 'inter' in msg:
        reply = "After 12th/Intermediate, you can pursue B.Tech, Degree courses (B.Sc/B.Com/BBA), MBBS/B.Pharm, or Law."
    elif 'graduation' in msg:
        reply = "After Graduation, options include higher studies (M.Tech/MS/MBA), UPSC/Government Exams, or entering the workforce."
    else:
        reply = "I'm your Academic Pathfinder! Ask me about options after 10th, 12th, or Graduation."

    return jsonify({'reply': reply})

if __name__ == '__main__':
    # Force initialize schema changes
    init_db()
    print("Database re-initialized with Life-Stage Pathways!")
    app.run(debug=True, port=5000)