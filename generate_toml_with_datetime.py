import tomli_w
import datetime
import random
import string

# Gerar um nome aleatório para o arquivo
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.toml"

# Criar dados com datetime atual
data = {
    "config": {
        "timestamp": datetime.datetime.now().isoformat()
    }
}

# Escrever no arquivo TOML
with open(filename, 'wb') as f:
    tomli_w.dump(data, f)

print(f"Arquivo TOML criado: {filename}")
print(f"Conteúdo: {data}")