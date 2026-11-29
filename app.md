# Meu Alley — Guia completo para recriação

## Visão geral

Meu Alley é um aplicativo móvel Flutter, gratuito e offline, criado para ajudar participantes de eventos de quadrinhos e cultura pop a organizar a visita à área Artists' Valley / Artists' Alley da CCXP.

A proposta é centralizar em uma única experiência:

- descoberta e consulta de artistas;
- favoritos e dias de visita;
- itens para autógrafo ou compra;
- checklist de pendências;
- agenda pessoal por dia;
- orçamento e controle de gastos;
- localização de mesas e cálculo visual de rota no mapa;
- informações sobre privacidade.

Não há conta de usuário, backend próprio, analytics, anúncios ou sincronização. Os dados criados pelo usuário ficam no próprio aparelho usando `SharedPreferences`.

## Identidade do produto

- **Nome exibido:** Meu Alley
- **Nome interno do projeto:** `meu_alley_evo`
- **Descrição curta:** seu companheiro completo para aproveitar eventos de quadrinhos e cultura pop.
- **Tagline da splash:** “Seu próximo evento começa aqui.”
- **Tom de comunicação:** claro, amigável, organizado e acolhedor; em português brasileiro.
- **Versão atual:** `2.2.0+6`
- **Evento incluído no catálogo atual:** CCXP, dias 2 a 6 de dezembro de 2026.
- **Privacidade:** todo dado local, sem cadastro e sem envio a servidores do app.

## Público e contexto

O usuário típico é visitante de uma convenção de quadrinhos que precisa lidar com muitos artistas, mesas, horários e compras. A interface deve facilitar decisões rápidas no local: encontrar uma mesa, lembrar o que comprar ou solicitar, controlar gastos e organizar o dia.

Princípios de produto:

- funcionamento útil mesmo sem internet;
- ações rápidas e hierarquia visual clara;
- feedback imediato em favoritos, conclusões e gastos;
- dados de planejamento separados por artista;
- estado vazio com orientação objetiva;
- tratamento de erros com opção de tentar novamente;
- experiência otimizada para celular em Material 3.

## Funcionalidades

### 1. Tela inicial

A Home funciona como painel resumido da visita:

- mensagem “Seu evento, do seu jeito.”;
- resumo do orçamento definido pelo usuário;
- cálculo de saldo disponível:
  `saldo = orçamento - soma dos gastos registrados`;
- quantidade de gastos registrados;
- edição do orçamento;
- acesso direto aos gastos;
- métrica de artistas favoritos;
- métrica de itens assinado/concluído;
- contadores gerais do catálogo;
- próximos lembretes da Agenda;
- atalhos para Artistas, Checklist e Agenda;
- cabeçalho curvo azul sobre fundo claro.

O saldo pode ficar negativo visualmente quando os gastos excedem o orçamento.

### 2. Lista de artistas

A tela lista os artistas carregados de `artists_data/artists.json`.

Recursos:

- busca por nome;
- filtro por dia disponível;
- filtro por tipo de convite;
- ordenação por nome A-Z/Z-A e outras opções implementadas pela UI;
- foto do artista;
- nome e número da mesa;
- tipo de participação;
- dias disponíveis;
- indicação visual de favorito;
- cards com navegação para os detalhes;
- cabeçalho curvo azul;
- reseleção da aba Artistas pode levar o usuário ao topo da lista.

Dados esperados de cada artista:

```json
{
  "id": "string",
  "name": "string",
  "table_number": "E08 ou null",
  "invite_type": "Artists' Valley",
  "available_days": ["2026-12-02"],
  "bio": "texto",
  "image_url": "URL remota",
  "image_file": "e08.webp",
  "image_path": "webp/e08.webp",
  "source_url": "URL da fonte",
  "social_links": [
    { "type": "instagram", "url": "https://..." }
  ]
}
```

O catálogo atual possui **368 artistas**, todos classificados como `Artists' Valley` na versão atual. Os arquivos locais incluem cerca de 367 fotos `.webp`, além dos dados JSON.

