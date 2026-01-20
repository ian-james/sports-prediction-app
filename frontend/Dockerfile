FROM node:20-slim
WORKDIR /app

# Copy package files
COPY package.json package-lock.json* ./
RUN npm install

# Copy the rest of the code
COPY . .

# Next.js dev port
EXPOSE 3000

CMD ["npm", "run", "dev"]
