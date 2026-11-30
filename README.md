# Meu Alley — landing page

Landing page responsiva do Meu Alley, feita em Flutter Web e preparada para GitHub Pages.

## Publicar no GitHub Pages

1. Envie o projeto para o GitHub.
2. No repositório, abra **Settings → Pages** e escolha **GitHub Actions** como fonte de publicação. Para usar um domínio personalizado, configure-o também nessa página.
3. Envie um commit para iniciar o workflow **Deploy web to GitHub Pages**. Ele compila o site e publica o resultado; com o domínio personalizado configurado em `web/CNAME`, o caminho base será `/`. Sem domínio, o caminho é configurado para repositórios de projeto e sites `*.github.io`.

Para compilar localmente:

```sh
flutter pub get
flutter build web --release --base-href /
```

Os prints e o logo da pasta `assets/` são usados na landing. O arquivo `web/CNAME` identifica o domínio personalizado. O diretório `build/web` é gerado na compilação e não precisa ser versionado.

O APK Android é publicado junto com a versão web a partir de `web/app-release.apk`. O botão Android da landing informa sobre a instalação manual e inicia o download; o botão iOS abre a página do Meu Alley na App Store..
