# Use official Node.js image
FROM node:18 AS builder

WORKDIR /app

# Install dependencies
COPY package.json package-lock.json ./
RUN npm install

# Copy application code
COPY . .

# Build the application
RUN npm run build

# Production image
FROM node:18-slim

WORKDIR /app

# Copy built application from builder stage
COPY --from=builder /app ./

# Expose port
EXPOSE 3000

# Start application
CMD ["npm", "start"]

