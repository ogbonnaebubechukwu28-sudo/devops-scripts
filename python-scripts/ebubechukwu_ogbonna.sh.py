
import subprocess

# Safe mode message
print("Running in Dry-Run Mode: No files will actually be deleted.")
print("")

# Run the ls command
result = subprocess.run(["ls"], capture_output=True, text=True)

# Basic validation
if result.returncode != 0:
    print("ERROR: Command failed. Folder may not exist.")
else:
    # Get the list of files
    files = result.stdout.splitlines()

    # Print total number of files
    print(f"Total files found: {len(files)}")
    print("")

    # File filtering logic
    print("Scanning for temporary files...")
    print("")
    for file in files:
        if file.endswith(".tmp") or file.endswith(".log"):
            print(f"FOUND: {file} - Ready for deletion.")
