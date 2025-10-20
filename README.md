# 🧰 Ansible Workstation Setup (Debian 13)

This repository contains everything to configure a fresh Debian 13 workstation automatically using Ansible, packaged inside a portable Docker execution environment (EE).

You can reproduce your complete workstation setup anywhere — safely, consistently, and without installing Ansible on the host.

---

## 🚀 Quick Start

### 1️⃣ Install essentials on the fresh Debian 13 host

Run these once after a clean install:

```bash
sudo apt update && sudo apt install -y \
  openssh-server sudo python3 docker.io git
sudo systemctl enable --now ssh docker
```

### 2️⃣ Create your user with passwordless sudo

Replace **`vvasile`** with your username if different:

```bash
sudo usermod -aG sudo vvasile
echo 'vvasile ALL=(ALL) NOPASSWD:ALL' | sudo tee /etc/sudoers.d/90-ansible
sudo chmod 0440 /etc/sudoers.d/90-ansible
```

This ensures Ansible can elevate privileges non-interactively.

### 3️⃣ Set up SSH access

Make sure your public key is authorized for SSH:

```bash
mkdir -p ~/.ssh && chmod 700 ~/.ssh
cat ~/id_rsa.pub >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
```

You should now be able to SSH into the host as yourself **without a password**.

### 4️⃣ Copy or clone this repo

Either clone it:

```bash
git clone https://github.com/yourname/ansible-workstation.git
cd ansible-workstation
```

or copy the project directory you already built (`ansible-workstation`) onto the new machine.

### 5️⃣ (Option A) Load the built image

If you already have the prebuilt image locally:

```bash
docker images | grep workstation-ee-complete
```

If not, copy it or pull it from your registry:

```bash
docker load -i workstation-ee-complete.tar
# or
docker pull ghcr.io/yourname/workstation-ee-complete:latest
```

---

## 🧩 Run the setup

Run everything inside the container using your local SSH agent:

```bash
docker run --rm -it \
  -v "$SSH_AUTH_SOCK:$SSH_AUTH_SOCK" \
  -e SSH_AUTH_SOCK="$SSH_AUTH_SOCK" \
  workstation-ee-complete:latest
```

This launches the container, connects back to the host via SSH (`172.17.0.1`), and runs the full Ansible playbook `playbooks/site.yml`.

You can safely rerun this command any time — the playbook is **idempotent**.

---

## 🛠️ Development Workflow

To rebuild or adjust the execution environment:

```bash
cd execution-environment
ansible-builder build -t workstation-ee:latest
cd ..
docker build -t workstation-ee-complete:latest .
```

---

## ✅ What this does

* Ensures system timezone, locale, and repositories
* Installs essential packages, Flatpak apps, and user tools
* Creates your user and enables passwordless sudo
* Sets up SSH, Docker, Syncthing, etc.
* Clones and links your dotfiles

---

## 🧠 Notes

* The `sudoers` drop-in is validated automatically using `visudo -cf` during the play.
* No passwords or manual edits are required after step 2.
* You can wrap the long Docker command in a simple `run.sh` or `Makefile` for convenience.

---

**Result:** a completely automated, repeatable Debian 13 workstation setup — with no need for local Ansible installation.


