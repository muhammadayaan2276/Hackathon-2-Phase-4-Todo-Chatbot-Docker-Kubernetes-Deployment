# Todo Chatbot - Full Stack Project (Hackathon 2 Phase 4)

A full-stack **Todo application with chatbot integration** built using modern technologies and deployed using **Docker and Kubernetes (Minikube)**.

---

## 🚀 Features

* User authentication using **JWT**
* Manage todos (**create, update, delete, view**)
* Chatbot commands for interacting with tasks
* Responsive frontend built with **Next.js + Tailwind CSS**
* **FastAPI backend** connected with **PostgreSQL**
* Containerized using **Docker**
* Deployed locally using **Kubernetes (Minikube)**

---

# 🛠 Tech Stack

| Layer            | Technology                   |
| ---------------- | ---------------------------- |
| Frontend         | Next.js, React, Tailwind CSS |
| Backend          | FastAPI, SQLModel, Uvicorn   |
| Database         | PostgreSQL                   |
| Containerization | Docker                       |
| Orchestration    | Kubernetes (Minikube)        |

---

# ⚙️ Setup & Installation

## 1️⃣ Clone the Repository

```bash
git clone <repo-url>
cd Hackathon-2-Phase-4-Todo-Chatbot-Docker-Kubernetes-Deployment
```

---

## 2️⃣ Verify Docker is Running

Before starting the project, make sure Docker is running.

```bash
docker ps
```

---

## 3️⃣ Start Minikube Cluster

Start the Kubernetes cluster using Docker driver.

```bash
minikube start --driver=docker
```

---

## 4️⃣ Build Docker Images

```bash
docker build -t todo-backend:latest ./Todo-Chatbot/backend
docker build -t todo-frontend:latest ./Todo-Chatbot/frontend
```

---

## 5️⃣ Load Images into Minikube

```bash
minikube image load todo-backend:latest
minikube image load todo-frontend:latest
```

---

## 6️⃣ Deploy Kubernetes Resources

```bash
kubectl apply -f k8s/
```

---

## 7️⃣ Check Pods Status

```bash
kubectl get pods -w
```

---

## 8️⃣ Access the Application

```bash
minikube service todo-app-frontend
minikube service todo-app-backend
```

---

# 🧰 Troubleshooting

### Backend psycopg2 Error

Make sure `psycopg2-binary` is included in **requirements.txt** and rebuild the Docker image.

### Pods Not Starting

```bash
kubectl delete pods --all
kubectl set image deployment/todo-app-backend backend=docker.io/library/todo-backend:latest
kubectl set image deployment/todo-app-frontend frontend=docker.io/library/todo-frontend:latest
```

---

# 📁 Project Structure

```
Todo-Chatbot/
│
├── backend/        # FastAPI backend code
├── frontend/       # Next.js frontend code
├── k8s/            # Kubernetes deployment YAML files
│
├── requirements.txt
├── package.json
└── docker-compose.yml
```

---

# 📌 Notes

* Make sure **Docker Desktop** and **Minikube** are installed before running the project.
* This project was developed as part of **Hackathon 2 – Phase 4**.
* Designed for learning **Full Stack + Docker + Kubernetes deployment**.

---

# 👨‍💻 Author

**Ayaan Zeeshan**
Computer Science Student | Web & AI Developer
