# Meu Alley

Landing page oficial do **Meu Alley**, um aplicativo para ajudar visitantes de eventos de cultura pop a descobrir artistas, encontrar mesas e organizar o que querem fazer durante o evento.

🌐 **Acesse:** [meualley.com.br](https://meualley.com.br)

<p align="center">
  <img src="assets/logoV2.png" alt="Logo do Meu Alley" width="160">
</p>

## Sobre o Meu Alley

O app reúne recursos para planejar a visita ao Artists' Valley / Artists' Alley:

- explorar artistas e encontrar suas mesas;
- favoritar artistas e organizar os dias de visita;
- montar uma lista de itens para autógrafos, compras e lembretes;
- consultar o mapa e planejar o trajeto pelo evento.

O site apresenta esses recursos e direciona para baixar o app:

- [App Store (iOS)](https://apps.apple.com/br/app/meu-alley/id6755940051)
- [Baixar APK para Android](https://meualley.com.br/app-release.apk) — instalação manual; o app não está disponível na Google Play.

## Tecnologias

- [Flutter](https://flutter.dev/) para a interface web;
- [Dart](https://dart.dev/);
- GitHub Actions e GitHub Pages para publicação.

A versão do Flutter usada pelo projeto está definida em `.fvmrc`.

## Executar localmente

É necessário ter o [Flutter](https://docs.flutter.dev/get-started/install) instalado. Com o [FVM](https://fvm.app/) (recomendado para usar a versão fixada pelo projeto):

```sh
fvm install
fvm flutter pub get
fvm flutter run -d chrome
```

Para gerar uma versão web de produção:

```sh
fvm flutter build web --release --base-href /
```

## Publicação

O deploy é feito pelo workflow [Deploy web to GitHub Pages](.github/workflows/deploy.yml), que compila o projeto e publica `build/web` no GitHub Pages.

Para configurar a publicação em um fork ou repositório próprio:

1. Em **Settings → Pages**, selecione **GitHub Actions** como fonte de publicação.
2. Para usar um domínio personalizado, configure o domínio no GitHub Pages e atualize `web/CNAME` com o nome do domínio.
3. Configure os registros DNS do domínio para apontar ao GitHub Pages. Consulte a [documentação do GitHub sobre domínios personalizados](https://docs.github.com/pages/configuring-a-custom-domain-for-your-github-pages-site).
4. Envie as alterações para iniciar o workflow.

O workflow usa `/` como caminho base quando `web/CNAME` está presente ou quando o site é publicado em um domínio `*.github.io`. Para outros repositórios sem domínio personalizado, usa o caminho do repositório.

## Estrutura do projeto

```text
lib/main.dart             # Landing page
assets/logoV2.png         # Logo
assets/prints/            # Capturas de tela do app
web/                      # Arquivos estáticos e domínio personalizado
.github/workflows/        # Build e publicação
```

## Testes e análise

```sh
fvm flutter analyze
fvm flutter test
```
