# Cluster Docker Swarm com Vagrant e Automação 🐳🌐

### Este repositório contém a implementação de um **Cluster Docker Swarm** local, totalmente automatizado utilizando **Vagrant** para o provisionamento de infraestrutura. O objetivo é demonstrar como criar e orquestrar múltiplos nós de forma programática

### 🏗️ Arquitetura do Projeto

O cluster é composto por 4 máquinas virtuais Linux (Ubuntu 22.04):

- **1 Nó Manager (master):** Responsável por gerenciar o estado do cluster e orquestrar os serviços.
- **3 Nós Workers (node01, node02, node03):** Responsáveis por executar os containers conforme as ordens do Manager.

---

### 📂 Estrutura do Projeto

#### Neste repositório, os arquivos estão organizados para facilitar a manutenção e leitura

- 📄 [**Vagrantfile**](./Vagrantfile) - Definição das máquinas e regras de provisionamento.

- 📂 [**scripts/**](./scripts/) - Pasta contendo a inteligência da automação:
- 📜 [docker.sh](./scripts/docker.sh) - Instalação automática do Docker Engine.
- 📜 [master.sh](./scripts/master.sh) - Script de inicialização do cluster (Manager).
- 📜 [worker.sh](./scripts/worker.sh) - Script dinâmico para adesão dos nós ao cluster.

---

### 🛠️ Tecnologias Utilizadas

- **Vagrant:** Para criação e gerenciamento das VMs de forma reprodutível.

- **Oracle VirtualBox:** Provedor de virtualização (Hypervisor).

- **Docker Swarm:** Orquestrador nativo do Docker para alta disponibilidade.

- **Shell Script:** Automação do setup inicial de cada nó.

---

### 🚀 Como Funciona a Automação?

#### A grande vantagem deste projeto é a **eliminação de processos manuais**

1. O `Vagrantfile` sobe as 4 máquinas simultaneamente.
2. Todas as máquinas executam o `docker.sh` para garantir que o ambiente esteja pronto.
3. O nó **Master** executa o `master.sh`, que gera o token de conexão e o salva automaticamente dentro da pasta compartilhada `/vagrant/scripts/worker.sh`.
4. Os nós **Workers** executam esse arquivo gerado e se conectam ao cluster instantaneamente.

---

### 💻 Como Executar

Se você tiver o Vagrant e o VirtualBox instalados, basta rodar um único comando na raiz do projeto:

```bash
vagrant up
```
