"""Vulnerable Python app for bandit scanning."""
import os
import subprocess
import pickle
import yaml


# B105: Hardcoded password string
DATABASE_PASSWORD = "super_secret_password_123"

# B106: Hardcoded password in function argument
def connect_db(password="admin123"):
    pass


# B301: Use of pickle (insecure deserialization)
def load_user_data(data):
    return pickle.loads(data)


# B302: Use of marshal (insecure deserialization)
def load_config(data):
    import marshal
    return marshal.loads(data)


# B501: SSL verification disabled
def fetch_url():
    import requests
    return requests.get("https://internal.example.com", verify=False)


# B601: Shell injection via parametrized command
def run_command(user_input):
    os.system("echo " + user_input)


# B602: Subprocess with shell=True
def run_process(user_input):
    subprocess.call(user_input, shell=True)


# B303: Use of md5 (insecure hash)
def hash_data(data):
    import hashlib
    return hashlib.md5(data).hexdigest()


# B304: Use of des3 (weak cipher)
def encrypt_data(data):
    from cryptography.hazmat.primitives.ciphers import algorithms
    return algorithms.TripleDES(b"0123456789abcdef")


# B305: Use of cipher modes (weak IV)
def cipher_mode():
    from cryptography.hazmat.primitives.ciphers import modes
    return modes.CBC(b"0000000000000000")


# B307: Use of eval
def calculate(expression):
    return eval(expression)


# B310: Use of urllib with untrusted input
def fetch_page(url):
    import urllib.request
    return urllib.request.urlopen(url)


# B320: Use of lxml with XML parsing (XXE)
def parse_xml(data):
    from lxml import etree
    return etree.fromstring(data)


# B321: Use of ftplib (insecure)
def ftp_connect():
    from ftplib import FTP
    return FTP("ftp.example.com")


# B504: Use of ssl with weak protocol
def weak_ssl():
    import ssl
    ctx = ssl.SSLContext(ssl.PROTOCOL_TLSv1)
    return ctx


# B505: Use of weak cryptographic key
def weak_key():
    from cryptography.hazmat.primitives.asymmetric import rsa
    return rsa.generate_private_key(public_exponent=65537, key_size=1024)


if __name__ == "__main__":
    connect_db()
    run_command("test")
