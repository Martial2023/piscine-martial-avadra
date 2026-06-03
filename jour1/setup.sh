#!/bin/bash

# Partie A : Navigation et creation
echo "Partie A : Navigation et creation "
echo "Affichage du chemin absolu du dossier courant"
pwd

echo "Affichage du contenu de ce dossier"
ls

DOSSIER="ama_piscine"
echo "Creation sinon du dossier $DOSSIER"
if [ -d "ama_piscine" ]; then
	echo "Attention le dossier $DOSSIER existe deja"
else
	echo "Creation du dossier $DOSSIER"
	mkdir $DOSSIER
fi


cd $DOSSIER
pwd

# Creation des sous-dossier jour1 jour2 et jour3
echo "Creation des sous-dossier jour1 jour2 et jour3"
mkdir -p jour1 jour2 jour3
echo "Sous-dossiers crees"

cd jour1
pwd

# Creation des fichiers script.sh notes.txt donnees.csv rapport.md
echo "Creation des fichiers dans jour1 script.sh notes.txt donnees.csv rapport.md"
touch script.sh notes.txt donnees.csv rapport.md

echo "Affichage du contenu de jour1"
ls -la

echo "Partie B: Manipulation de contenu"

# Question 8 et 9
echo "Creation du contenu du fichier notes.txt"

# Redirigeons le contenu dans notes.txt en utilisant > pour ecrire et >> pour ajouter du contenu
echo "AMA - Piscine Cohorte 2 - Jour 1" > notes.txt
echo "Etudiant : Martial" > notes.txt
echo "Date :  01/06/2026" >> notes.txt
echo "Statut : En cours" >> notes.txt

echo "Contenu du fichier notes.txt cree"

# Question 10
echo "Affichage du contenu de notes.txt dans le terminal"
cat notes.txt

# Question 11
echo "Affichons uniquement la premiere ligne"
head -n 1 notes.txt

# Question 12
echo "Affichons uniquement la derniere ligne"
tail -n 1 notes.txt

# Question 13 
echo "Nombre de lignes dans notes.txt"
wc -l notes.txt

# Question 14
echo "Recherche du mot Statut dans notes.txt"
grep -n "Statut" notes.txt


#Partie C: Copie, deplacement, suppression
echo "Partie C : Copie, deplacement, suppression"
echo "Copie de notes.txt dans jour2 et dans jour3 en deux commandes separees"
cp notes.txt ../jour2
cp notes.txt ../jour3

# Affichons le contenu de jour2 et jour3 pour verifier que la copie a reussi
echo "copie dans jour2 et jour3 terminee"
echo "Retour dans $DOSSIER"
pwd
cd ../
pwd

# Affichons le contenu de jour2 et jour3 pour verifier que la copie a reussi
echo "Affichons l’arborescence complete de tous les dossiers et fichiers"
ls -R


# Renommons le fichier donnees.csv en resultats_jour1.csv
echo "Renommons donnees.csv en resultats_jour1.csv"
mv donnees.csv resultats_jour1.csv

echo "Deplacons rapport.md depuis jour1 vers jour2"
mv jour1/rapport.md jour2/

echo "Suppression du fichier script.sh de jour1"
rm jour1/script.sh

echo "Verification du contenu final"
ls 


#Partie D: Recherche et informations systeme
# 
echo "Partie D : Recherche et informations systeme"

# Depuis ama_piscine, trouvons tous les fichiers .txt presents dans l’arborescence
echo "Depuis ama_piscine, trouvons tous les fichiers .txt presents dans l’arborescence"
find . -name "*.txt"

# Trouvons tous les fichiers dont le nom contient notes
echo "Trouvons tous les fichiers dont le nom contient notes"
find . -name "*notes*"


# Verifions que Python est installe sur le systeme et affichons sa version. Arret du script si Python n’est pas trouve
echo "Verification de python et arret de script sinon"
if command -v python3 &> /dev/null; then
	echo "Python est installe"
	python3 --version
else
	echo "Python non installe"
	exit 1
fi

echo "Affichage du chemin complet de l'executable Python"
which python3

echo "Affichons la liste de toutes les librairies Python installees et redirige cette liste dans un fichier librairies.txt dans jour1"
pip freeze > jour1/librairies.txt
echo "fichiers librairies.txt cree"

# Verifions que les librairies numpy, scipy et sympy sont installees en essayant de les importer dans Python. Affichons un message pour chaque librairie indiquant si elle est presente ou manquante
echo "Verification des librairies"
for lib in numpy scipy sympy; do
	if python3 -c "import $lib" 2>/dev/null; then
		echo "[OK] $lib"
	else
		echo "[MANQUANTE] $lib"
	fi
done

echo "arborescence creee"
echo "conte de notes.txt cree"
echo "liste des librairies verifiees"

echo "Fin du script"

