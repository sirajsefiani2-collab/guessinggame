#!/usr/bin/env bash
# File: guessinggame.sh
# Jeu : deviner le nombre de fichiers dans le répertoire actuel

# Fonction qui compte les fichiers du répertoire actuel
function count_files {
	ls -1 | wc -l
}

correct=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinette !"

while [[ $guess -ne $correct ]]
do
	echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"
	read guess

	# Vérifier que la réponse est bien un nombre
	if ! [[ $guess =~ ^[0-9]+$ ]]
	then
		echo "Veuillez entrer un nombre entier valide."
		guess=-1
		continue
	fi

	if [[ $guess -lt $correct ]]
	then
		echo "Trop bas ! Essayez encore."
	elif [[ $guess -gt $correct ]]
	then
		echo "Trop haut ! Essayez encore."
	fi
done

echo "Félicitations ! Il y a bien $correct fichiers dans le répertoire."
