#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def connect_and_select():
    """
    Connect to MySQL database and execute a SELECT query
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        # These can be modified or loaded from environment variables
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        
        # Establish connection
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            print(f"Successfully connected to MySQL database: {database}")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query
            # This is a generic example - modify as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Get column names
            column_names = [desc[0] for desc in cursor.description]
            print(f"Column names: {column_names}")
            
            print(f"Total number of records: {len(records)}")
            
            # Print records
            for record in records:
                print(record)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()
            print("MySQL connection is closed")


def select_with_conditions(table_name, conditions=None):
    """
    Execute a SELECT query with optional WHERE conditions
    
    Args:
        table_name (str): Name of the table to query
        conditions (dict): Dictionary of column-value pairs for WHERE clause
    """
    connection = None
    cursor = None
    
    try:
        # Database connection parameters
        host = os.getenv('DB_HOST', 'localhost')
        database = os.getenv('DB_NAME', 'your_database')
        user = os.getenv('DB_USER', 'your_username')
        password = os.getenv('DB_PASSWORD', 'your_password')
        
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Build query with conditions
            if conditions:
                where_clause = " AND ".join([f"{key} = %s" for key in conditions.keys()])
                query = f"SELECT * FROM {table_name} WHERE {where_clause}"
                values = tuple(conditions.values())
                cursor.execute(query, values)
            else:
                query = f"SELECT * FROM {table_name}"
                cursor.execute(query)
            
            records = cursor.fetchall()
            column_names = [desc[0] for desc in cursor.description]
            
            print(f"Query executed: {cursor.statement}")
            print(f"Results: {len(records)} records found")
            
            for record in records:
                print(dict(zip(column_names, record)))
                
    except Error as e:
        print(f"Error while executing SELECT query: {e}")
        
    finally:
        if cursor:
            cursor.close()
        if connection and connection.is_connected():
            connection.close()


if __name__ == "__main__":
    print("Executing SELECT query on MySQL...")
    connect_and_select()
    
    # Example with conditions (uncomment and modify as needed)
    # select_with_conditions("your_table", {"id": 1})