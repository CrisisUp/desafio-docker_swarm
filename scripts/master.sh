#!/bin/bash
sudo docker swarm init --advertise-addr=10.10.10.100
# Gera o comando de join e salva na pasta compartilhada /vagrant
sudo docker swarm join-token worker | grep "docker swarm join" > /vagrant/scripts/worker.sh