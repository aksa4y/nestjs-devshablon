FROM node:18-alpine

# 🔥 ВАЖНО: Установить зависимости для компиляции bcrypt
RUN apk add --no-cache python3 make g++

WORKDIR /app

# 🔥 Копируем ТОЛЬКО package.json (НЕ node_modules!)
COPY package*.json ./

# 🔥 Устанавливаем зависимости ВНУТРИ контейнера
RUN npm install --legacy-peer-deps

# 🔥 Копируем исходный код (НО НЕ node_modules!)
COPY . .

# 🔥 ИСКЛЮЧИ node_modules из COPY (если есть .dockerignore)
EXPOSE 5000

CMD ["npm", "run", "start:dev"]