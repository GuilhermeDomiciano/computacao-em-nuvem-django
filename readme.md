===================================================
        PROJETO GALERIA DE IMAGENS COM DOCKER
===================================================

Este projeto é uma aplicação web simples de galeria de imagens, desenvolvida com o framework Django. O principal objetivo é demonstrar uma arquitetura de múltiplos containers gerenciada com Docker e Docker Compose, seguindo as melhores práticas de desenvolvimento e produção.


--------------------
Tecnologias Utilizadas
--------------------

* **Backend:** Django (Python)
* **Servidor de Aplicação:** Gunicorn
* **Servidor Web / Proxy Reverso:** Nginx
* **Banco de Dados:** PostgreSQL
* **Containerização:** Docker e Docker Compose


--------------------
Pré-requisitos
--------------------

Para executar este projeto, você precisará ter instalado em sua máquina:

1.  **Docker:** [https://docs.docker.com/engine/install/](https://docs.docker.com/engine/install/)
2.  **Docker Compose:** (geralmente já vem incluído com o Docker Desktop)

Nenhuma outra dependência (Python, Django, Nginx, etc.) precisa ser instalada localmente na sua máquina, pois o Docker cuidará de tudo.


--------------------
Estrutura do Projeto
--------------------

* `app/`: Contém todo o código-fonte da aplicação Django.
* `nginx/`: Contém o arquivo de configuração do Nginx.
* `Dockerfile`: A "receita" para construir a imagem Docker da nossa aplicação Django.
* `docker-compose.yml`: O arquivo principal que define e orquestra os três containers (web, nginx, db) e seus volumes.
* `requirements.txt`: Lista de todas as dependências Python para o projeto.


--------------------
Como Executar o Projeto
--------------------

Siga os passos abaixo para colocar a aplicação no ar.

**1. Clone o Repositório:**
   Primeiro, clone este repositório para a sua máquina local.
git clone https://github.com/GuilhermeDomiciano/computacao-em-nuvem-django.git
**2. Navegue até a Pasta do Projeto:**
cd computacao-em-nuvem-django
**3. Construa e Inicie os Containers:**
Este comando irá construir a imagem da aplicação Django a partir do `Dockerfile` e iniciar todos os serviços definidos no `docker-compose.yml` em segundo plano (-d).
docker-compose up --build -d
**4. Crie as Tabelas no Banco de Dados (Migrate):**
Com os containers no ar, precisamos executar o comando do Django para criar as tabelas no banco de dados PostgreSQL.
docker-compose exec web python manage.py migrate
**5. Crie um Superusuário (Opcional, mas recomendado):**
Para acessar a área administrativa do Django (`/admin`), crie um usuário administrador. Siga as instruções no terminal para definir um nome, e-mail e senha.
docker-compose exec web python manage.py createsuperuser
**6. Acesse a Aplicação:**
Pronto! A aplicação está no ar. Abra seu navegador e acesse:
* **Página Principal:** http://localhost
* **Área Administrativa:** http://localhost/admin


--------------------
Como a Arquitetura Funciona
--------------------

O projeto é dividido em 3 containers que trabalham juntos:

1.  **Nginx (nginx):** É a porta de entrada. Quando você acessa `localhost`, ele recebe a requisição. Se for uma requisição para a aplicação, ele a repassa para o container `web`. Se for uma requisição para um arquivo de imagem ou CSS, ele mesmo entrega o arquivo, de forma muito mais eficiente.

2.  **Aplicação (web):** Este container executa a aplicação Django com o servidor Gunicorn. Ele cuida de toda a lógica de negócio: processar uploads, buscar as fotos no banco de dados e renderizar as páginas HTML.

3.  **Banco de Dados (db):** Este container executa o PostgreSQL. Ele é responsável por armazenar de forma persistente todas as informações, como os títulos das fotos e os caminhos para os arquivos de imagem.

Os **Volumes** do Docker garantem que, mesmo que os containers sejam destruídos e recriados, os dados importantes (os dados do banco, as imagens enviadas e os arquivos estáticos) não sejam perdidos.
