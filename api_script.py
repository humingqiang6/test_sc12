#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and displays the response.
"""

import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using JSONPlaceholder API as an example
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_to_random_file(content):
    """
    Save the given content to a randomly named .py file
    """
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Get the API response
    api_data = call_rest_api()
    
    # Create content to save (the current script's content)
    script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and displays the response.
"""

import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using JSONPlaceholder API as an example
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_to_random_file(content):
    """
    Save the given content to a randomly named .py file
    """
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Get the API response
    api_data = call_rest_api()
    
    # Create content to save (the current script's content)
    script_content = # This would be the actual content of the script
    random_file = save_to_random_file(script_content)
'''
    
    # Actually save the current script's content to a random file
    with open(__file__, 'r') as original_file:
        original_content = original_file.read()
    
    random_file = save_to_random_file(original_content)
    
    print(f"Script executed successfully. API data retrieved and script saved to {random_file}")