Tipos de convite previstos no modelo:

- `Todos`;
- `Artists' Valley`;
- `Comics & Signatures`;
- `Chiaroscuro`.

Os dois últimos ainda não aparecem no catálogo atual, mas devem ser suportados pelo modelo e pela interface.

### 3. Detalhes do artista

Cada perfil apresenta:

- foto grande;
- nome;
- mesa;
- tipo de convite;
- biografia;
- dias disponíveis;
- seleção dos dias que o usuário pretende visitar;
- botão de favorito;
- links sociais externos;
- link para a página fonte;
- resumo de itens cadastrados;
- resumo de gastos do artista;
- acesso ao planejamento do artista.

A lista de redes conhecidas pode incluir Instagram, Twitter/X, YouTube, Twitch, TikTok, Threads, Facebook, LinkedIn, Behance, website e loja. Links devem ser abertos pelo navegador usando `url_launcher`, com fallback/feedback quando não puderem ser iniciados.

### 4. Favoritos

Os usuários podem favoritar/desfavoritar artistas em card ou na tela de detalhes.

A tela Favoritos:

- mostra somente os artistas favoritados;
- permite buscar dentro dos favoritos;
- remove favoritos;
- abre os detalhes;
- mantém estado vazio com orientação quando não existem favoritos;
- permanece sincronizada com o catálogo local e o armazenamento.

### 5. Planejamento por artista

Cada artista possui uma tela própria de planejamento com duas seções:

#### Itens para assinar

- título livre;
- checkbox indicando concluído/assinado;
- edição;
- exclusão;
- contagem concluídos/total;
- dados associados ao artista e à mesa.

No contexto da funcionalidade, “assinado” significa que o item foi concluído pelo usuário. Também pode representar um item comprado, obtido ou entregue conforme o uso escolhido.

#### Gastos

- título livre;
- valor monetário maior que zero;
- edição;
- exclusão;
- total gasto na mesa;
- associação ao artista e à mesa;
- integração com o resumo de orçamento da Home.

Os registros são persistidos juntos em uma única lista local.

### 6. Checklist

A Checklist reúne todos os itens para assinar cadastrados.

Recursos:

- busca por artista ou título do item;
- filtro por todos os dias, dia específico ou dias disponíveis no catálogo;
- filtro por pendentes, concluídos ou todos;
- agrupamento por artista;
- progresso geral assinado/total;
- progresso individual por artista;
- alteração rápida do estado concluído;
- ordenação dos artistas pelo nome normalizado;
- estado vazio específico conforme filtro e pesquisa.

Dias disponíveis no catálogo atual:

- 2026-12-02;
- 2026-12-03;
- 2026-12-04;
- 2026-12-05;
- 2026-12-06.

### 7. Agenda

A Agenda é uma lista pessoal de atividades. Ela não envia notificações.

Recursos:

- seleção dos dias do evento;
- criação de atividade com título;
- horário opcional;
- checkbox de conclusão;
- edição;
- exclusão;
- ordenação por horário;
- atividades sem horário aparecem após atividades com horário;
- agrupamento por dia selecionado;
- contagem concluída/total;
- próximos compromissos exibidos na Home.

A agenda deve ser útil para encontros, painéis, horários de mesa e tarefas pessoais.

### 8. Gastos e orçamento

- orçamento padrão: `R$ 0,00`;
- somente números finitos e não negativos;
- gasto deve ter valor positivo;
- moeda exibida em português brasileiro, normalmente `R$`;
- gastos associados a artista;
- gastos exibidos em uma tela aberta pelo botão “Ver gastos” da Home;
- edição e exclusão permitidas;
- indicadores de orçamento disponível e excesso de gasto;
- nenhuma entrada financeira é enviada para servidores.

### 9. Mapa

A aba Mapa oferece um mapa gráfico do salão baseado em mesas renderizadas no aplicativo, não em uma imagem estática.

Recursos:

