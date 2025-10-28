# Usar imagem oficial do Node.js
FROM node:22

# Definir diretório de trabalho
WORKDIR /app

# Copiar arquivos de dependências
COPY package.json ./

# Instalar dependências
RUN npm install

# Copiar código da aplicação
COPY . .

# Expor porta da aplicação
EXPOSE 3001



# Comando para iniciar a aplicação
ENTRYPOINT ["npm","run","dev"]