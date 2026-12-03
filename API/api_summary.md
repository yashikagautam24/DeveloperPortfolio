# API Interaction Summary

## 1. What is a REST API?
A REST API allows two applications to communicate
with each other over the internet.
It uses HTTP methods to request and exchange data.

## 2. HTTP Status Codes Observed

- 200 OK: The request was successful.
- 404 Not Found: The requested resource was not found.

## 3. jq Filter Used

Command:
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'

Explanation:
- name: Displays the GitHub user's name.
- repos: Displays the number of public repositories.
- followers: Displays the number of followers.
- joined: Displays the account creation date.

The jq command extracts selected fields from JSON data.