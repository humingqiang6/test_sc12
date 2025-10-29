#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            # Make request to the URL
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            # Parse the HTML content
            soup = BeautifulSoup(response.text, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else 'No title found'
            
            results.append((url, title))
            print(f"Title for {url}: {title}")
            
            # Be respectful - add a small delay between requests
            time.sleep(1)
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
        except Exception as e:
            print(f"Error parsing {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
    
    return results

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page with HTML
        'https://example.com',       # Example domain
        'github.com',                # GitHub
        'https://httpbin.org/json'   # JSON endpoint (might not have a title)
    ]
    
    print("Starting to scrape page titles...")
    print("-" * 50)
    
    titles = scrape_page_titles(urls)
    
    print("-" * 50)
    print("Scraping completed!")
    
    # Optionally save results to a file
    with open('scraped_titles.txt', 'w', encoding='utf-8') as f:
        for url, title in titles:
            f.write(f"{url} | {title}\n")
    
    print("Results saved to 'scraped_titles.txt'")

if __name__ == "__main__":
    main()