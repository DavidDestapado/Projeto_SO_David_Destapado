#!/bin/bash

# Uso: scripts/contracao.sh resultados/frequencias.txt
# Gera abreviaturas por contração: mantém a primeira letra e remove as restantes vogais.

if [ $# -ne 1 ]
then
echo "Uso: $0 ficheiro_de_frequencias"
exit 1
fi

frequencias=$1
candidatas=resultados/candidatas_contracao.tmp
saida=resultados/abreviaturas_contracao.txt

# Esvaziar o ficheiro temporário
> $candidatas

# Só palavras com 4 ou mais letras, da mais frequente para a menos frequente
for palavra in $(gawk 'length($2)>=4{print $2}' $frequencias)
do
primeira=$(echo $palavra | cut -c 1)
resto=$(echo $palavra | cut -c 2- | sed 's/[aeiouáàâãéêíóôõúü]//g')
echo "$primeira$resto $palavra" >> $candidatas
done

# Ficar só com as abreviaturas mais curtas que a palavra
# e, em caso de colisão, com a primeira (a mais frequente)
gawk 'length($1)<length($2) && usada[$1]==""{usada[$1]=1; print $1 "\t" $2}' $candidatas > $saida

rm $candidatas
echo "Abreviaturas geradas: $(wc -l < $saida)"
