# Plano: dois artigos a partir da mesma pesquisa

Atualizado em 07/12/2026.

A pesquisa sobre experimentação online controlada (EOC) na América Latina passa
a render dois artigos com perguntas diferentes. O primeiro garante a submissão
à AtoZ e os pontos de PTT. O segundo é a publicação estratégica no CIbSE 2027,
no Chile.

## Os dois artigos

| | Artigo 1: diagnóstico | Artigo 2: agenda |
|---|---|---|
| Pergunta | Por que a prática regional não aparece na literatura indexada? | Que pesquisa essa prática torna possível? |
| Enquadramento | Ciência da Informação: comunicação científica e literatura cinzenta | Engenharia de software: problemas abertos e desenhos de estudo |
| Veículo | AtoZ (periódico, UFPR) | CIbSE 2027, trilha de ideias emergentes |
| Idioma | Português | Inglês |
| Tamanho | 15 a 20 páginas no modelo Word da revista | Até 8 páginas no modelo da SBC |
| Arquivo | `main.tex` (raiz) | `cibse/main.tex` |
| Prazo | Fluxo contínuo; enviar o quanto antes | Resumo em 11/01/2027, artigo em 18/01/2027 |
| PTT (Portaria PPGCD 5/2025) | Item 8 na submissão (40 pontos); item 2 na publicação (50) | Item 10 (60) ou 11 (50), mesmo teto do artigo do ICSE |

## O que vai para onde

| Conteúdo | Artigo 1 (AtoZ) | Artigo 2 (CIbSE) |
|---|---|---|
| Três explicações concorrentes para a lacuna | Sim, é o problema | Só como contexto, citando o artigo 1 |
| Protocolo, bases, fluxo PRISMA, deduplicação | Sim | Não |
| Ruído lexical, âncoras, zero do CLEI | Sim | Não |
| Recontagem de afiliações (3 em 143) | Sim, com figura | Uma frase, citando o artigo 1 |
| Catálogo cinzento: 41 candidatas, 8 empresas, 29 documentos | Sim, com tabela das empresas | Um parágrafo de base de evidência |
| Repertório técnico frente à literatura global | Em prosa, para sustentar que a prática não é defasada | Tabela da agenda |
| Seis problemas de pesquisa e desenhos de estudo | Não (só a remissão ao trabalho complementar) | Sim, é a contribuição |
| Caminhos de conversão da prática em publicação | Hipóteses explicativas | Propostas de ação |

As antigas tabelas 6 (repertório) e 7 (agenda) saíram do artigo 1. Elas tratavam
dos mesmos seis temas e viraram a tabela única do artigo 2.

## Regras para não haver sobreposição

1. Cada artigo responde a uma pergunta própria e tem conclusões próprias.
2. O artigo 2 não apresenta como resultado novo nenhum número do artigo 1. Usa-os
   como contexto e cita o artigo 1.
3. Nenhum parágrafo é reaproveitado. O artigo 2 foi escrito do zero, em outro
   idioma.
4. O catálogo cinzento vai para um repositório com DOI e é citado como conjunto
   de dados pelos dois artigos.
5. Os dois envios declaram a existência do outro (ver abaixo).

## Declarações obrigatórias

**Na AtoZ**, em "comentários aos editores" e no Formulário de Notas da Obra:
- existe um artigo complementar, com outra pergunta, em preparação para evento;
- o autor tem vínculo profissional com a LATAM Airlines, uma das empresas do
  corpus. A lista de verificação da revista pede a declaração de *não*
  existência de conflito de interesses; o vínculo deve ser informado no campo
  de metadados e aos editores, e não omitido.

**No CIbSE**, à coordenação do programa: o artigo complementar está em avaliação
em periódico e trata do diagnóstico, não da agenda. O vínculo com a LATAM
Airlines aparece na seção *Disclosure*.

## Cronograma

| Data | Marco |
|---|---|
| Até 18/12/2026 | Fechar pendências do artigo 1 e submeter à AtoZ |
| Após a submissão | Registrar a submissão como PTT, com anuência do orientador |
| 11/01/2027 | Resumo do artigo 2 no EasyChair |
| 18/01/2027 | Artigo 2 completo |
| 08/03/2027 | Notificação do CIbSE |
| 22/03/2027 | Versão final do artigo 2 |
| Até abril de 2027 | Retorno da AtoZ (prazo máximo de 120 dias) |
| 10 a 14/05/2027 | CIbSE em Viña del Mar; apresentação presencial obrigatória |

## Estado dos rascunhos

### Artigo 1 (`main.tex`)

Alterado nesta rodada:
- título e resumo declaram que é a primeira fase da revisão;
- resumo e *abstract* reduzidos ao limite de 250 palavras;
- questão sobre a agenda retirada; a antiga QP6 passou a ser QP5;
- tabelas 6 e 7 e a subseção da agenda retiradas; o repertório ficou em prosa;
- a explicação por falta de capacidade científica deixou de ser dada como
  enfraquecida: o texto diz que ela não é testada nesta fase;
