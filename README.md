# Experimentação online controlada na América Latina

Dois artigos em LaTeX derivados de uma revisão multivocal de literatura (MLR)
sobre experimentação online controlada na América Latina, relatada segundo o
PRISMA 2020:

1. **Diagnóstico** (`main.tex`, em português): “Experimentação online controlada
   na América Latina: primeira fase de uma revisão multivocal da lacuna entre
   prática documentada e produção científica”, para a revista [AtoZ: novas
   práticas em informação e conhecimento](https://www.revistas.ufpr.br/atoz).
2. **Agenda** (`cibse/main.tex`, em inglês): “Experimenting under Scarcity: A
   Research Agenda for Online Controlled Experimentation Grounded in Latin
   American Industrial Practice”, para a trilha de ideias emergentes do
   [CIbSE 2027](https://conf.researchr.org/home/cibse-2027).

A divisão de conteúdo entre os dois, o cronograma e as pendências estão em
[`docs/plano-dois-artigos.md`](docs/plano-dois-artigos.md).

**Autor:** Marcus Garcia — Programa de Pós-Graduação em Ciência de Dados
(PPGCD), Universidade Federal do Paraná (UFPR)
· [ORCID 0009-0007-3907-9982](https://orcid.org/0009-0007-3907-9982)

## Estrutura

```
.
├── main.tex                              # artigo 1 (AtoZ)
├── referencias.bib                       # referências do artigo 1 (biblatex)
├── figuras/
│   └── figura1-paises-afiliacao.png      # Figura 1
├── cibse/
│   ├── main.tex                          # artigo 2 (CIbSE 2027)
│   ├── references.bib                    # referências do artigo 2 (BibTeX)
│   ├── sbc-fallback.sty                  # aproximação do modelo da SBC (rascunho)
│   └── Makefile
├── docs/
│   └── plano-dois-artigos.md             # plano, cronograma e pendências
├── Makefile                              # atalhos de compilação
└── .gitignore
```

## Compilação

Requer uma distribuição TeX com `biblatex`, `biblatex-apa` e **Biber**
(TeX Live 2021+, MiKTeX ou Overleaf).

```bash
make            # artigo 1: equivale a latexmk -pdf main.tex
make cega       # artigo 1 sem autoria, para avaliação por pares (main-cega.pdf)
make cibse      # artigo 2: cibse/main.pdf (pdfLaTeX + BibTeX)
```

O artigo 2 usa o modelo da SBC. Copie `sbc-template.sty` e `sbc.bst` do modelo
oficial para `cibse/`; sem eles, o rascunho compila com uma aproximação local.

Ou manualmente:

```bash
pdflatex main
biber    main
pdflatex main
pdflatex main
```

No **Overleaf**: definir o compilador como *pdfLaTeX* e o gerenciador de
bibliografia como *Biber* (Menu → Settings).

### Pacotes utilizados

`babel` (brazilian) · `csquotes` · `mathptmx` · `geometry` · `setspace` ·
`indentfirst` · `microtype` · `ragged2e` · `enumitem` · `booktabs` ·
`longtable` · `array` · `graphicx` · `caption` · `titlesec` ·
`biblatex` (style=apa) · `fancyhdr` · `hyperref`

## Decisões de formatação

- **Citações e referências** seguem a APA 7 em português, via
  `biblatex` com `style=apa` e `\DeclareLanguageMapping{brazilian}{brazilian-apa}`.
  Use `\textcite{chave}` para citação narrativa (*Quin et al., 2024* → “Quin et
  al. (2024)”) e `\parencite{chave}` para citação parentética.
- **Tabelas** usam `longtable` (não flutuantes), o que preserva a ordem de
  aparição do manuscrito original e permite quebra entre páginas, com repetição
  automática do cabeçalho.
- **Legendas** seguem o padrão APA: rótulo em negrito e título em linha própria
  nas tabelas; rótulo em negrito seguido do título nas figuras.
- Siglas e nomes próprios nos títulos do `.bib` estão protegidos por chaves
  (`{A/B}`, `{OpenAlex}`, `{AACODS}`, `{LATAM}`) para não serem rebaixados pelo
  *sentence case* da APA.
- O PDF gerado é ignorado pelo Git por padrão; remova `main.pdf` do
  `.gitignore` caso queira versioná-lo.

## Notas de conversão

Este manuscrito foi convertido a partir do arquivo
`artigo_formato_atozexperimentacaoonlineAL.docx`. O conteúdo textual foi
transposto integralmente na conversão; as edições de mérito posteriores estão
descritas no plano. Duas observações do original
ficam registradas para revisão do autor:

1. **Tabela 7 (agenda de pesquisa).** O texto que a antecedia anunciava *seis*
   problemas de pesquisa, mas o `.docx` de origem trazia apenas quatro linhas
   (A1–A4). A agenda saiu deste artigo e foi desenvolvida no artigo do CIbSE,
   com os seis problemas.
2. **Referências.** As 30 entradas do `.bib` reproduzem exatamente a lista do
   original; com a saída da agenda, 29 são citadas no artigo 1. A APA 7 dispensa o “Recuperado de” antes de URLs de fontes com data
   fixa, de modo que a expressão não aparece no PDF, ainda que conste do
   `.docx`; e a edição de Hofstede et al. (2010) é localizada como “3ª ed.”.
