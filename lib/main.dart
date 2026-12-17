import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/ronderukuri_data.dart';

void main() {
  runApp(const RonderukuriApp());
}

class RonderukuriApp extends StatefulWidget {
  const RonderukuriApp({super.key});

  @override
  State<RonderukuriApp> createState() => _RonderukuriAppState();
}

class _RonderukuriAppState extends State<RonderukuriApp> {
  bool _isKirundi = false;
  bool _entered = false;
  String _userName = 'Visiteur';
  final List<RumorReport> _reports = List.from(initialReports);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RONDERUKURI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1),
          primary: const Color(0xFF0D47A1),
          secondary: const Color(0xFF00838F),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F6FA),
      ),
      home: !_entered
          ? RonderukuriWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (name) {
                setState(() {
                  _userName = name.trim().isEmpty ? 'Citoyen' : name.trim();
                  _entered = true;
                });
              },
            )
          : RonderukuriMainShell(
              isKirundi: _isKirundi,
              userName: _userName,
              reports: _reports,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onAddReport: (r) => setState(() => _reports.insert(0, r)),
              onLogout: () => setState(() => _entered = false),
            ),
    );
  }
}

class RonderukuriWelcomeScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onEnter;

  const RonderukuriWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  State<RonderukuriWelcomeScreen> createState() => _RonderukuriWelcomeScreenState();
}

class _RonderukuriWelcomeScreenState extends State<RonderukuriWelcomeScreen> {
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF00838F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.fact_check, color: Colors.white, size: 34),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'RONDERUKURI',
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Tusuzume imbere yo gusangira. Dukingire ikibano biciye mu kuri. »'
                        : '« Vérifions avant de partager. Protégeons notre communauté par la vérité. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Jeunes Détectives de l’Info – Burundi'
                        : 'Initiative citoyenne : Jeunes Détectives de l’Info – Burundi',
                    style: const TextStyle(color: Colors.white70, fontSize: 12.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '2. Izina canke pseudonyme (facultatif)' : '2. Nom ou pseudonyme (facultatif)',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                hintText: rn ? 'Akarorero: Jean N.' : 'Ex: Jean N.',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D47A1),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Injira muri RONDERUKURI' : 'Entrer dans RONDERUKURI',
                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onEnter(_nameCtrl.text),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => widget.onEnter('Visiteur'),
              child: Text(rn ? 'Bandanya nk’umushitsi' : 'Continuer en tant que visiteur'),
            ),
          ],
        ),
      ),
    );
  }
}

class RonderukuriMainShell extends StatefulWidget {
  final bool isKirundi;
  final String userName;
  final List<RumorReport> reports;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<RumorReport> onAddReport;
  final VoidCallback onLogout;

  const RonderukuriMainShell({
    super.key,
    required this.isKirundi,
    required this.userName,
    required this.reports,
    required this.onLanguageChanged,
    required this.onAddReport,
    required this.onLogout,
  });

  @override
  State<RonderukuriMainShell> createState() => _RonderukuriMainShellState();
}

class _RonderukuriMainShellState extends State<RonderukuriMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      FactChecksAndAnalyzeScreen(isKirundi: rn, onGoReport: () => setState(() => _tab = 1)),
      ReportRumorScreen(isKirundi: rn, reports: widget.reports, onAddReport: widget.onAddReport),
      MyReportsScreen(isKirundi: rn, reports: widget.reports),
      AcademyScreen(isKirundi: rn),
      MediaQuizScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('RONDERUKURI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(
              '${rn ? "Murakaza neza" : "Bienvenue"}, ${widget.userName}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: widget.onLogout,
          ),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF0D47A1), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.fact_check_outlined),
            selectedIcon: const Icon(Icons.fact_check),
            label: rn ? 'Ukuri' : 'Vérifier',
          ),
          NavigationDestination(
            icon: const Icon(Icons.report_outlined),
            selectedIcon: const Icon(Icons.report),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.folder_outlined),
            selectedIcon: const Icon(Icons.folder),
            label: rn ? 'Dossiers' : 'Suivi',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Ishure' : 'Académie',
          ),
          NavigationDestination(
            icon: const Icon(Icons.quiz_outlined),
            selectedIcon: const Icon(Icons.quiz),
            label: 'Quiz',
          ),
        ],
      ),
    );
  }
}

