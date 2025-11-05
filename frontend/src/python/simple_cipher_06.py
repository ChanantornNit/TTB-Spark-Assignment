def simpleCipher(encrypted, k):
    decrypted = ""
    k = int(k)
    
    for char in encrypted:
        current_pos = ord(char) - ord('A')    
        new_pos = (current_pos - k) % 26
        # Convert
        decrypted += chr(new_pos + ord('A'))
    
    return decrypted