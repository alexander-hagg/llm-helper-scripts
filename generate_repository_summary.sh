#!/bin/bash

# Define the output file name
OUTPUT_FILE="project_summary.md"

# Clear the output file if it exists
> $OUTPUT_FILE

# Write the header for the markdown file
echo "### Project Structure and Code" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "The following is a directory tree of the project, including only Python (.py) files." >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

# Generate the directory tree of Python files only
find . -not -path '*/\.*' -type f -name "*.py" -print | sed -e 's/[^-A-Za-z0-9_.]//g' -e 's/.*/<p>&<\/p>/g' >> /dev/null # This is just a placeholder to show the user what the command should do
tree -I "__pycache__|.git" --prune -f -P "*.py" >> $OUTPUT_FILE 2>/dev/null

echo "" >> $OUTPUT_FILE
echo "---" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "### Code Content" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "The following sections contain the content of each Python file. Each section is clearly labeled with the file's path." >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE

# Find all Python files and loop through them
find . -not -path '*/\.*' -type f -name "*.py" | while read -r file; do
    # Add a heading for the file
    echo "#### \`$file\`" >> $OUTPUT_FILE
    echo "" >> $OUTPUT_FILE

    # Add the code content inside a code block
    echo "\`\`\`python" >> $OUTPUT_FILE
    cat "$file" >> $OUTPUT_FILE
    echo "\`\`\`" >> $OUTPUT_FILE
    echo "" >> $OUTPUT_FILE
done

echo "---" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "### Instructions for the LLM" >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "Please analyze the provided project structure and code to provide a comprehensive summary." >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "- **Goals:** Summarize the main purpose and goals of this application." >> $OUTPUT_FILE
echo "- **Methods:** Describe the core functionalities, key algorithms, and libraries used." >> $OUTPUT_FILE
echo "- **User Interaction:** Explain how a user would interact with the application, including inputs, outputs, and any user interface elements." >> $OUTPUT_FILE
echo "" >> $OUTPUT_FILE
echo "Thank you for your assistance." >> $OUTPUT_FILE

echo "Successfully generated $OUTPUT_FILE 🚀"