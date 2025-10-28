import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event data passed to the Lambda function
    context (object): Runtime information about the Lambda function
    
    Returns:
    dict: A response object containing the success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'headers': {
            'Content-Type': 'application/json'
        },
        'body': json.dumps({
            'message': 'Success! Lambda function executed successfully.',
            'status': 'OK'
        })
    }
    
    return response


# Example test event (optional, for local testing)
if __name__ == "__main__":
    # Simulate a test event
    test_event = {}
    test_context = type('Context', (object,), {
        'function_name': 'test_lambda',
        'function_version': '$LATEST',
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test_lambda',
        'memory_limit_in_mb': '128',
        'aws_request_id': 'c6af9ac6-7b61-11e6-9a4c-9801bba71624',
        'log_group_name': '/aws/lambda/test_lambda',
        'log_stream_name': '2016/11/14/[$LATEST]f2d4b2ef2e3c4877a3a4c3d4b2ef2e3c'
    })()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))