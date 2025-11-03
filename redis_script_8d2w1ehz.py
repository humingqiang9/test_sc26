import redis
import random
import string

def set_redis_key():
    """
    Connects to Redis and sets a key-value pair.
    """
    try:
        # Connect to Redis (assuming default localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key name
        random_key = 'random_key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        random_value = 'random_value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=15))
        
        # Set the key-value pair in Redis
        result = r.set(random_key, random_value)
        
        if result:
            print(f"Successfully set key '{random_key}' with value '{random_value}'")
        else:
            print("Failed to set key-value in Redis")
            
        # Verify the value was set
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
    except Exception as e:
        print(f"Error connecting to Redis or setting key-value: {e}")

if __name__ == "__main__":
    set_redis_key()