# 🔐 Layered-Access (Root2Boot CTF Challenge)

## 🧩 Overview

**Layered-Access** is a multi-stage Linux privilege escalation challenge designed to simulate a realistic internal system compromise.

The challenge focuses on:

* Credential discovery
* Misconfiguration exploitation
* Privilege escalation via sudo
* Multi-user lateral movement

Players must move through different user levels by identifying weak security practices and leveraging them effectively.

---

## 🎯 Challenge Objective

Gain access through multiple user accounts and retrieve all flags by escalating privileges step-by-step.

---

## 🧠 Challenge Flow

```
bravo → alpha → delta
```

* **bravo** → Initial foothold
* **alpha** → Credential-based pivot
* **delta** → Final privilege escalation

---

## 🔑 Access Details

### SSH Entry

```bash
ssh bravo@<IP> -p <PORT>
```

**Credentials:**

```
username: bravo
password: bravo123
```

---



## ⚙️ Key Vulnerabilities

* 🔓 Weak credential storage
* 📁 Sensitive data exposure in backup/config files
* ⚙️ Misconfigured sudo permissions
* 🔄 Improper privilege separation

---

## 🛠️ Setup Instructions

### 🔧 Build Docker Image

```bash
docker build -t layered-access .
```

### ▶️ Run Container

```bash
docker run -p 2222:22 layered-access
```

---

## 🧪 Testing

Connect via SSH:

```bash
ssh bravo@localhost -p 2222
```

---

## 📂 Project Structure

```
.
├── Dockerfile
├── setup.sh
├── start.sh
├── flags/
├── bravo/
└── alpha/
```

---

## ⚠️ Notes

* This challenge is intended for **educational purposes only**
* Do not expose the container to the public internet without proper isolation
* Avoid committing real flags in public repositories

---

## 👨‍💻 Author

**Kaustav Das**
uname: kaustav258

---

## 🚀 Future Improvements

* Add multiple solution paths
* Introduce decoy credentials
* Increase difficulty with restricted permissions
* Integrate with CTFd platform

---

## 🏆 Good Luck & Happy Hacking!
