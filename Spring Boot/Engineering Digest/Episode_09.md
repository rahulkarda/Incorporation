# One-Stop Solution: Installing MongoDB

## What Is MongoDB
MongoDB is a NoSQL document database — stores data as JSON-like documents (BSON).
It’s widely used in modern apps for flexibility, scalability, and fast development

## Install MongoDB
macOS
brew tap mongodb/brew
brew install mongodb-community
brew services start mongodb-community

MongoDB will now run in background

On all systems, after install, start the server with:
mongod --dbpath /path/to/data

Then connect using the shell or tools

## MongoDB Shell (mongosh)
mongosh is Mongo’s interactive shell to run commands like:

mongosh
show dbs
use mydb
db.users.insertOne({ name: "Alice" })
db.users.find()

This lets you interact with the database directly

## MongoDB Compass (GUI Tool)
MongoDB Compass is a visual interface to explore and manage your databases — view documents, run queries, analyze schema, manage indexes, etc
Install Compass
Download from the official Compass page
Run the installer and open the app
Enter your connection string (e.g., mongodb://localhost:27017) to connect to your local MongoDB instance

## MongoDB in Docker 
You can run MongoDB in Docker without local install:
docker run -d -p 27017:27017 --name mongo mongo:latest

## MongoDB Tools
| Tool              | What it is              | Purpose                              |
| ----------------- | ----------------------- | ------------------------------------ |
| mongodb-atlas-cli | Atlas command line tool | Manage MongoDB Atlas cloud clusters  |
| mongosh           | MongoDB shell client    | Run MongoDB queries and commands     |
| mongod            | MongoDB server          | Runs database engine and stores data |
