import zipfile
from pathlib import Path

# Files to include
files = ["index.html", "index.js", "index.wasm", "index.data"]
output = "web_build.zip"
resources_dir = Path("resources")

# Create zip
with zipfile.ZipFile(output, "w", zipfile.ZIP_DEFLATED) as zipf:
    for f in files:
        path = Path(f)
        if path.exists():
            zipf.write(path, arcname=path.name)
        else:
            print(f"Warning: {f} not found, skipping")
    if resources_dir.exists():
        for file in resources_dir.rglob("*"):
            if file.is_file():
                zipf.write(file, arcname=file.relative_to(Path(".")))
    else:
        print("Warning: resources folder not found, skipping")

print(f"Created {output}")
