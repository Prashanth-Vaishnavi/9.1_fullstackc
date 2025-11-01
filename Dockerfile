# -------------------------------
# Stage 1 — Build the React app
# -------------------------------

# Use an official Node.js image (lightweight version)
FROM node:18-alpine AS build

# Set the working directory inside the container
WORKDIR /app

# Copy only package.json and package-lock.json first
# This allows Docker to cache dependencies for faster builds
COPY package*.json ./

# Install dependencies (React, etc.)
RUN npm install

# Copy all remaining project files into the container
COPY . .

# Build the app for production (output goes into /app/build)
RUN npm run build



# -------------------------------
# Stage 2 — Serve the app with Nginx
# -------------------------------

# Use a lightweight Nginx image
FROM nginx:alpine

# Copy the React build output from Stage 1 to Nginx’s web directory
COPY --from=build /app/build /usr/share/nginx/html

# Expose port 80 so we can access the app in the browser
EXPOSE 80

# Start Nginx when the container runs
CMD ["nginx", "-g", "daemon off;"]
