#!/bin/bash

# Uso: scripts/simulacao.sh dicionario.txt texto_de_teste.txt
# Simula a escrita do texto de teste usando o dicionário de abreviaturas.

if [ $# -ne 2 ]
then
echo "Uso: $0 dicionario texto_de_teste"
exit 1
fi

dicionario=$1
teste=$2

if [ ! -f $dicionario ] || [ ! -f $teste ]
then
echo "Erro: ficheiro inexistente"
exit 1
fi

# 1. Palavras do teste (mesma limpeza do treino, sem remover repetidas)
cat $teste | gawk '{print tolower($0)}' | sed 's/[^a-záàâãéêíóôõúçü]/ /g' | sed 's/[ªº]/ /g' | tr ' ' '\n' | grep -v '^$' > resultados/palavras_teste.txt

# 2. Simulação: o primeiro ficheiro é o dicionário, o segundo são as palavras
echo "Dicionário: $dicionario"
gawk '
NR==FNR{abr[$2]=$1}
NR!=FNR{
total++
orig+=length($1)
if(abr[$1]!=""){
subst++
abrev+=length(abr[$1])
}else{
abrev+=length($1)
}
}
END{
print "Palavras do texto:", total
print "Palavras substituidas:", subst
print "Caracteres originais:", orig
print "Caracteres apos substituicao:", abrev
printf "Poupanca: %.2f%%\n", (orig-abrev)/orig*100
}' $dicionario resultados/palavras_teste.txt
