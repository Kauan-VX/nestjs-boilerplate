# Tribu3A API

API NestJS com Prisma e PostgreSQL containerizada com Docker e hot-reload.

## 🚀 Funcionalidades

- ✅ NestJS com hot-reload funcionando no Docker
- ✅ Prisma ORM integrado com PostgreSQL
- ✅ Multi-stage Dockerfile para desenvolvimento e produção
- ✅ Health check endpoint
- ✅ Prisma Studio para visualização dos dados
- ✅ Docker Compose com volumes otimizados
- ✅ Scripts NPM para facilitar o desenvolvimento

## 📋 Pré-requisitos

- [Docker](https://www.docker.com/get-started)
- [Docker Compose](https://docs.docker.com/compose/install/)

## 🛠️ Configuração Inicial

1. **Clone o repositório e navegue até o diretório:**

   ```bash
   cd tribu3A-api
   ```

2. **Copie o arquivo de ambiente:**

   ```bash
   cp .env.example .env
   ```

3. **Ajuste as variáveis de ambiente no arquivo `.env` se necessário**

## 🐳 Comandos Docker

### Desenvolvimento (com hot-reload)

```bash
# Inicia a aplicação em modo desenvolvimento
npm run docker:dev
# ou
docker-compose up --build
```

### Produção

```bash
# Inicia a aplicação em modo produção
npm run docker:prod
# ou
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up --build
```

### Prisma Studio

```bash
# Inicia apenas o Prisma Studio
npm run docker:studio
# ou
docker-compose --profile studio up prisma-studio
```

### Limpeza

```bash
# Remove containers, volumes e limpa o sistema
npm run docker:clean
# ou
docker-compose down -v && docker system prune -f
```

## 📝 Scripts Disponíveis

### Aplicação

- `npm run start` - Inicia a aplicação localmente
- `npm run start:dev` - Inicia com hot-reload (local)
- `npm run start:debug` - Inicia com debug (local)
- `npm run build` - Build da aplicação
- `npm run test` - Executa testes

### Docker

- `npm run docker:dev` - Ambiente de desenvolvimento
- `npm run docker:prod` - Ambiente de produção
- `npm run docker:studio` - Prisma Studio
- `npm run docker:clean` - Limpeza completa

### Prisma

- `npm run prisma:generate` - Gera o cliente Prisma
- `npm run prisma:push` - Aplica mudanças no schema
- `npm run prisma:migrate` - Cria e aplica migrações
- `npm run prisma:studio` - Abre o Prisma Studio (local)
- `npm run prisma:reset` - Reset do banco de dados

## 🌐 Endpoints

- **API**: http://localhost:3000
- **Health Check**: http://localhost:3000/health
- **Prisma Studio**: http://localhost:5555

## 🔧 Desenvolvimento

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/amazing-feature`)
3. Commit suas mudanças (`git commit -m 'Add some amazing feature'`)
4. Push para a branch (`git push origin feature/amazing-feature`)
5. Abra um Pull Request

### Estrutura do Projeto

```
src/
├── app.controller.ts      # Controller principal
├── app.module.ts          # Módulo principal
├── app.service.ts         # Service principal
├── health.controller.ts   # Health check endpoint
├── main.ts               # Entry point
└── prisma/
    ├── prisma.module.ts  # Módulo do Prisma
    └── prisma.service.ts # Service do Prisma
```

### Adicionando novos módulos

```bash
# Dentro do container ou localmente
nest generate module users
nest generate controller users
nest generate service users
```

## 🗄️ Banco de Dados

### Schema Prisma

O arquivo `prisma/schema.prisma` contém o schema do banco. Após modificações:

```bash
# Aplicar mudanças no banco (desenvolvimento)
npm run prisma:push

# Ou criar uma migração (recomendado para produção)
npm run prisma:migrate
```

### Visualização dos Dados

Use o Prisma Studio para visualizar e editar dados:

```bash
npm run docker:studio
```

## 🐞 Debug

Para debug da aplicação:

```bash
# Inicie o container em modo debug
docker-compose up --build
```

O debug estará disponível na porta `9229`. Configure seu IDE para conectar a esta porta.

## 📦 Volumes Docker

- `node_modules`: Cache das dependências
- `generated`: Cliente Prisma gerado
- `.docker/dbdata`: Dados persistentes do PostgreSQL

## 🔒 Produção

Para produção, use:

```bash
npm run docker:prod
```

Este comando:

- ✅ Usa multi-stage build otimizado
- ✅ Instala apenas dependências de produção
- ✅ Remove bind mounts para segurança
- ✅ Configura health checks
- ✅ Define restart policies

## 🚨 Troubleshooting

### Container não inicia

```bash
# Verifique os logs
docker-compose logs app

# Reconstrua do zero
npm run docker:clean
npm run docker:dev
```

### Hot-reload não funciona

- Certifique-se que `CHOKIDAR_USEPOLLING=true` está no `.env`
- Verifique se os volumes estão montados corretamente

### Problemas com Prisma

```bash
# Regenere o cliente Prisma
docker-compose exec app npx prisma generate

# Reset completo do banco
docker-compose exec app npx prisma migrate reset
```

### Banco não conecta

```bash
# Verifique se o PostgreSQL está rodando
docker-compose logs db

# Teste a conexão
docker-compose exec app nc -z db 5432
```

## 📚 Documentação Adicional

- [NestJS Documentation](https://docs.nestjs.com/)
- [Prisma Documentation](https://www.prisma.io/docs/)
- [Docker Documentation](https://docs.docker.com/)
[circleci-url]: https://circleci.com/gh/nestjs/nest

  <p align="center">A progressive <a href="http://nodejs.org" target="_blank">Node.js</a> framework for building efficient and scalable server-side applications.</p>
    <p align="center">
<a href="https://www.npmjs.com/~nestjscore" target="_blank"><img src="https://img.shields.io/npm/v/@nestjs/core.svg" alt="NPM Version" /></a>
<a href="https://www.npmjs.com/~nestjscore" target="_blank"><img src="https://img.shields.io/npm/l/@nestjs/core.svg" alt="Package License" /></a>
<a href="https://www.npmjs.com/~nestjscore" target="_blank"><img src="https://img.shields.io/npm/dm/@nestjs/common.svg" alt="NPM Downloads" /></a>
<a href="https://circleci.com/gh/nestjs/nest" target="_blank"><img src="https://img.shields.io/circleci/build/github/nestjs/nest/master" alt="CircleCI" /></a>
<a href="https://discord.gg/G7Qnnhy" target="_blank"><img src="https://img.shields.io/badge/discord-online-brightgreen.svg" alt="Discord"/></a>
<a href="https://opencollective.com/nest#backer" target="_blank"><img src="https://opencollective.com/nest/backers/badge.svg" alt="Backers on Open Collective" /></a>
<a href="https://opencollective.com/nest#sponsor" target="_blank"><img src="https://opencollective.com/nest/sponsors/badge.svg" alt="Sponsors on Open Collective" /></a>
  <a href="https://paypal.me/kamilmysliwiec" target="_blank"><img src="https://img.shields.io/badge/Donate-PayPal-ff3f59.svg" alt="Donate us"/></a>
    <a href="https://opencollective.com/nest#sponsor"  target="_blank"><img src="https://img.shields.io/badge/Support%20us-Open%20Collective-41B883.svg" alt="Support us"></a>
  <a href="https://twitter.com/nestframework" target="_blank"><img src="https://img.shields.io/twitter/follow/nestframework.svg?style=social&label=Follow" alt="Follow us on Twitter"></a>
</p>
  <!--[![Backers on Open Collective](https://opencollective.com/nest/backers/badge.svg)](https://opencollective.com/nest#backer)
  [![Sponsors on Open Collective](https://opencollective.com/nest/sponsors/badge.svg)](https://opencollective.com/nest#sponsor)-->

## Description

[Nest](https://github.com/nestjs/nest) framework TypeScript starter repository.

## Project setup

```bash
$ npm install
```

## Compile and run the project

```bash
# development
$ npm run start

# watch mode
$ npm run start:dev

# production mode
$ npm run start:prod
```

## Run tests

```bash
# unit tests
$ npm run test

# e2e tests
$ npm run test:e2e

# test coverage
$ npm run test:cov
```

## Deployment

When you're ready to deploy your NestJS application to production, there are some key steps you can take to ensure it runs as efficiently as possible. Check out the [deployment documentation](https://docs.nestjs.com/deployment) for more information.

If you are looking for a cloud-based platform to deploy your NestJS application, check out [Mau](https://mau.nestjs.com), our official platform for deploying NestJS applications on AWS. Mau makes deployment straightforward and fast, requiring just a few simple steps:

```bash
$ npm install -g @nestjs/mau
$ mau deploy
```

With Mau, you can deploy your application in just a few clicks, allowing you to focus on building features rather than managing infrastructure.

## Resources

Check out a few resources that may come in handy when working with NestJS:

- Visit the [NestJS Documentation](https://docs.nestjs.com) to learn more about the framework.
- For questions and support, please visit our [Discord channel](https://discord.gg/G7Qnnhy).
- To dive deeper and get more hands-on experience, check out our official video [courses](https://courses.nestjs.com/).
- Deploy your application to AWS with the help of [NestJS Mau](https://mau.nestjs.com) in just a few clicks.
- Visualize your application graph and interact with the NestJS application in real-time using [NestJS Devtools](https://devtools.nestjs.com).
- Need help with your project (part-time to full-time)? Check out our official [enterprise support](https://enterprise.nestjs.com).
- To stay in the loop and get updates, follow us on [X](https://x.com/nestframework) and [LinkedIn](https://linkedin.com/company/nestjs).
- Looking for a job, or have a job to offer? Check out our official [Jobs board](https://jobs.nestjs.com).

## Support

Nest is an MIT-licensed open source project. It can grow thanks to the sponsors and support by the amazing backers. If you'd like to join them, please [read more here](https://docs.nestjs.com/support).

## Stay in touch

- Author - [Kamil Myśliwiec](https://twitter.com/kammysliwiec)
- Website - [https://nestjs.com](https://nestjs.com/)
- Twitter - [@nestframework](https://twitter.com/nestframework)

## License

Nest is [MIT licensed](https://github.com/nestjs/nest/blob/master/LICENSE).
