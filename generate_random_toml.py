import os
import random
import string

# Generate a random filename with .toml extension
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.toml'

# Rename the file
os.rename('/workspace/app_config.toml', f'/workspace/{random_name}')

print(f"Configuration file created: {random_name}")