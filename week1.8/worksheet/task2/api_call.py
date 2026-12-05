
import httpx

base_url = "https://dummyjson.com/"

content = "products"

url = base_url + content  # API request

response = httpx.get(url)   # API call

print(response.status_code)   # HTTP response

content = response.json()  # JSON data

products = content.get('products')

count = 0
for i in products:
    vals = i.values()
    current = ""
    for x in vals:
        current += str(x).lower()
    if 'apple' in current:
        print(current)
        count += 1

print(count)
#print(products)


