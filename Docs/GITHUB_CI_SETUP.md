# GitHub Actions CI Setup for W3iOSEngine

1. Create a repository on GitHub (e.g., yourname/W3iOSEngine).
2. Push your code:
   git remote add origin https://github.com/USERNAME/REPO_NAME.git
   git push -u origin master
3. Add the following repository secrets in GitHub:
   - W3_ANDROID_REPO: The SSH or HTTPS URL for W3AndroidEngine (if private).
   - GH_PAT: A GitHub Personal Access Token with repo read access (if W3AndroidEngine is private).
