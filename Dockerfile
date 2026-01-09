# Step 1: Use official Node.js 25 image
FROM oven/bun:1-alpine

# Step 2: Set working directory
WORKDIR /app

# Step 3: Copy package files
COPY package*.json ./

# Step 4: Install dependencies
RUN bun install

# Step 5: Copy rest of the code
COPY . .

# Step 6: Generate Prisma Client
RUN DATABASE_URL="mysql://appamd:4sXMgJ+7T7@3.80.51.212:3306/amiradnan_loyalty" bunx prisma generate

# Step 7: Expose application port
EXPOSE 5000

# Step 8: Start the server
CMD ["bun", "run", "dev"]