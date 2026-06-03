from math import comb

N = 200
K = 120
entre3_6 = 50
sans_emploi = 30
n = 3

# Calculons la probabilite que les 3 certifies choisis aient tous trouve un emploi dans les 3 mois
print("Calculons la probabilite que les 3 certifies choisis aient tous trouve un emploi dans les 3 mois")
p1 = comb(K, 3) * comb(N - K, 0) / comb(N, n)
print(f"La probabilite que les 3 certifies choisis aient tous trouve un emploi dans les 3 mois est : P(X = 3) = {p1:.4f}")

# Calculons la probabilite qu’exactement 1 des 3 certifies n’ait pas encore trouve d’emploi
print("\nCalculons la probabilite qu'exactement 1 des 3 certifies n'ait pas encore trouve d'emploi")
p2 = comb(sans_emploi, 1) * comb(N - sans_emploi, 2) / comb(N, n)
print(f"La probabilite qu'exactement 1 des 3 certifies n'ait pas encore trouve d'emploi est : P(X = 1) = {p2:.4f}")

# Calculons l'esperance et la variance
print("\nCalculons l'esperance E(X) et la variance V (X).")
E_x = n * (K / N)
V_x = n * (K / N) * ((N - K) / N) * (N - n) / (N - 1)
print(f"L'esperance E(X) est : {E_x:.4f}")
print(f"La variance V(X) est : {V_x:.4f}")


# Calculons la probabilite que X >=2
print("\nCalculons la probabilite que X >= 2")
p4 = p1 + comb(K, 2) * comb(N - K, 1) / comb(N, n)
print(f"La probabilite que X >= 2 est : P(X >= 2) = {p4:.4f}")