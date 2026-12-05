
# API Integration Summary

## 1. What is a REST API?

A REST API (Representational State Transfer) allows applications to communicate with each other over the internet using HTTP requests.

Common HTTP methods:
- GET: Retrieve data
- POST: Create new data
- PUT: Update existing data
- DELETE: Remove data

## 2. GitHub API

The GitHub REST API provides access to GitHub user information and repository data.

In this project, I used the GitHub API to retrieve my public profile information.

API Endpoint:
https://api.github.com/users/praptisharma11

The response was saved in:
API/github_profile.json

## 3. JSONPlaceholder API

JSONPlaceholder is a free fake online REST API used for testing and practising API requests.

In this project, I retrieved posts using:

https://jsonplaceholder.typicode.com/posts

The response was saved in:
API/sample_posts.json

Total posts retrieved: 100

## 4. HTTP Status Codes

- 200 OK: Request successful
- 201 Created: Resource created successfully
- 400 Bad Request: Invalid request
- 401 Unauthorized: Authentication required
- 404 Not Found: Resource not found
- 500 Internal Server Error: Server encountered an error

## 5. Role of curl and jq

### curl
curl is a command-line tool used to send HTTP requests and retrieve data from APIs.

### jq
jq is a command-line JSON processor used to filter, extract and format JSON data.

Example:

curl https://api.github.com/users/praptisharma11 | jq '{name, followers, public_repos}'

## 6. Conclusion

This task helped me understand REST APIs, HTTP requests, JSON responses and command-line tools.

I successfully retrieved GitHub profile information and JSONPlaceholder posts using curl and processed JSON data using jq.

