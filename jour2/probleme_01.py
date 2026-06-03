import sympy as sp
import math

z = sp.symbols('z')
I = sp.I

p = z**3 - (4-11*I)*z**2 - (22+30*I)*z + 68 + 54*I

print("Section A : Resolution de l'equation\n ")

print("Verifions que z = 2 + i est solution de l'equation")
test = sp.simplify(p.subs(z, 2 + I)) == 0
print(test)

print("\nResolvons l'equation p(z) = 0 dans C")
roots = sp.solve(p, z)
print("Les solutions sont :")
for i, root in enumerate(roots):
    print(f"Z{i+1} = {root}")

print("\nIdentifions Za, Zb, Zc parmi les solutions en respectant la contrainte sur les parties imaginaires")
sorted_roots = sorted(roots, key=lambda x: sp.im(x))
Za, Zb, Zc = sorted_roots
print(f"Za = {Za}, Zb = {Zb}, Zc = {Zc}")

print("Section B: Geometrie dans le plan complexe \n ")
# Calculons l'affixe du point D sachant que D est l’image de C par la translation de vecteur −−→BC.
Zd = Zc + (Zc - Zb)
print(f"L'affixe du point D est : Zd = {Zd}")

# Calculons les distances AB, BC et AC
print("\nCalculons les distances AB, BC et AC")
AB = sp.Abs(Zb - Za)
BC = sp.Abs(Zc - Zb)
AC = sp.Abs(Zc - Za)
print(f"Distance AB = {AB}")
print(f"Distance BC = {BC}")
print(f"Distance AC = {AC}")


# Verifie si le triangle ABC est rectangle
print("\nVerifions si le triangle ABC est rectangle")
sortes = sorted([AB, BC, AC])
is_right_triangle = math.isclose(sp.simplify(sortes[0]**2 + sortes[1]**2) - sp.simplify(sortes[2]**2), 0)
print(f"Le triangle ABC est rectangle : {is_right_triangle}")

# Calculons  l’aire du quadrilatere ABCD. Affiche le resultat arrondi a 2 decimales.
print("\nCalculons l'aire du quadrilatere ABCD")
aire_ABCD = sp.simplify(0.5 * sp.Abs((Zb - Za) * sp.conjugate(Zc - Za) - (Zc - Za) * sp.conjugate(Zb - Za)))
print(f"L'aire du quadrilatere ABCD est : {aire_ABCD.evalf():.2f} unités carrées")# Revise le Jour 3