- limitações reescritas em quatro blocos: estágio, linha de base, camada
  cinzenta e cobertura das fontes;
- seção de conflito de interesses;
- "versão final deste relato" virou "relato posterior", para não prometer a
  republicação do mesmo artigo;
- `make cega` gera `main-cega.pdf` sem autoria, filiação, agradecimentos e
  declaração de vínculo.

O PDF tem 21 páginas no leiaute deste repositório. O limite da revista vale no
modelo Word dela, então a contagem precisa ser refeita lá.

### Artigo 2 (`cibse/main.tex`)

Rascunho completo em inglês, com 7 páginas. Compila com uma aproximação do
modelo da SBC (`cibse/sbc-fallback.sty`), porque o arquivo oficial não pôde ser
baixado. Ao copiar `sbc-template.sty` e `sbc.bst` para a pasta, o `main.tex`
passa a usá-los e a contagem de páginas deve ser conferida de novo.

## Pendências que só o autor resolve

### Artigo 1, antes de submeter

- [ ] Decidir a coautoria com a orientação.
- [ ] Confirmar com a empresa a redação da declaração de vínculo.
- [ ] Passar o texto para o modelo Word da AtoZ (a revista só aceita DOC, DOCX
      ou ODF) e conferir o limite de 20 páginas. Se passar, os candidatos a
      corte são a seção de uso de IA e a tabela AACODS.
- [ ] Remover a identificação do arquivo enviado (texto e propriedades).
- [ ] Preencher o Formulário de Notas da Obra e Conformidade com a Ciência
      Aberta, exigido como documento suplementar.
- [ ] Depositar o pacote de replicação e informar repositório, identificador e
      URL (a revista pede isso para revisões).
- [ ] Revisão do título em inglês e do *abstract* por tradutor ou nativo.
- [ ] Medir na Scopus a participação latino-americana em engenharia de software
      (2000 a 2025) e inserir o valor na metodologia.
- [ ] Identificar na metodologia quem são os revisores da triagem em duplicata.
- [ ] Atualizar a declaração de uso de IA com as ferramentas desta rodada.
- [ ] Conferir duas inconsistências do original: o corpus cinzento é descrito
      como de 2021 a 2026, mas a fonte do Mercado Libre é de 2020; e o texto
      alterna entre 141 estudos listados e 143 declarados na revisão de
      referência.

Opcionais, se houver tempo: refazer a medida de recuperação da âncora (hoje
63,4%, anterior à reconsolidação) e aplicar a AACODS aos 29 documentos.

### Artigo 2, antes de 18/01

- [ ] Copiar o modelo oficial da SBC para `cibse/` e conferir as 8 páginas.
- [ ] Decidir coautoria e a forma de citar o vínculo com a LATAM Airlines.
- [ ] Ler e conferir as três referências novas (Deng et al., 2013; Bojinov et
      al., 2023; Brodersen et al., 2015). Os metadados foram conferidos no
      Crossref; o uso de cada citação precisa da leitura do autor.
- [ ] Conferir nas fontes as afirmações sobre o estado de cada tema na
      literatura (coluna direita da tabela da agenda).
- [ ] Acrescentar as fontes do catálogo para Rappi, iFood e Wildlife Studios,
      que hoje aparecem sem citação.
- [ ] Decidir se o par Nuvemshop e Tiendanube entra em P4. Ele constava da
      tabela antiga, mas não está entre as oito empresas nem tem fonte na
      bibliografia; ficou fora do rascunho.
- [ ] Completar a declaração de uso de IA nos agradecimentos, como o CIbSE
      exige.
- [ ] Depositar o catálogo e informar o DOI em *Artifact Availability*.
- [ ] Verificar se a trilha é avaliada com ou sem identificação dos autores.

### Frentes paralelas no CIbSE

- [ ] Escrever à organização oferecendo uma palestra da indústria sobre
      experimentação na LATAM Airlines. Não há chamada aberta para essa trilha.
- [ ] Avaliar a trilha de projetos (até 4 páginas; resumo em 11/01, artigo em
      18/02), que exige aprovação da empresa.

## Riscos

| Risco | Como tratar |
|---|---|
| Um avaliador entender os dois artigos como o mesmo trabalho | Regras de não sobreposição e declaração cruzada nos dois envios |
| O artigo 1 passar de 20 páginas no modelo Word | Cortes já mapeados acima |
| O CIbSE não somar pontos de PTT | O item 10 tem teto de 60, compartilhado com o artigo do ICSE; o ganho é de posicionamento |
| A submissão e a publicação na AtoZ não acumularem pontos | Confirmar com a orientação; a Portaria diz que nenhum produto pontua duas vezes |
| A empresa não aprovar a menção ao vínculo ou a palestra | Tratar antes de 18/12; o artigo usa apenas documentos públicos |
| O Qualis A2 da AtoZ não valer como "Qualis A ou equivalente" no ciclo atual | Confirmar com a secretaria do programa |
