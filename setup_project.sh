#!/bin/bash

# 1. Prompt the user for new values
# Using -r to prevent backslash mangling (Fixes SC2162)
read -rp "Enter new Warning threshold (e.g., 85): " new_warning
read -rp "Enter new Failure threshold (e.g., 60): " new_failure

# 2. Set default values if input is empty
new_warning=${new_warning:-75}
new_failure=${new_failure:-50}

# 3. Apply changes to the config file using sed
# Ensure the path points to the 'Helpers' directory
sed -i "s/\(\"warning_threshold\": \)[0-9]*/\1$new_warning/" Helpers/config.json
sed -i "s/\(\"failure_threshold\": \)[0-9]*/\1$new_failure/" Helpers/config.json

# 4. Verify the changes
echo "--------------------------------"
echo "Configuration updated successfully!"
echo "Current content of Helpers/config.json:"
cat Helpers/config.json
echo -e "\n--------------------------------"
