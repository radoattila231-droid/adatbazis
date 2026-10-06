import hashlib

def get_file_sha256(file_path):
    # A Python 3.11+ beépített, leggyorsabb és legegyszerűbb módszere:
    with open(file_path, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()

if __name__ == "__main__":
    fajl_nev = "yes.txt"  # Ide írd a fájlod nevét / útvonalát

    try:
        hash_ertek = get_file_sha256(fajl_nev)
        print(f"A fájl: {fajl_nev}")
        print(f"SHA256: {hash_ertek}")
    except FileNotFoundError:
        print(f"[HIBA] A '{fajl_nev}' fájl nem található!")