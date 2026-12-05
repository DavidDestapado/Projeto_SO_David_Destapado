#!/bin/bash

# Uso: scripts/truncagem.sh resultados/frequencias.txt
# Gera abreviaturas por truncagem: o menor prefixo (mínimo 2 letras) ainda livre.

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

saida=resultados/abreviaturas_truncagem.txt

gawk '
# Palavras com 4 ou mais letras, por ordem de frequência
length($2)>=4 {
n++
lista[n]=$2
}
# Todas as palavras do vocabulário
{
existe[$2]=1
}
END{
for(i=1;i<=n;i++){
p=lista[i]
feito=0
for(k=2;k<length(p) && feito==0;k++){
pref=substr(p,1,k)
if(existe[pref]=="" && usada[pref]==""){
usada[pref]=1
print pref "\t" p
feito=1
}
}
}
}' $frequencias > $saida

echo "Abreviaturas geradas: $(wc -l < $saida)"
