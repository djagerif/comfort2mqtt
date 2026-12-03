FROM ghcr.io/home-assistant/base-python:latest

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && rm requirements.txt
COPY rootfs /
RUN chmod 755 /etc/services.d/comfort2mqtt/run /etc/services.d/comfort2mqtt/finish