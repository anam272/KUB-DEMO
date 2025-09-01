# Use official Node.js LTS image
FROM node:20

# Set working directory
WORKDIR /usr/src/app

# Copy package.json and install dependencies
COPY package.json ./
RUN npm install

# Copy the app code
COPY app.js ./

# Expose port 8080
EXPOSE 8080

# Start the app
CMD ["node", "app.js"]
