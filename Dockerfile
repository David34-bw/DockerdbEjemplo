FROM node:20-bullseye

WORKDIR /usr/src/app

RUN npm install -g @nestjs/cli@10

RUN test -d app || nest new app -p npm --skip-git --skip-install

WORKDIR /usr/src/app/app

RUN npm install

# Expón varios puertos (informativo). Asegúrate de que haya procesos escuchando.
EXPOSE 3000 3001 3002 5555

CMD ["npm", "run", "start:dev"]
