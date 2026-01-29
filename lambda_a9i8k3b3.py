import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function
        context: The context object containing runtime information
    
    Returns:
        dict: A response dictionary with status code and message
    """
    return {
        "statusCode": 200,
        "body": json.dumps({
            "message": "Success! Lambda function executed successfully.",
            "status": "success"
        })
    }