- escolher mesa de origem;
- escolher mesa ou artista de destino;
- buscar artista pelo nome ou número da mesa;
- tocar diretamente no mapa;
- destacar origem e destino;
- desenhar uma rota visual entre pontos;
- limpar seleção;
- rejeitar mesas inválidas com feedback;
- fornecer nome da mesa e nome do artista no resultado.

A implementação deve preservar áreas dos corredores e a relação espacial das mesas. Mesas conhecidas são identificadas por prefixos de seção e números.

### 10. Splash e primeira execução

- na primeira execução, exibe uma splash de 5,5 segundos;
- fundo com gradiente azul profundo;
- efeitos de luz ambiente;
- texto inicial “Seu próximo evento começa aqui.”;
- logo após a fase de apresentação;
- depois da primeira execução, pula a splash usando `SharedPreferences`;
- as preferências só controlam a apresentação; não são usadas como autenticação.

### 11. Privacidade

O app deve oferecer uma tela explicando:

- dados locais armazenados;
- ausência de cadastro e sincronização;
- ausência de analytics e anúncios;
- permissões sensíveis não solicitadas;
- como limpar os dados em Android e iOS;
- contato: `vsilvadevs@gmail.com`;
- data da última atualização da política: 28 de novembro de 2026;
- versão informada na política: 2.2.0.

## Navegação

A navegação principal usa `go_router` com uma shell de abas persistente:

| Índice | Aba | Rota | Conteúdo |
|---|---|---|---|
| 0 | Home | `/home` | painel, orçamento, atalhos |
| 1 | Artistas | `/artists` | catálogo e busca |
| 2 | Favoritos | `/favorites` | artistas favoritados |
| 3 | Checklist | `/checklist` | itens para assinar |
| 4 | Mapa | `/map` | localização e rota |

Rotas adicionais:

- `/artists/artist/:artistId` — detalhes de artista;
- `/artists/artist/:artistId/planning` — planejamento;
- `/favorites/artist/:artistId` — detalhes vindo de favoritos;
- `/favorites/artist/:artistId/planning` — planejamento vindo de favoritos;
- `/home/expenses` — gastos;
- `/home/reminders` — agenda;
- `/home/privacy` — política de privacidade.

A barra inferior é uma cápsula branca flutuante com borda clara, sombra leve e cinco destinos igualmente distribuídos.

## Arquitetura

O projeto segue uma organização por features, inspirada em Clean Architecture simplificada:

```text
lib/
  core/
    app_bottom_nav_bar.dart
    first_launch_splash.dart
    routes.dart
  features/
    artist_detail/
      data/datasources/
      presentation/
    artist_list/
      data/datasources/
      data/repositories/
      presentation/bloc/
    checklist/presentation/
    expenses/
      data/datasources/
      presentation/
    favorites/
      data/datasources/
      data/repositories/
      presentation/bloc/
    planning/
      data/datasources/
      data/models/
      presentation/cubit/
    privacy/presentation/
    reminders/
      data/datasources/
      data/models/
      presentation/cubit/
  shared/
    model/
    utils/
    widgets/
  home_page.dart
  section_page.dart
  splash_screen.dart
  main.dart
```

### Gerenciamento de estado

- `flutter_bloc` / Cubits para planning, favoritos e lembretes;
- `FutureBuilder` para dados assíncronos de catálogos, dias e orçamento;
- `StatefulWidget` para filtros locais, animações e seleção temporária;
- `Equatable` em modelos de estado relevantes.

### Fontes de dados

- catálogo de artistas: asset local JSON;
- imagens de artistas: assets locais `.webp`;
- dados do usuário: `SharedPreferences`.

Não existe API HTTP própria ou banco de dados remoto.

## Esquema de cores

### Cores principais

| Nome | Hex | Uso |
|---|---:|---|
| Azul do app | `#004AAD` | navegação ativa, cabeçalhos, botões primários |
| Azul de splash claro | `#0864C8` | gradiente da splash |
| Azul splash médio | `#00347E` | gradiente da splash |
| Azul splash escuro | `#071B42` | gradiente da splash |
| Superfície global | `#F8F9FC` | fundo geral |
| Branco | `#FFFFFF` | cards e barra inferior |

### Cores secundárias

