# Stage 1: Build static assets with Parcel
FROM node:22-alpine AS builder
WORKDIR /app
# Install dependencies first to leverage Docker layer caching
COPY package*.json ./
RUN npm ci
# Copy site source files and build into /app/dist
COPY . .
RUN npx parcel build "src/index.html" --dist-dir dist --public-url "/"

# Stage 2: Serve static output with Nginx
FROM nginx:1.27-alpine
# Copy bundled output from the builder stage
COPY --from=builder /app/dist /usr/share/nginx/html