class FactChecksAndAnalyzeScreen extends StatefulWidget {
  final bool isKirundi;
  final VoidCallback onGoReport;

  const FactChecksAndAnalyzeScreen({
    super.key,
    required this.isKirundi,
    required this.onGoReport,
  });

  @override
  State<FactChecksAndAnalyzeScreen> createState() => _FactChecksAndAnalyzeScreenState();
}

class _FactChecksAndAnalyzeScreenState extends State<FactChecksAndAnalyzeScreen> {
  final _inputCtrl = TextEditingController();
  String? _analysisResult;

  @override
  void dispose() {
    _inputCtrl.dispose();
    super.dispose();
  }

  Color _verdictColor(String v) {
    if (v == 'VRAI') return const Color(0xFF2E7D32);
    if (v == 'FAUX') return const Color(0xFFC62828);
    if (v == 'TROMPEUR') return const Color(0xFFEF6C00);
    if (v == 'HORS_CONTEXTE') return const Color(0xFF6A1B9A);
    return const Color(0xFF455A64);
  }

  String _verdictLabel(String v, bool rn) {
    if (v == 'VRAI') return rn ? 'Y’UKURI' : 'VRAI';
    if (v == 'FAUX') return rn ? 'IKINYOMA' : 'FAUX';
    if (v == 'TROMPEUR') return rn ? 'IRAHOENDA' : 'TROMPEUR';
    if (v == 'HORS_CONTEXTE') return rn ? 'HANZE Y’IKINTU' : 'HORS CONTEXTE';
    return rn ? 'NTIRASUZUMWA' : 'NON VÉRIFIÉE';
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'Suzuma inkuru imbere yo kuyisangira' : 'Vérifier une information (analyse préliminaire)',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0D47A1)),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _inputCtrl,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: rn
                        ? 'Shiramwo ubutumwa canke lien ushaka gusuzuma...'
                        : 'Collez ici le message ou le lien que vous souhaitez vérifier...',
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D47A1),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 46),
                  ),
                  icon: const Icon(Icons.search),
                  label: Text(rn ? 'SUZUMA IYO NKURU' : 'ANALYSER CETTE INFORMATION'),
                  onPressed: () {
                    final txt = _inputCtrl.text.trim();
                    if (txt.isEmpty) return;
                    setState(() {
                      _analysisResult = rn
                          ? 'Iri suzuma rya mbere si ryo ryanyuma. Ntugusangire iyo nkuru utarasuzuma ku masoko yemewe canke ngo uyirungikire aba Jeunes Détectives de l’Info.'
                          : 'Analyse préliminaire : cette analyse ne constitue pas une vérification définitive. Vérifiez la source officielle, la date et le contexte, ou soumettez ce contenu aux Jeunes Détectives de l’Info.';
                    });
                  },
                ),
                if (_analysisResult != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_analysisResult!, style: const TextStyle(fontSize: 13)),
                        const SizedBox(height: 6),
                        TextButton.icon(
                          onPressed: widget.onGoReport,
                          icon: const Icon(Icons.send, size: 16),
                          label: Text(rn ? 'Rungikira aba Détectives' : 'Soumettre aux Jeunes Détectives'),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          rn ? 'Ivyasuzumwe vyasohotse' : 'Résultats des vérifications publiées',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ...publishedFactChecks.map((item) {
          final color = _verdictColor(item.verdict);
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(6)),
                        child: Text(
                          _verdictLabel(item.verdict, rn),
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
                        ),
                      ),
                      const Spacer(),
                      Text(item.date, style: const TextStyle(fontSize: 11.5, color: Colors.black54)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn ? item.claimRn : item.claimFr,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5),
                  ),
                  const SizedBox(height: 6),
                  Text(rn ? item.explanationRn : item.explanationFr, style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 6),
                  Text(
                    '${rn ? "Isoko" : "Source"} : ${rn ? item.sourceRn : item.sourceFr}',
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      icon: const Icon(Icons.copy, size: 16),
                      label: Text(rn ? 'Koporora' : 'Copier'),
                      onPressed: () {
                        final msg = '[${_verdictLabel(item.verdict, rn)}] ${rn ? item.claimRn : item.claimFr} — ${rn ? item.explanationRn : item.explanationFr}';
                        Clipboard.setData(ClipboardData(text: msg));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(rn ? 'Vyakoporowe!' : 'Vérification copiée pour partage.')),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class ReportRumorScreen extends StatefulWidget {
  final bool isKirundi;
  final List<RumorReport> reports;
  final ValueChanged<RumorReport> onAddReport;

  const ReportRumorScreen({
    super.key,
    required this.isKirundi,
    required this.reports,
    required this.onAddReport,
  });

  @override
  State<ReportRumorScreen> createState() => _ReportRumorScreenState();
}

class _ReportRumorScreenState extends State<ReportRumorScreen> {
  String _category = 'Fausse offre d’emploi';
  String _platform = 'WhatsApp';
  String _province = 'Bujumbura Mairie';
  bool _confidential = true;
  final _descCtrl = TextEditingController();
  String? _lastRef;

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final categories = [
      'Fausse offre d’emploi',
      'Fausse bourse d’études',
      'Faux financement',
      'Information sanitaire douteuse',
      'Discours de haine',
      'Image ou vidéo suspecte',
      'Autre',
    ];
    final platforms = ['WhatsApp', 'Facebook', 'TikTok', 'Telegram', 'Radio', 'Site Internet', 'Autre'];
    final provinces = ['Bujumbura Mairie', 'Gitega', 'Ngozi', 'Muyinga', 'Makamba', 'Bururi', 'Autre'];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'Menyesha ibihuha canke inkuru irimwo amakenga' : 'Signaler une rumeur',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _category,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’inkuru' : 'Catégorie',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
          onChanged: (v) => setState(() => _category = v ?? _category),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _platform,
          decoration: InputDecoration(
            labelText: rn ? 'Aho wayisanze' : 'Plateforme d’origine',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: platforms.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
          onChanged: (v) => setState(() => _platform = v ?? _platform),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _province,
          decoration: InputDecoration(
            labelText: rn ? 'Intara' : 'Province',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: provinces.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
          onChanged: (v) => setState(() => _province = v ?? _province),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _descCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Sigura igituma iyo nkuru itera amakenga' : 'Expliquez pourquoi cette information vous semble suspecte',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          title: Text(rn ? 'Gukingira izina ryanje (confidentiel)' : 'Protéger mon identité (signalement confidentiel)'),
          value: _confidential,
          onChanged: (v) => setState(() => _confidential = v),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00838F),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'RUNGIKA IMENYESHA' : 'ENVOYER MON SIGNALEMENT'),
          onPressed: () {
            if (_descCtrl.text.trim().isEmpty) return;
            final ref = 'UKURI-2026-000${126 + widget.reports.length}';
            widget.onAddReport(
              RumorReport(
                refId: ref,
                categoryFr: _category,
                categoryRn: _category,
                platform: _platform,
                province: _province,
                description: _descCtrl.text.trim(),
                statusFr: 'Nouveau signalement',
                statusRn: 'Gishasha',
                confidential: _confidential,
                date: 'Aujourd’hui',
              ),
            );
            setState(() {
              _lastRef = ref;
              _descCtrl.clear();
            });
          },
        ),
        if (_lastRef != null) ...[
          const SizedBox(height: 14),
          Card(
            color: const Color(0xFFE8F5E9),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                rn
                    ? 'Imenyesha ryawe ryakiriwe neza ! Inomero : $_lastRef'
                    : 'Votre signalement a été enregistré avec succès ! Référence : $_lastRef',
                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class MyReportsScreen extends StatelessWidget {
  final bool isKirundi;
  final List<RumorReport> reports;

  const MyReportsScreen({
    super.key,
    required this.isKirundi,
    required this.reports,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: reports.length,
      itemBuilder: (context, i) {
        final r = reports[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: Icon(r.confidential ? Icons.lock : Icons.folder_open, color: const Color(0xFF0D47A1)),
            title: Text('${r.refId} — ${rn ? r.categoryRn : r.categoryFr}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13.5)),
            subtitle: Text('${r.platform} · ${r.province}\n${r.description}\n• ${rn ? r.statusRn : r.statusFr} (${r.date})'),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}

class AcademyScreen extends StatefulWidget {
  final bool isKirundi;
  const AcademyScreen({super.key, required this.isKirundi});

  @override
  State<AcademyScreen> createState() => _AcademyScreenState();
}

class _AcademyScreenState extends State<AcademyScreen> {
  final Set<int> _done = {1};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final progress = _done.length / mediaModules.length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE3F2FD),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'Ishure ry’aba Détectives de l’Info' : 'Académie des Détectives de l’Info',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
                ),
                const SizedBox(height: 6),
                Text('${(progress * 100).round()} % — ${_done.length} / ${mediaModules.length}'),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: progress, minHeight: 9, borderRadius: BorderRadius.circular(6)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...mediaModules.map((m) {
          final isDone = _done.contains(m.number);
          final pts = rn ? m.pointsRn : m.pointsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: isDone ? const Color(0xFF0D47A1) : Colors.grey.shade300,
                child: isDone
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text('${m.number}', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
              title: Text(rn ? m.titleRn : m.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text(rn ? m.summaryRn : m.summaryFr, style: const TextStyle(fontSize: 12)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...pts.map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5)),
                          )),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDone ? Colors.grey : const Color(0xFF0D47A1),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            if (isDone) {
                              _done.remove(m.number);
                            } else {
                              _done.add(m.number);
                            }
                          });
                        },
                        child: Text(isDone ? (rn ? 'Vyarangiye ✓' : 'Terminé ✓') : (rn ? 'Heza iki cigwa' : 'Marquer comme lu')),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class MediaQuizScreen extends StatefulWidget {
  final bool isKirundi;
  const MediaQuizScreen({super.key, required this.isKirundi});

  @override
  State<MediaQuizScreen> createState() => _MediaQuizScreenState();
}

class _MediaQuizScreenState extends State<MediaQuizScreen> {
  int _idx = 0;
  int? _chosen;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final q = mediaQuizzes[_idx];
    final opts = rn ? q.optionsRn : q.optionsFr;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Quiz ${_idx + 1} / ${mediaQuizzes.length}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0D47A1))),
        const SizedBox(height: 8),
        Text(rn ? q.questionRn : q.questionFr, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...List.generate(opts.length, (i) {
          Color? bg;
          if (_chosen != null) {
            if (i == q.correctIndex) bg = Colors.green.shade100;
            if (i == _chosen && i != q.correctIndex) bg = Colors.red.shade100;
          }
          return Card(
            color: bg,
            child: ListTile(
              title: Text(opts[i], style: const TextStyle(fontSize: 14)),
              onTap: () => setState(() => _chosen = i),
            ),
          );
        }),
        if (_chosen != null) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(10)),
            child: Text(rn ? q.explanationRn : q.explanationFr, style: const TextStyle(fontSize: 13.5)),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D47A1), foregroundColor: Colors.white),
            onPressed: () {
              setState(() {
                _chosen = null;
                _idx = (_idx + 1) % mediaQuizzes.length;
              });
            },
            child: Text(rn ? 'Ikibazo gikurikira' : 'Question suivante'),
          ),
        ],
      ],
    );
  }
}
