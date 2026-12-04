#!/bin/bash

# 1. O ficheiro a dividir vem como primeiro argumento
ficheiro=$1

# 2. Contar as linhas do ficheiro (só o número)
total=$(wc -l < $ficheiro)

# 3. Calcular 80% para treino
n_treino=$(( total * 80 / 100 ))

# 4. Calcular as linhas que sobram para teste
n_teste=$(( total - n_treino ))

# 5. Criar os ficheiros
head -n $n_treino $ficheiro > data/treino.txt
tail -n $n_teste $ficheiro > data/teste.txt

# 6. Mostrar um resumo
echo "Total: $total | Treino: $n_treino | Teste: $n_teste"