| Nome | Hex | Uso |
|---|---:|---|
| Texto principal | `#263347` | títulos de conteúdo |
| Texto escuro alternativo | `#293445` | títulos e dados |
| Texto cinza | `#69778A` | descrições |
| Texto apagado | `#747F91` | ícones e labels inativos |
| Cinza médio | `#858B95` | detalhes secundários |
| Borda clara | `#E2E9F3` / `#E9EFF8` / `#D8E2F0` | divisões e cards |
| Fundo de cartão azul | `#EAF1FF` | destaque informativo |
| Rosa favorito | `#E44865` / `#FF4E79` | favoritos |
| Vermelho gasto/erro | `#E53E3E` / `#D84343` / `#B3261E` | gastos, erros e alertas |
| Verde concluído | `#00A88F` / `#28A745` | sucesso e concluído |
| Azul claro ambiente | `#59B8FF` / `#476DFF` | iluminação decorativa da splash |

### Tipografia e forma

- Material 3;
- sem fonte customizada declarada no projeto;
- fonte padrão do sistema (Roboto no Android, SF-like no iOS);
- títulos fortes com peso 700–800;
- corpo em 12–16 px conforme o contexto;
- cards com raios arredondados entre 12 e 24 px;
- bordas de 1 px em cinza claro;
- sombras suaves e difusas;
- animações curtas de 180–260 ms;
- curvas `easeOut`, `easeOutCubic` e `easeOutBack` onde há animação.

A identidade visual principal combina azul institucional, superfícies muito claras, branco, cards arredondados e detalhes em rosa/verde/vermelho apenas para estados semânticos.

## Assets e mídia

Assets declarados no `pubspec.yaml`:

```yaml
assets:
  - assets/logoV2.png
  - artists_data/artists.json
  - artists_data/webp/
```

- `assets/logoV2.png`: logo quadrada de 768×768 px;
- imagens dos artistas: WebP, organizadas por mesa e algumas por ID;
- cada registro indica `image_file`, `image_path`, URL remota e URL da fonte;
- para experiência offline completa, as fotos dos artistas devem permanecer empacotadas no build;
- o app usa `uses-material-design: true`.

## Persistência local

Chaves usadas pelo `SharedPreferences`:

| Chave | Tipo | Conteúdo |
|---|---|---|
| `favorite_artist_ids` | `StringList` | IDs dos artistas favoritos |
| `selected_days_<artistId>` | `StringList` | dias escolhidos para cada artista |
| `planning_entries` | `String` JSON | itens e gastos planejados |
| `expense_budget` | `Double` | orçamento escolhido pelo usuário |
| `event_reminders` | `String` JSON | atividades da Agenda |
| chave da primeira execução | preferência local | indica se a splash já foi mostrada |

Modelo de item ou gasto em `planning_entries`:

```json
{
  "id": "string",
  "artist_id": "string",
  "artist_name": "string",
  "table_number": "E08 ou null",
  "type": "item | expense",
  "title": "string",
  "amount": "number ou null",
  "is_signed": false
}
```

Modelo de atividade em `event_reminders`:

```json
{
  "id": "string",
  "day": "2026-12-02",
  "title": "string",
  "time_minutes": 540,
  "is_completed": false
}
```

`time_minutes` representa minutos desde meia-noite e deve ficar entre 0 e 1439. Sem horário, o campo pode ser `null`.

Ao limpar os dados do app ou desinstalá-lo, esses dados devem ser removidos. Backups do sistema podem manter cópias fora do controle direto do app.

## Dependências principais

- Flutter SDK/Dart conforme o ambiente;
- `flutter_bloc: ^9.1.1`;
- `go_router: ^18.1.2`;
- `equatable: ^3.0.0`;
- `shared_preferences: ^2.5.6`;
- `url_launcher: ^6.3.3`;
- `cupertino_icons: ^1.0.8`;
- `flutter_lints: ^6.0.0`;
- SDK configurado no projeto: `dart ^3.13.5`.

Antes de executar em ambiente novo, validar a compatibilidade da versão atual do Flutter/Dart com o SDK declarado no `pubspec.yaml`.

