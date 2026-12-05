#!/bin/bash

# Uso: scripts/preparar_vocabulario.sh data/treino.txt
# Gera a lista de palavras do treino com as respetivas frequências.

# Verificar que foi dado exatamente um argumento
if [ $# -ne 1 ]
then
echo "Uso: $0 ficheiro_de_treino"
exit 1
fi

treino=$1

# Limpeza e contagem:
# 1. tolower passa tudo a minúsculas (inclui maiúsculas acentuadas)
# 2. o primeiro sed troca por espaço tudo o que não é letra
# 3. o segundo sed trata de ª e º, que escapam ao intervalo a-z
# 4. tr coloca uma palavra por linha
# 5. grep -v remove as linhas vazias
# 6. sort e uniq -c agrupam e contam cada palavra
# 7. sort -g -r ordena da mais para a menos frequente
cat $treino | gawk '{print tolower($0)}' | sed 's/[^a-záàâãéêíóôõúçü]/ /g' | sed 's/[ªº]/ /g' | tr ' ' '\n' | grep -v '^$' | sort | uniq -c | sort -g -r > resultados/frequencias.txt

echo "Vocabulário gerado: $(wc -l < resultados/frequencias.txt) palavras distintas"
