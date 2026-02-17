# Use Node 20
FROM node:20-alpine

# Install build dependencies for better-sqlite3
RUN apk add --no-cache python3 make g++ bash git

WORKDIR /app

# Copy only package files first
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the project
COPY . .

# Optional: remove tsconfig.json to prevent TS compile issues
RUN rm -f tsconfig.json

# Build Strapi admin panel
RUN npm run build

# Expose port
EXPOSE 1337

# Start Strapi in production mode
CMD ["npm", "run", "start"]

# Set environment variables
ENV DATABASE_CLIENT=sqlite
ENV DATABASE_FILENAME=./data/data.db
