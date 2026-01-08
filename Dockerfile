FROM node:22-alpine

# Create app directory
WORKDIR /usr/src/app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy source
COPY . .

# Build NestJS
RUN npm run build

# Cloud Run uses port 8080
ENV PORT=8080
EXPOSE 8080

# Start app
CMD ["npm", "run", "start:prod"]