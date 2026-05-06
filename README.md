# Myapp - Rails API

A simple Ruby on Rails backend API with posts and comments.

## Requirements

- Ruby 3.2+
- Bundler

## Setup

```bash
export GEM_HOME="$HOME/.gems" && export PATH="$HOME/.gems/bin:$PATH"
bundle install
bin/rails db:setup
```

## Start Server

```bash
bin/rails server -p 3001
```

## API Endpoints

### Health Check

```
GET /up
```

### Posts

```
GET    /posts          # List all posts
POST   /posts          # Create a post
GET    /posts/:id      # Get a post
PATCH  /posts/:id      # Update a post
DELETE /posts/:id      # Delete a post
```

### Comments (nested under posts)

```
GET    /posts/:post_id/comments      # List comments
POST   /posts/:post_id/comments      # Create a comment
DELETE /posts/:post_id/comments/:id   # Delete a comment
```

## Example Requests

### Create a post

```bash
curl -X POST http://localhost:3001/posts \
  -H "Content-Type: application/json" \
  -d '{"post": {"title": "Hello", "body": "My first post", "published": true}}'
```

### Add a comment

```bash
curl -X POST http://localhost:3001/posts/1/comments \
  -H "Content-Type: application/json" \
  -d '{"comment": {"author": "Jane", "body": "Nice post!"}}'
```

### Update a post

```bash
curl -X PATCH http://localhost:3001/posts/1 \
  -H "Content-Type: application/json" \
  -d '{"post": {"title": "Updated Title"}}'
```

### Delete a post

```bash
curl -X DELETE http://localhost:3001/posts/1
```

## Stack

- Rails 8.1.3 (API mode)
- SQLite
- Puma
