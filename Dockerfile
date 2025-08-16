# Multi-stage Dockerfile para NestJS com Prisma

# Stage 1: Base
FROM node:20-alpine AS base

# Instala dependências necessárias
RUN apk add --no-cache \
    libc6-compat \
    openssl \
    netcat-openbsd

# Instala NestJS CLI globalmente
RUN npm install -g @nestjs/cli

# Configura diretório de trabalho
WORKDIR /app

# Stage 2: Development (executando como root para evitar problemas de permissão)
FROM base AS development

# Copia arquivos de configuração primeiro
COPY package*.json ./
COPY prisma ./prisma/

# Instala todas as dependências (incluindo devDependencies)
RUN npm ci

# Copia o código da aplicação
COPY . .

# Gera o cliente Prisma
RUN npx prisma generate

# Expõe as portas
EXPOSE 3000 5555 9229

# Comando para desenvolvimento com hot-reload
CMD ["npm", "run", "start:dev"]

# Stage 3: Build
FROM base AS build

# Copia arquivos de configuração
COPY package*.json ./
COPY prisma ./prisma/

# Instala dependências
RUN npm ci

# Copia o código da aplicação
COPY . .

# Gera o cliente Prisma
RUN npx prisma generate

# Constrói a aplicação
RUN npm run build

# Stage 4: Production
FROM base AS production

# Define variáveis de ambiente para produção
ENV NODE_ENV=production

# Cria usuário não-root para produção
RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nestjs
RUN chown -R nestjs:nodejs /app

# Copia arquivos de configuração
COPY --chown=nestjs:nodejs package*.json ./
COPY --chown=nestjs:nodejs prisma ./prisma/

# Muda para usuário nestjs
USER nestjs

# Instala apenas dependências de produção
RUN npm ci --only=production && npm cache clean --force

# Copia a aplicação construída
COPY --from=build --chown=nestjs:nodejs /app/dist ./dist
COPY --from=build --chown=nestjs:nodejs /app/generated ./generated

# Gera o cliente Prisma
RUN npx prisma generate

# Expõe a porta
EXPOSE 3000

# Comando para produção
CMD ["npm", "run", "start:prod"]