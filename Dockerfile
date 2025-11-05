# Use an official Node.js runtime as base image
FROM node:20-alpine

# Set working directory inside container
WORKDIR /usr/src/app

# Copy package files first (for better layer caching)
COPY package*.json ./

# Install only production dependencies
RUN npm ci --omit=dev

# Copy the rest of your application code
COPY . .

# Expose the port your app listens on (change if needed)
EXPOSE 3000

# Define the container’s startup command
CMD ["node", "bin/www"]
