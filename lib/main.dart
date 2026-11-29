import 'dart:math' as math;
import 'dart:html' as html;

import 'package:flutter/material.dart';

const ink = Color(0xFF17243A);
const blue = Color(0xFF0753B8);
const pale = Color(0xFFF5F7FB);
const muted = Color(0xFF6F7B8D);
final _resourcesKey = GlobalKey();
final _showcaseKey = GlobalKey();

void main() => runApp(const MeuAlleyApp());

class MeuAlleyApp extends StatelessWidget {
  const MeuAlleyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Meu Alley — seu próximo evento começa aqui',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFFFFEFC),
          colorScheme: ColorScheme.fromSeed(seedColor: blue),
          fontFamily: 'Arial',
        ),
        home: const LandingPage(),
      );
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  static const features = [
    _Feature(Icons.people_alt_outlined, 'Encontre seu próximo artista',
        'Explore artistas, descubra suas mesas e marque quem você não quer perder.'),
    _Feature(Icons.favorite_border_rounded, 'Guarde os seus favoritos',
        'Monte sua lista e organize os dias em que quer passar por cada mesa.'),
    _Feature(Icons.checklist_rounded, 'Leve sua lista pronta',
        'Anote o que quer autografar, comprar ou lembrar durante o evento.'),
    _Feature(Icons.map_outlined, 'Ache o caminho no mapa',
        'Localize as mesas e planeje seu trajeto pelo Artists’ Valley.'),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SelectionArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _Navigation()),
              SliverToBoxAdapter(child: _Hero()),
              SliverToBoxAdapter(child: _TrustStrip()),
              SliverToBoxAdapter(child: _FeatureSection(features: features)),
              const SliverToBoxAdapter(child: _Showcase()),
              const SliverToBoxAdapter(child: _Footer()),
            ],
          ),
        ),
      );
}

class _Navigation extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1160),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(children: [
              Image.asset('assets/logoV2.png', width: 42, height: 42),
              const SizedBox(width: 10),
              const Text('meu alley',
                  style: TextStyle(
                      fontSize: 20,
                      letterSpacing: -0.6,
                      fontWeight: FontWeight.w800,
                      color: ink)),
              const Spacer(),
              if (MediaQuery.sizeOf(context).width > 580) ...[
                _NavLink('O app', onTap: () => _scrollTo('recursos')),
                const SizedBox(width: 28),
                _NavLink('Por dentro',
                    onTap: () => _scrollTo('por-dentro')),
              ] else
                IconButton(
                  tooltip: 'Conheça o app',
                  onPressed: () => _scrollTo('recursos'),
                  icon: const Icon(Icons.arrow_downward_rounded, color: blue),
                ),
            ]),
          ),
        ),
      );
}

class _Hero extends StatelessWidget {
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final wide = box.maxWidth >= 780;
        final copy = Column(
          crossAxisAlignment: wide
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            const _Eyebrow('PRA VIVER CADA ARTISTA DE PERTO'),
            const SizedBox(height: 22),
            Text.rich(
              TextSpan(children: [
                const TextSpan(text: 'Seu próximo evento\n'),
                TextSpan(
                    text: 'começa aqui.',
                    style: TextStyle(color: blue)),
              ]),
              textAlign: wide ? TextAlign.left : TextAlign.center,
              style: TextStyle(
                  fontSize: wide ? 62 : 45,
                  height: 1.04,
                  letterSpacing: wide ? -2.8 : -1.9,
                  fontWeight: FontWeight.w800,
                  color: ink),
            ),
            const SizedBox(height: 20),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Text(
                'Artistas, mesas, mapa e tudo o que você quer fazer no evento — organizados num só lugar.',
                textAlign: wide ? TextAlign.left : TextAlign.center,
                style: const TextStyle(
                    fontSize: 18, height: 1.65, color: muted),
              ),
            ),
            const SizedBox(height: 28),
            Wrap(
              alignment: wide ? WrapAlignment.start : WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                _PillButton(
                    label: 'Baixar no Android',
                    icon: Icons.android_rounded,
                    onPressed: () => _showAndroidDownloadDialog(context)),
                _PillButton(
                    label: 'Baixar no iOS',
                    icon: Icons.phone_iphone_rounded,
                    onPressed: _openIosAppStore),
              ],
            ),
            const SizedBox(height: 26),
            const _PrivacyLine(),
          ],
        );

        return Container(
          color: const Color(0xFFF8F9FC),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1160),
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, wide ? 55 : 34, 24,
                    wide ? 64 : 42),
                child: wide
                    ? Row(children: [
                        Expanded(flex: 11, child: copy),
                        const SizedBox(width: 24),
                        const Expanded(flex: 9, child: _HeroArtwork()),
                      ])
                    : Column(children: [
                        copy,
                        const SizedBox(height: 30),
                        const _HeroArtwork(),
                      ]),
              ),
            ),
          ),
        );
      });
}

