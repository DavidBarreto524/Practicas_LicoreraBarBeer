import bcrypt

def generate_bcrypt_hash(password):
    # Generar el salt y el hash
    salt = bcrypt.gensalt()
    hashed = bcrypt.hashpw(password.encode('utf-8'), salt)
    return hashed.decode('utf-8')

# La contraseña que queremos encriptar
password = "Sencho524**"
hashed_password = generate_bcrypt_hash(password)
print(f"Contraseña encriptada: {hashed_password}")