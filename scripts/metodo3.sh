#!/bin/bash

# Uso: scripts/metodo3.sh resultados/frequencias.txt
# Método livre: truncagem guiada pela poupança potencial (frequência x comprimento).

if [ $# -ne 1 ]
then
echo "Uso: $0 ficheiro_de_frequencias"
exit 1
fi

frequencias=$1

if [ ! -f $frequencias ]
then
echo "Erro: o ficheiro $frequencias não existe"
exit 1
fi

ordenadas=resultados/ordenadas_metodo3.tmp
saida=resultados/abreviaturas_metodo3.txt

# 1. Poupança potencial = frequência x (comprimento - 1), para palavras com 2 ou mais letras
gawk 'length($2)>=2{print $1*(length($2)-1), $2}' $frequencias | sort -g -r > $ordenadas

# 2. Atribuir o menor prefixo livre, por ordem de poupança potencial
gawk '
NR==FNR{existe[$2]=1}
NR!=FNR{
p=$2
feito=0
for(k=1;k<length(p) && feito==0;k++){
pref=substr(p,1,k)
if(existe[pref]=="" && usada[pref]==""){
usada[pref]=1
print pref "\t" p
feito=1
}
}
}' $frequencias $ordenadas > $saida

rm $ordenadas
echo "Abreviaturas geradas: $(wc -l < $saida)"