class _HeroArtwork extends StatelessWidget {
  const _HeroArtwork();

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 440,
        child: LayoutBuilder(builder: (context, box) {
          final phoneWidth = math.min(225.0, box.maxWidth * .52).toDouble();
          return Stack(alignment: Alignment.center, clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: box.maxWidth * .07,
                  top: 45,
                  child: Transform.rotate(
                    angle: -.10,
                    child: _PhonePreview(
                        image: 'assets/prints/listaArtistas.jpeg',
                        width: phoneWidth * .76),
                  ),
                ),
                Positioned(
                  right: box.maxWidth * .05,
                  top: 42,
                  child: Transform.rotate(
                    angle: .09,
                    child: _PhonePreview(
                        image: 'assets/prints/mapa.jpeg',
                        width: phoneWidth * .75),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  child: _PhonePreview(
                      image: 'assets/prints/home.jpeg', width: phoneWidth),
                ),
                Positioned(
                  left: 0,
                  bottom: 48,
                  child: _FloatingNote(
                      icon: Icons.favorite_rounded,
                      title: 'Seus favoritos',
                      color: const Color(0xFFED5272)),
                ),
                Positioned(
                  right: 0,
                  top: 95,
                  child: _FloatingNote(
                      icon: Icons.place_rounded,
                      title: 'Mesa encontrada',
                      color: const Color(0xFF14A887)),
                ),
              ]);
        }),
      );
}

class _PhonePreview extends StatelessWidget {
  const _PhonePreview({required this.image, required this.width});
  final String image;
  final double width;

  @override
  Widget build(BuildContext context) => Container(
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(27),
          border: Border.all(color: Colors.white, width: 5),
          boxShadow: const [
            BoxShadow(color: Color(0x230F213A), blurRadius: 30, offset: Offset(0, 16))
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: AspectRatio(
            aspectRatio: .466,
            child: Image.asset(image, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const ColoredBox(color: pale))),
      );
}

class _FloatingNote extends StatelessWidget {
  const _FloatingNote(
      {required this.icon, required this.title, required this.color});
  final IconData icon;
  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Color(0x1A17243A), blurRadius: 18)],
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, color: color, size: 19),
          const SizedBox(width: 7),
          Text(title,
              style: const TextStyle(
                  color: ink, fontWeight: FontWeight.w700, fontSize: 12)),
        ]),
      );
}

class _TrustStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 34,
          runSpacing: 16,
          children: const [
            _TrustItem(Icons.wifi_off_rounded, 'Funciona offline'),
            _TrustItem(Icons.lock_outline_rounded, 'Seus dados ficam com você'),
            _TrustItem(Icons.favorite_border_rounded, 'Feito pra quem ama eventos'),
          ],
        ),
      );
}

class _TrustItem extends StatelessWidget {
  const _TrustItem(this.icon, this.label);
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 19, color: blue),
        const SizedBox(width: 8),
        Text(label,
            style: const TextStyle(
                color: Color(0xFF536176),
                fontSize: 13,
                fontWeight: FontWeight.w600)),
      ]);
}

class _Feature {
  const _Feature(this.icon, this.title, this.description);
  final IconData icon;
  final String title;
  final String description;
}

class _FeatureSection extends StatelessWidget {
  const _FeatureSection({required this.features});
  final List<_Feature> features;

  @override
  Widget build(BuildContext context) => Container(
        key: _resourcesKey,
        child: Builder(builder: (context) {
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1160),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 80, 24, 86),
                child: Column(children: [
                  const _Eyebrow('TUDO NO SEU RITMO'),
                  const SizedBox(height: 16),
                  Text('Curta mais. Se preocupe menos.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: ink,
                          fontSize: MediaQuery.sizeOf(context).width > 650
                              ? 38
                              : 30,
                          letterSpacing: -1.3,
                          fontWeight: FontWeight.w800)),
                  const SizedBox(height: 14),
                  const Text(
                    'Um jeito simples de transformar a empolgação em um plano que cabe no bolso.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted, fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 42),
                  LayoutBuilder(builder: (context, box) {
                    final count = box.maxWidth > 800 ? 4 : (box.maxWidth > 520 ? 2 : 1);
                    final width = (box.maxWidth - 20 * (count - 1)) / count;
                    return Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: features
                          .map((feature) => SizedBox(
                              width: width, child: _FeatureCard(feature)))
                          .toList(),
                    );
                  }),
                ]),
              ),
            ),
          );
        }),
      );
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard(this.feature);
  final _Feature feature;
  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(minHeight: 210),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FC),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFEDF0F5)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                    color: const Color(0xFFE7F0FF),
                    borderRadius: BorderRadius.circular(14)),
                child: Icon(feature.icon, color: blue, size: 23),
              ),
              const SizedBox(height: 22),
              Text(feature.title,
                  style: const TextStyle(
                      color: ink, fontSize: 17, fontWeight: FontWeight.w700)),
              const SizedBox(height: 9),
              Text(feature.description,
                  style: const TextStyle(color: muted, height: 1.55, fontSize: 14)),
            ]),
      );
}

