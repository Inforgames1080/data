import pandas as pd
import matplotlib.pyplot as plt

# Criar DataFrame com os dados fornecidos
dados = [
    ["25/10/2025", "Hertha BSC vs Fortuna Düsseldorf", 99.41],
    ["25/10/2025", "Arminia Bielefeld vs SV Elversberg", 95.50],
    ["24/10/2025", "Werder Bremen vs 1. FC Union Berlin", 84.27],
    ["24/10/2025", "FC Schalke 04 vs SV Darmstadt 98", 86.22],
    ["23/10/2025", "Nottingham Forest vs FC Porto", 92.42],
    ["23/10/2025", "Fenerbahçe SK vs VfB Stuttgart", 72.02],
    ["22/10/2025", "Real Madrid vs Juventus", 17.30],
    ["22/10/2025", "Galatasaray SK vs Bodø/Glimt", 39.79],
    ["22/10/2025", "Shanghai Shenhua vs FC Seoul", 74.89],
    ["22/10/2025", "Gangwon FC vs Vissel Kobe", 79.64],
    ["21/10/2025", "Bayer 04 Leverkusen vs Paris Saint-Germain", 50.57],
    ["20/10/2025", "EC Juventude vs Red Bull Bragantino", 63.63],
    ["20/10/2025", "West Ham vs Brentford", 52.23],
]

# Criar DataFrame
df = pd.DataFrame(dados, columns=["Data", "Jogo", "Valor (R$)"])

# Converter coluna de data para formato datetime e ordenar
df["Data"] = pd.to_datetime(df["Data"], format="%d/%m/%Y")
df = df.sort_values("Data")

# Calcular total acumulado
df["Total Acumulado (R$)"] = df["Valor (R$)"].cumsum()

# Criar gráfico de linha acumulativo
plt.figure(figsize=(10,6))
plt.plot(df["Data"], df["Total Acumulado (R$)"], marker="o", linestyle="-")
plt.title("Total Acumulado de Apostas ao Longo do Tempo", fontsize=14)
plt.xlabel("Data")
plt.ylabel("Total Acumulado (R$)")
plt.grid(True)
plt.tight_layout()
plt.show()
