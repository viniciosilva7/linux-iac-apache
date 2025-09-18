# 🌐 IaC - Provisionamento e Publicação web automática de um servidor Apache no Ubuntu Server

Script de **Infraestrutura como Código (IaC)** desenvolvido para **Ubuntu Server**, que automatiza o provisionamento de um **servidor Apache** e a publicação de uma **aplicação Web**. O objetivo é simplificar a configuração inicial de servidores web, garantindo **rapidez, padronização e consistência** no deploy.

---

## ⚙️ Funcionalidades

O script realiza automaticamente:

1. **Atualização do servidor**
2. **Instalação do Apache**
3. **Instalação do Unzip**
4. **Download de uma aplicação web (ZIP) do GitHub**
5. **Extração dos arquivos na pasta** `/tmp`
6. **Movimentação da aplicação para o diretório padrão do Apache** (`/var/www/html`)
7. **Limpeza dos arquivos temporários**

---

## 📂 Estrutura do Script

- `apt-get update && apt-get upgrade -y` → **Atualiza pacotes**
- `apt-get install apache2 -y` → **Instala o servidor Apache**
- `apt-get install unzip -y` → **Instala o utilitário Unzip**
- `wget` → **Baixa a aplicação do repositório remoto**
- `unzip` → **Descompacta os arquivos**
- `mv` → **Move os arquivos para o diretório do Apache**
- `rm -rf` → **Remove arquivos temporários**

---

## 🚀 Requisitos

- **Ubuntu Server** (testado em versão 24.04.2)
- **Permissões de superusuário** (root)
- **Conexão com a internet** (para baixar a aplicação)

---

## ▶️ Como executar

1. **Clone este repositório:**

```bash
git clone https://github.com/viniciosilva7/linux-iac-apache.git
cd linux-iac-apache
```

2. **Dê permissão de execução ao script:**

```bash
chmod +x iac_apache.sh
```

3. **Execute como root:**

```bash
sudo ./iac_apache.sh
```

## 📊 Resultado esperado

- O servidor Apache estará rodando.
- A aplicação web será publicada automaticamente em:

```cpp
http://SEU_IP/
```

## 🔒 Observações

- O script baixa a aplicação de um repositório específico no GitHub, caso queira alterar a aplicação, edite a URL no comando wget.
- É recomendado executar em um ambiente de teste antes de usar em produção.

## ✨ Autor

Desenvolvido por **Vinicios Ruan Silva** 📧 Contato: vinicios.link7@gmail.com
