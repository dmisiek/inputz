import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:inputz_example/common/widgets/centered_content.dart';
import 'package:inputz_example/features/delivery/ui/delivery_page.dart';
import 'package:inputz_example/features/pricing/ui/pricing_page.dart';
import 'package:inputz_example/features/profile/ui/profile_page.dart';
import 'package:inputz_example/features/survey_builder/ui/survey_builder_page.dart';
import 'package:inputz_example/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'inputz example',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      localizationsDelegates: const [
        Translations.delegate,
        FormBuilderLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const _HomePage(),
    );
  }
}

class _HomePage extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('inputz example')),
      body: CenteredContent(
        child: ListView(
          children: [
            ListTile(
              title: const Text('Profile'),
              subtitle: const Text('Basic form with validation and submit'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const ProfilePage()),
            ),
            ListTile(
              title: const Text('Delivery'),
              subtitle: const Text('Fields depend on the selected method'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const DeliveryPage()),
            ),
            ListTile(
              title: const Text('Pricing'),
              subtitle: const Text('Values set from code'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const PricingPage()),
            ),
            ListTile(
              title: const Text('Survey builder'),
              subtitle: const Text('Lists and groups added by the user'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const SurveyBuilderPage()),
            ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }
}