class _Showcase extends StatelessWidget {
  const _Showcase();
  @override
  Widget build(BuildContext context) => Container(
        key: _showcaseKey,
        color: const Color(0xFFF8F9FC),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1160),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 78, 24, 80),
              child: Column(children: [
                const _Eyebrow('CADA DETALHE, NO SEU LUGAR'),
                const SizedBox(height: 15),
                const Text('Do primeiro artista ao último autógrafo.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: ink,
                        fontSize: 32,
                        letterSpacing: -1.1,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                const Text('Veja como seus planos ganham vida no Meu Alley.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: muted, fontSize: 16)),
                const SizedBox(height: 42),
                LayoutBuilder(builder: (context, box) {
                  final width = box.maxWidth > 750
                      ? (box.maxWidth - 48) / 4
                      : (box.maxWidth - 24) / 2;
                  return Wrap(spacing: 16, runSpacing: 26, children: [
                    _ScreenCard('Sua visita começa aqui', 'assets/prints/home.jpeg', width),
                    _ScreenCard('Descubra artistas', 'assets/prints/listaArtistas.jpeg', width),
                    _ScreenCard('Não esqueça nada', 'assets/prints/checklistPage.jpeg', width),
                    _ScreenCard('Encontre cada mesa', 'assets/prints/mapa.jpeg', width),
                  ]);
                }),
              ]),
            ),
          ),
        ),
      );
}

class _ScreenCard extends StatelessWidget {
  const _ScreenCard(this.title, this.image, this.width);
  final String title;
  final String image;
  final double width;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: width,
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: const [BoxShadow(color: Color(0x1417243A), blurRadius: 20, offset: Offset(0, 8))],
            ),
            clipBehavior: Clip.antiAlias,
            child: AspectRatio(
              aspectRatio: .57,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(17),
                child: Image.asset(image, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const ColoredBox(color: pale)),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text(title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: ink, fontSize: 14, fontWeight: FontWeight.w700)),
        ]),
      );
}

class _Footer extends StatelessWidget {
  const _Footer();
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 22, 24, 30),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1112),
            child: Row(children: [
              Image.asset('assets/logoV2.png', width: 30, height: 30),
              const SizedBox(width: 8),
              const Text('Meu Alley',
                  style: TextStyle(color: ink, fontWeight: FontWeight.w800)),
              const Spacer(),
              const Flexible(
                child: Text('Feito com carinho pra sua próxima aventura.',
                    textAlign: TextAlign.right,
                    style: TextStyle(color: muted, fontSize: 12)),
              ),
            ]),
          ),
        ),
      );
}

class _Eyebrow extends StatelessWidget {
  const _Eyebrow(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text,
              style: const TextStyle(
                  color: blue,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.25)),
        ],
      );
}

class _PillButton extends StatelessWidget {
  const _PillButton({required this.label, required this.onPressed, this.icon});
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon ?? Icons.arrow_forward_rounded, size: 18),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: blue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          shape: const StadiumBorder(),
        ),
      );
}

class _PrivacyLine extends StatelessWidget {
  const _PrivacyLine();
  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          Icon(Icons.shield_outlined, size: 17, color: muted),
          SizedBox(width: 7),
          Flexible(
            child: Text('Sem conta. Seus planos ficam salvos no seu aparelho.',
                style: TextStyle(color: muted, fontSize: 12)),
          ),
        ],
      );
}

class _NavLink extends StatelessWidget {
  const _NavLink(this.label, {required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(foregroundColor: const Color(0xFF4C596C)),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      );
}

void _scrollTo(String key) {
  final targetContext = (key == 'por-dentro' ? _showcaseKey : _resourcesKey)
      .currentContext;
  if (targetContext == null) return;
  Scrollable.ensureVisible(
    targetContext,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeOut,
    alignment: 0.04,
  );
}

void _openIosAppStore() {
  html.window.open(
    'https://apps.apple.com/br/app/meu-alley/id6755940051',
    '_blank',
  );
}

Future<void> _showAndroidDownloadDialog(BuildContext context) async {
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Meu Alley para Android'),
      content: const Text(
        'O app para Android não está disponível na loja. Você pode baixar o APK e instalar manualmente no seu dispositivo. O Android pode pedir autorização para permitir a instalação de apps baixados pelo navegador.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('Agora não'),
        ),
        FilledButton.icon(
          onPressed: () {
            final apkUrl = Uri.base.resolve('app-release.apk').toString();
            html.AnchorElement(href: apkUrl)
              ..download = 'MeuAlley.apk'
              ..click();
            Navigator.of(dialogContext).pop();
          },
          icon: const Icon(Icons.download_rounded),
          label: const Text('Baixar APK'),
        ),
      ],
    ),
  );
}
