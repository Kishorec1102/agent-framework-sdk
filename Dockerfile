FROM node:20-alpine

WORKDIR /app

# Install required packages directly (no package.json needed)
RUN npm install botbuilder @microsoft/teams-ai axios express

# Copy your single file
COPY server.js .

# Bot Framework default port
EXPOSE 3978

# Start the bot
CMD ["node", "server.js"]
