# Experimentação online controlada na América Latina

Manuscrito em LaTeX de **“Experimentação online controlada na América Latina:
uma revisão multivocal da lacuna entre prática documentada e produção
científica”**, revisão multivocal de literatura (MLR) relatada segundo o PRISMA
2020.

**Autor:** Marcus Garcia — Programa de Pós-Graduação em Ciência de Dados
(PPGCD), Universidade Federal do Paraná (UFPR)
· [ORCID 0009-0007-3907-9982](https://orcid.org/0009-0007-3907-9982)

Formato base para submissão à revista [AtoZ: novas práticas em informação e
conhecimento](https://www.revistas.ufpr.br/atoz).

## Estrutura

```
.
├── main.tex                              # manuscrito completo
├── referencias.bib                       # 30 referências (BibTeX/biblatex)
├── figuras/
│   └── figura1-paises-afiliacao.png      # Figura 1
├── Makefile                              # atalhos de compilação
└── .gitignore
```

## Compilação

Requer uma distribuição TeX com `biblatex`, `biblatex-apa` e **Biber**
(TeX Live 2021+, MiKTeX ou Overleaf).

```bash
make            # equivale a: latexmk -pdf main.tex
```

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
transposto integralmente, sem edição de mérito. Duas observações do original
ficam registradas para revisão do autor:

1. **Tabela 7 (agenda de pesquisa).** O texto que a antecede anuncia *seis*
   problemas de pesquisa, mas o `.docx` de origem traz apenas quatro linhas
   (A1–A4). As linhas A5 e A6 não foram inventadas; há um comentário marcando o
   ponto em `main.tex`.
2. **Referências.** As 30 entradas do `.bib` reproduzem exatamente a lista do
   original. A APA 7 dispensa o “Recuperado de” antes de URLs de fontes com data
   fixa, de modo que a expressão não aparece no PDF, ainda que conste do
   `.docx`; e a edição de Hofstede et al. (2010) é localizada como “3ª ed.”.
