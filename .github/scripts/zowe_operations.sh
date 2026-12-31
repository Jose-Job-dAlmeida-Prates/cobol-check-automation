#!/bin/bash
# zowe_operations.sh
Copyright Contributors to the Open Mainframe Project's COBOL Programming Course
COBOL Programming
Course #4 3.2.0|
260924-1126
[24/44]
Scroll down to the ‘Commit new file’ section.
Add a commit message like “Add Zowe operations script in .github/scripts/”.
Ensure ‘Commit directly to the main branch’ is selected.
Click ‘Commit new file’.
Great! Now our Zowe operations script is in the repository, neatly organized in the .github/scripts/ directory.
Next, let’s update our GitHub Actions workflow to use this new script:
In your repository, navigate to the .github/workflows directory.
Click on the workflow file we created earlier (it might be named main.yml ).
# Convert username to lowercase
LOWERCASE_USERNAME=$(echo "$ZOWE_USERNAME" | tr '[:upper:]' '[:lower:]')
# Check if directory exists, create if it doesn't
if ! zowe zos-files list uss-files "/z/$LOWERCASE_USERNAME/cobolcheck" &>/dev/null; then
echo "Directory does not exist. Creating it..."
zowe zos-files create uss-directory /z/$LOWERCASE_USERNAME/cobolcheck
else
echo "Directory already exists."
fi
# Upload files
zowe zos-files upload dir-to-uss "./cobol-check" "/z/$LOWERCASE_USERNAME/cobolcheck" --recursive
--binary-files "cobol-check-0.2.9.jar"
# Verify upload
echo "Verifying upload:"
zowe zos-files list uss-files "/z/$LOWERCASE_USERNAME/cobolcheck"
