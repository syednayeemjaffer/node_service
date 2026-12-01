FROM node:20-alpine AS production
WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

# Copy the built app from the builder stage
COPY . .

EXPOSE 3000

# Start the app
CMD [ "npm" , "start" ]