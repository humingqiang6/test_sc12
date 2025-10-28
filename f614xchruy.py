def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event (dict): Event data passed to the Lambda function
        context (object): Runtime information of the Lambda function
    
    Returns:
        dict: Response object with success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! Lambda function executed successfully.',
            'status': 'ok'
        }
    }
    
    return response

# Example usage for testing locally
if __name__ == "__main__":
    # Simulate event and context
    test_event = {}
    test_context = type('Context', (object,), {'aws_request_id': 'test-id'})()
    
    result = lambda_handler(test_event, test_context)
    print(result)