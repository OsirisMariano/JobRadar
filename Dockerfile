
FROM ruby:3.4.13-slim
ENV PATH="/usr/local/bundle/bin:${PATH}"

# Instala dependências do sistema
RUN apt-get update -qq && apt-get install --no-install-recommends -y \
    build-essential \
    git \
    libsqlite3-dev \
    sqlite3 \
    libyaml-dev \
    libssl-dev \
    pkg-config \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Define o diretório de trabalho
WORKDIR /app

# Instala a versão definida do Rails
RUN gem install rails -v 8.1.4.1

# Expõe a porta da aplicação Rails
EXPOSE 3000

# Mantém o container disponível para comandos
CMD ["bash"]
