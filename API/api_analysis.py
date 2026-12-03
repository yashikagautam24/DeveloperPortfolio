import json

# Read GitHub profile data
with open("API/github_profile.json", "r") as file:
    profile = json.load(file)

# Read JSONPlaceholder posts
with open("API/sample_posts.json", "r") as file:
    posts = json.load(file)

# Display GitHub profile information
print("GITHUB PROFILE SUMMARY")
print("----------------------")
print("Name:", profile.get("name"))
print("Username:", profile.get("login"))
print("Public Repositories:", profile.get("public_repos"))
print("Followers:", profile.get("followers"))

# Display posts information
print("\nJSONPLACEHOLDER API SUMMARY")
print("---------------------------")
print("Total Posts:", len(posts))

if posts:
    print("First Post Title:", posts[0].get("title"))