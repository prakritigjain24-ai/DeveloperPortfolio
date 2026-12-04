# API Summary

## What is a REST API?
A REST API allows applications to communicate with each other over HTTP.
It uses methods such as GET, POST, PUT, and DELETE to work with data.

## HTTP Status Codes
- 200 OK: The request was successful.
- 404 Not Found: The requested resource could not be found.

## What is jq?
jq is a command-line tool used to process and filter JSON data.

Example:
```bash
jq '.public_repos' API/github_profile.json


