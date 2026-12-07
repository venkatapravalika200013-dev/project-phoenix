#!/bin/bash
set -e

# Update system packages
apt-get update -y
apt-get upgrade -y

# Install Docker
apt-get install -y docker.io
systemctl enable docker
systemctl start docker
usermod -aG docker ubuntu

# Install XFCE Desktop and TigerVNC
DEBIAN_FRONTEND=noninteractive apt-get install -y xfce4 xfce4-goodies tigervnc-standalone-server tigervnc-common dbus-x11

# Configure TigerVNC for the ubuntu user
mkdir -p /home/ubuntu/.vnc
echo "${vnc_password}" | vncpasswd -f > /home/ubuntu/.vnc/passwd
chmod 600 /home/ubuntu/.vnc/passwd

cat << 'EOF' > /home/ubuntu/.vnc/xstartup
#!/bin/bash
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec startxfce4
EOF

chmod +x /home/ubuntu/.vnc/xstartup
chown -R ubuntu:ubuntu /home/ubuntu/.vnc

# Start VNC server on display :1 (port 5901)
su - ubuntu -c "vncserver :1 -geometry 1280x800 -depth 24"