## Execução em desenvolvimento

Na raiz do projeto:

```bash
flutter pub get
flutter run
```

Comandos úteis:

```bash
flutter analyze
flutter test
flutter build apk
flutter build ios
flutter build appbundle
```

Os testes existentes cobrem splash, catálogo, artistas, favoritos, detalhes, planejamento, checklist, gastos, lembretes, privacidade e navegação básica.

Ao modificar assets ou nomes de arquivo, atualizar também o `pubspec.yaml` e os registradores de assets.

## Plataformas e publicação

Preservar os identificadores existentes ao recriar ou atualizar o app:

| Plataforma | Identificador |
|---|---|
| Android applicationId | `com.meualley` |
| Android namespace | `com.meualley` |
| iOS Bundle Identifier | `app.vsilvadev.meualley` |
| Nome exibido | Meu Alley |

Regras importantes:

- não criar um novo registro de aplicativo nas lojas;
- usar os registros existentes;
- recuperar o keystore de upload Android de um ambiente seguro; não gerar uma chave nova;
- manter os certificados e provisioning profile iOS associados à equipe atual;
- confirmar IDs no App Store Connect e Google Play Console;
- aumentar o `version` e o build number antes de cada publicação;
- não incluir credenciais, keystore ou `key.properties` no repositório;
- a versão atual é `2.2.0+6`, portanto novos builds devem ser superiores aos publicados.

Arquivos relevantes:

- `lojas.md`;
- `android/app/build.gradle.kts`;
- `android/app/src/main/AndroidManifest.xml`;
- `ios/Runner/Info.plist`;
- `ios/Runner.xcodeproj/project.pbxproj`.

## Diretrizes visuais para uma landing page

Uma landing page que represente o app deve comunicar as seguintes características:

- estilo clean, móvel, azul e branco;
- destacar o app como organizador do evento, não como mídia social;
- usar capturas reais da Home, Lista de Artistas, Detalhes, Checklist, Agenda e Mapa;
- manter logo quadrada 768×768 como elemento de marca;
- usar azul `#004AAD` como cor principal;
- usar superfícies `#F8F9FC` e branco;
- usar fundos em azul escuro/degradê apenas em momentos de impacto;
- usar verde para progresso concluído e rosa/vermelho para estados de favorito/gasto;
- CTAs sugeridos: “Baixar o app”, “Começar a planejar” ou “Organize sua visita”;
- reforçar benefícios offline e privacidade;
- evitar linguagem comercial agressiva;
- destacar o funcionamento sem conta e sem envio de dados;
- usar português brasileiro, termos reais do app e poucas promessas não presentes no produto.

### Mensagens sugeridas

**Título principal:**

“Organize sua visita à CCXP com o Meu Alley.”

**Subtítulo:**

“Encontre artistas, monte sua checklist, controle o orçamento e planeje cada dia do evento em um app simples e offline.”

**Blocos de benefício:**

1. “Todos os artistas na palma da mão.”
2. “Favoritos e dias separados por visita.”
3. “Itens e gastos organizados por mesa.”
4. “Checklist e Agenda para não perder nada.”
5. “Mapa interativo para encontrar seu destino.”
6. “Dados guardados apenas no seu aparelho.”

## Resumo técnico para IA ou desenvolvedores

Para reconstruir o projeto em outra tecnologia ou framework, a especificação mínima é:

- aplicativo mobile responsivo;
- primeiro lançamento com splash opcional;
- cinco abas persistentes: Home, Artistas, Favoritos, Checklist e Mapa;
- catálogo local de 368 artistas;
- dados locais de favoritos, dias, planejamento, gastos, orçamento e agenda;
- busca e filtros;
- detalhes de artista com redes sociais;
- CRUD de itens, gastos e atividades;
- checklist por status e dia;
- cálculo de orçamento/saldo;
- mapa com origem, destino e rota;
- tema azul claro, Material 3 e componentes arredondados;
- nenhuma conta ou backend necessário;
- privacidade explicada dentro do app.
