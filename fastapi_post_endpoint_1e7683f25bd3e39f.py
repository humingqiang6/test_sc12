from fastapi import FastAPI
import uvicorn
from typing import Dict, Any
import random
import string

app = FastAPI()

@app.post("/data")
async def receive_post_data(item: Dict[Any, Any]):
    """
    Accepts a POST request with JSON data and returns a confirmation
    """
    # Process the received data (in a real app, you might save to DB, etc.)
    print(f"Received POST data: {item}")
    
    # Generate a random filename for demonstration
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".json"
    
    # In a real application, you might save the data to a file or database
    # with open(random_filename, 'w') as f:
    #     json.dump(item, f)
    
    return {
        "message": "POST request received successfully",
        "received_data_size": len(str(item)),
        "random_filename": random_filename,
        "data": item
    }

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)