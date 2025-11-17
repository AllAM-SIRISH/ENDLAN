# ---------- Stage 1: Build Vite React App ----------
FROM node:18-alpine AS build

# Set working directory
WORKDIR /app

# Copy dependency files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all frontend source code
COPY . .

# Build for production (Vite → dist folder)
RUN npm run build



# ---------- Stage 2: Serve Built App ----------
FROM node:18-alpine

WORKDIR /app

# Install static file server
RUN npm install -g serve

# Copy only the built files
COPY --from=build /app/dist ./dist

# Expose Vite build output port
EXPOSE 4173

# Start the static server
CMD ["serve", "-s", "dist", "-l", "4173"]
