
# Projeto SO: Abreviaturas para o Sistema Eugénio

Trabalho Prático 1 de Sistemas Operativos (Engenharia Informática, ESTG-IPBeja).

Geração automática de abreviaturas para o sistema [Eugénio](https://labsi2.ipbeja.pt/eugenio/) com três técnicas (contração, truncagem e uma estratégia livre) e avaliação da poupança de caracteres, usando só ferramentas Linux (Bash, AWK, sed, tr, sort, uniq).

Autor: David Destapado

## Requisitos

- Linux com Bash
- `gawk` (GNU Awk): `sudo apt install gawk`
- `sed`, `tr`, `sort`, `uniq`, `cut`, `head`, `tail`, `wc`, `grep`

## Estrutura

```
data/        corpus (frasesPublico10000.txt) e amostra de teste
scripts/     scripts Bash
resultados/  dicionários de abreviaturas e resultados da simulação
relatorio/   relatório do trabalho
```

## Scripts

| Script | O que faz |
|---|---|
| `dividir.sh` | Divide o corpus em 80% treino e 20% teste (`data/treino.txt`, `data/teste.txt`) |
| `preparar_vocabulario.sh` | Limpa o treino e gera as palavras com frequências (`resultados/frequencias.txt`) |
| `contracao.sh` | Abordagem 1: mantém a primeira letra e remove as restantes vogais |
| `truncagem.sh` | Abordagem 2: menor prefixo (mínimo 2 letras) ainda livre |
| `metodo3.sh` | Abordagem 3: truncagem guiada pela frequência × comprimento |
| `simulacao.sh` | Simula a escrita do texto de teste e calcula a poupança |

Os dicionários têm duas colunas separadas por tabulação (abreviatura, palavra): `abreviaturas_contracao.txt`, `abreviaturas_truncagem.txt` e `abreviaturas_metodo3.txt`.

## Como executar

A partir da raiz do repositório:

```bash
chmod u+x scripts/*.sh
scripts/dividir.sh data/frasesPublico10000.txt
scripts/preparar_vocabulario.sh data/treino.txt
scripts/contracao.sh resultados/frequencias.txt
scripts/truncagem.sh resultados/frequencias.txt
scripts/metodo3.sh resultados/frequencias.txt
scripts/simulacao.sh resultados/abreviaturas_contracao.txt data/teste.txt
scripts/simulacao.sh resultados/abreviaturas_truncagem.txt data/teste.txt
scripts/simulacao.sh resultados/abreviaturas_metodo3.txt data/teste.txt
```

`treino.txt`, `teste.txt` e `frequencias.txt` são ficheiros gerados pelos scripts.

## Resultados (texto de teste, 2000 linhas)

| | Contração | Truncagem | Método livre |
|---|---|---|---|
| Palavras substituídas | 7219 | 7544 | 8223 |
| Caracteres originais | 91 142 | 91 142 | 91 142 |
| Caracteres após substituição | 69 780 | 66 728 | 65 601 |
| **Poupança** | **23,44%** | **26,79%** | **28,02%** |

Os detalhes, o código explicado e a comparação estão no relatório.

## Nota

Foi utilizado um assistente de IA (Claude) como apoio à análise, à explicação de comandos e à depuração.
