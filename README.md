# nginx-log-analyser

# 🧠 Nginx Log Analyzer (roadmap.sh project)

This project reads an **nginx access log** file and prints useful statistics using Bash tools such as **awk**, **sort**, **uniq**, and **head**.

🔗 **Project page:** [https://roadmap.sh/projects/nginx-log-analyser](https://roadmap.sh/projects/nginx-log-analyser)

---

## ⚙️ Features

The script displays:

1. **Top 5 IP addresses** with the most requests  
2. **Top 5 most requested paths**  
3. **Top 5 response status codes**  
4. **Top 5 user agents**

---

## 🚀 How to Run

```bash
# Clone the repository
git clone https://github.com/Bohdan14228/nginx-log-analyser
cd nginx-log-analyser

# Make the script executable
chmod +x parse_log.sh

# Run the script
./parse_log.sh
