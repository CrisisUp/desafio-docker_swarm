#!/bin/bash
sudo apt-get update
curl -fsSL https://get.docker.com | sudo bash
sudo usermod -aG docker vagrant