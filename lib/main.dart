import 'package:flutter/material.dart';

void main() {
  runApp(const SportOrderApp());
}

const navy = Color(0xFF14243A);
const blue = Color(0xFF2864E8);

class SportOrderApp extends StatelessWidget {
  const SportOrderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SPORT ORDER',
      theme: ThemeData(useMaterial3: true, fontFamily: 'Arial'),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.sports_soccer, size: 85, color: blue),

                const SizedBox(height: 20),

                const Text(
                  'SPORT ORDER',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                    color: navy,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  'SYSTEM ZAMAWIANIA ODZIEŻY SPORTOWEJ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.5,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 65),

                const Text(
                  'Jesteś zawodnikiem?',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  height: 65,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OrderPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: const Text(
                      'ZŁÓŻ ZAMÓWIENIE',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 65),

                const Divider(),

                const SizedBox(height: 25),

                const Text(
                  'PANEL TRENERA',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),

                const SizedBox(height: 15),

                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.lock_outline),
                  label: const Text('ZALOGUJ SIĘ'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: navy,
                    side: const BorderSide(color: navy),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 65),

                const Text(
                  'SPORT ORDER © 2026',
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// EKRAN ZAMÓWIENIA

// FORMULARZ ZAMÓWIENIA

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final surnameController = TextEditingController();
  final numberController = TextEditingController();
  final shirtNameController = TextEditingController();
  final notesController = TextEditingController();

  String? club;
  String? team;
  String? selectedCut;

  bool showSizeTable = false;

  Map<String, bool> hoveredColors = {'Czerwony': false, 'Niebieski': false};

  Map<String, bool> selectedColors = {'Czerwony': false, 'Niebieski': false};

  final sizesDamskie = [
    '122',
    '128',
    '134',
    '140',
    '146',
    '152',
    '158',
    '32',
    '34',
    '36',
    '38',
    '40',
    '42',
    '44',
    '46',
  ];
  final sizesMeskie = [
    '122',
    '128',
    '134',
    '140',
    '146',
    '152',
    '158',
    'S',
    'M',
    'L',
    'XL',
    'XXL',
    'XXXL',
  ];

  final Map<String, bool> products = {
    'Strój meczowy': true,
    /*'Spodenki': true,
    'Getry': false,
    'Bluza': false,
    'Dres': false,
    'Kurtka': false,
    'Torba sportowa': false,*/
  };

  final Map<String, String?> productSizes = {
    'Strój meczowy': null,

    /*'Spodenki': 'M',
    'Getry': null,
    'Bluza': null,
    'Dres': null,
    'Kurtka': null,
    'Torba sportowa': null,*/
  };

  Widget colorOption(String colorName, String imagePath, Color color) {
    final selected = selectedColors[colorName] ?? false;
    final hovered = hoveredColors[colorName] ?? false;

    return Expanded(
      child: MouseRegion(
        onEnter: (_) {
          setState(() {
            hoveredColors[colorName] = true;
          });
        },
        onExit: (_) {
          setState(() {
            hoveredColors[colorName] = false;
          });
        },
        child: Container(
          margin: const EdgeInsets.all(6),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? blue : Colors.grey.shade300,
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Text(
                colorName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 10),

              AnimatedScale(
                scale: hovered ? 1.06 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (dialogContext) => Dialog(
                        backgroundColor: Colors.transparent,
                        child: Stack(
                          alignment: Alignment.topRight,
                          children: [
                            InteractiveViewer(
                              minScale: 0.5,
                              maxScale: 4,
                              child: Image.asset(
                                imagePath,
                                fit: BoxFit.contain,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                Navigator.pop(dialogContext);
                              },
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      imagePath,
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 110,
                          height: 110,
                          color: Colors.grey.shade200,
                          child: const Icon(
                            Icons.image_not_supported,
                            size: 35,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Checkbox(
                value: selected,
                activeColor: blue,
                onChanged: (value) {
                  setState(() {
                    selectedColors[colorName] = value ?? false;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    surnameController.dispose();
    numberController.dispose();
    shirtNameController.dispose();
    notesController.dispose();
    super.dispose();
  }

  Widget sectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 15),
      child: Row(
        children: [
          Icon(icon, color: blue, size: 25),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
        ],
      ),
    );
  }

  Widget textField(
    String label,
    TextEditingController controller, {
    String? hint,
    TextInputType keyboard = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  Widget dropdown(
    String label,
    String? value,
    List<String> options,
    Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: DropdownButtonFormField<String>(
        initialValue: value,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
        items: options.map((item) {
          return DropdownMenuItem(value: item, child: Text(item));
        }).toList(),
        onChanged: onChanged,
        validator: (value) => value == null ? 'Wybierz $label' : null,
      ),
    );
  }

  Widget productItem(String product) {
    final selected = products[product] ?? false;

    final availableSizes = selectedCut == 'Damski' ? sizesDamskie : sizesMeskie;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: selected ? blue : Colors.grey.shade300),
      ),
      child: Column(
        children: [
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(product),
            value: selected,
            activeColor: blue,
            onChanged: (value) {
              setState(() {
                products[product] = value ?? false;
                productSizes[product] = null;
              });
            },
          ),

          if (selected)
            DropdownButtonFormField<String>(
              initialValue: productSizes[product],
              decoration: InputDecoration(
                labelText: 'Rozmiar',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              hint: Text(
                selectedCut == null
                    ? 'Najpierw wybierz krój koszulki'
                    : 'Wybierz rozmiar',
              ),
              items: selectedCut == null
                  ? []
                  : availableSizes.map((size) {
                      return DropdownMenuItem<String>(
                        value: size,
                        child: Text(size),
                      );
                    }).toList(),
              onChanged: selectedCut == null
                  ? null
                  : (value) {
                      setState(() {
                        productSizes[product] = value;
                      });
                    },
              validator: (value) {
                if (selectedCut == null) {
                  return 'Najpierw wybierz krój koszulki';
                }

                if (value == null) {
                  return 'Wybierz rozmiar';
                }

                return null;
              },
            ),
        ],
      ),
    );
  }

  void submitOrder() {
    if (selectedCut == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Wybierz krój damski lub męski.')),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final selectedProducts = products.entries
        .where((entry) => entry.value)
        .toList();

    if (selectedProducts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Wybierz przynajmniej jeden produkt.')),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Podsumowanie zamówienia'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${nameController.text} ${surnameController.text}'),
              Text('Drużyna: $team'),
              Text('Krój koszulki: $selectedCut'),
              Text('Numer: ${numberController.text}'),
              Text('Nazwisko na koszulce: ${shirtNameController.text}'),
              const Divider(),
              const Text(
                'Zamawiane produkty:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ...selectedProducts.map(
                (item) => Text('${item.key}: ${productSizes[item.key]}'),
              ),
              if (notesController.text.isNotEmpty) ...[
                const Divider(),
                Text('Uwagi: ${notesController.text}'),
              ],
              const SizedBox(height: 10),
              const Text(
                'To jest podgląd. Zamówienie nie zostało jeszcze zapisane.',
                style: TextStyle(color: Colors.orange, fontSize: 12),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Wróć do formularza'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(this.context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Formularz działa poprawnie! Zapis zamówień dodamy później.',
                  ),
                ),
              );
            },
            child: const Text('Zamknij podgląd'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zamówienie stroju'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ZAMÓWIENIE ODZIEŻY SPORTOWEJ',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Wypełnij formularz, aby zamówić swój komplet sportowy.',
                    style: TextStyle(color: Colors.grey),
                  ),

                  sectionTitle('Dane zawodnika', Icons.person_outline),

                  /*dropdown(
                    'Klub',
                    club,
                    ['KS Sport Club', 'Akademia Sportowa'],
                    (value) {
                      setState(() => club = value);
                    },
                  ),*/
                  dropdown(
                    'Drużyna',
                    team,
                    ['Trener A', 'Trener B', 'Trener C', 'Trener D'],
                    (value) {
                      setState(() => team = value);
                    },
                  ),

                  const SizedBox(height: 10),
                  const Text(
                    'Wybierz kolor stroju:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        colorOption(
                          'Czerwony',
                          'assets/images/czerwony.jpg',
                          Colors.red,
                        ),

                        colorOption(
                          'Niebieski',
                          'assets/images/niebieski.jpg',
                          Colors.blue,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  /*textField(
                    'Imię',
                    nameController,
                    validator: (value) =>
                        value == null || value.trim().isEmpty
                            ? 'Podaj imię'
                            : null,
                  ),

                  textField(
                    'Nazwisko',
                    surnameController,
                    validator: (value) =>
                        value == null || value.trim().isEmpty
                            ? 'Podaj nazwisko'
                            : null,
                  ),*/
                  textField(
                    'Numer zawodnika',
                    numberController,
                    keyboard: TextInputType.number,
                    validator: (value) {
                      final number = int.tryParse(value ?? '');
                      if (number == null || number < 1 || number > 99) {
                        return 'Podaj numer od 1 do 99';
                      }
                      return null;
                    },
                  ),

                  textField(
                    'Nazwisko na koszulce',
                    shirtNameController,
                    hint: 'Np. KOWALSKI',
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Podaj nazwisko na koszulce'
                        : null,
                  ),

                  sectionTitle('Wybierz krój koszulki', Icons.checkroom),

                  const Text(
                    'Wybierz odpowiedni krój:',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Damski'),
                          selected: selectedCut == 'Damski',
                          selectedColor: blue.withValues(alpha: 0.2),
                          onSelected: (value) {
                            setState(() {
                              selectedCut = 'Damski';
                              showSizeTable = false;
                              productSizes.updateAll((key, value) => null);
                            });
                          },
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: ChoiceChip(
                          label: const Text('Męski'),
                          selected: selectedCut == 'Męski',
                          selectedColor: blue.withValues(alpha: 0.2),
                          onSelected: (value) {
                            setState(() {
                              selectedCut = 'Męski';
                              showSizeTable = false;
                              productSizes.updateAll((key, value) => null);
                            });
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  if (selectedCut != null) ...[
  const SizedBox(height: 15),

  Center(
    child: TextButton.icon(
      onPressed: () {
        setState(() {
          showSizeTable = !showSizeTable;
        });
      },
      icon: Icon(
        showSizeTable
            ? Icons.keyboard_arrow_up
            : Icons.straighten,
        color: blue,
      ),
      label: Text(
        showSizeTable
            ? 'Ukryj tabelę rozmiarów'
            : 'Zobacz tabelę rozmiarów – krój ${selectedCut!.toLowerCase()}',
        style: const TextStyle(
          color: blue,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    ),
  ),

  if (showSizeTable)
    Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Text(
            selectedCut == 'Damski'
                ? 'TABELA WYMIARÓW – KRÓJ DAMSKI'
                : 'TABELA WYMIARÓW – KRÓJ MĘSKI',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: navy,
              fontSize: 15,
            ),
          ),

          const SizedBox(height: 12),

          Image.asset(
            selectedCut == 'Damski'
                ? 'assets/images/wymiary_damskie.jpg'
                : 'assets/images/wymiary_meskie.png',
            width: double.infinity,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Text(
                'Nie udało się załadować tabeli wymiarów.',
                style: TextStyle(color: Colors.red),
              );
            },
          ),
        ],
      ),
    ),
],


                  const SizedBox(height: 15),

                  sectionTitle(
                    'Wybierz produkty i rozmiary',
                    Icons.checkroom_outlined,
                  ),

                  const Text(
                    'Zaznacz produkty, które chcesz zamówić.',
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 15),

                  ...products.keys.map(productItem),

                  sectionTitle('Dodatkowe informacje', Icons.edit_note),

                  TextFormField(
                    controller: notesController,
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Tutaj wpisz dodatkowe uwagi...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton.icon(
                      onPressed: submitOrder,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text(
                        'PODSUMUJ ZAMÓWIENIE',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// EKRAN LOGOWANIA TRENERA

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Logowanie trenera'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Column(
              children: [
                const Icon(Icons.admin_panel_settings, size: 65, color: blue),

                const SizedBox(height: 25),

                const Text(
                  'PANEL TRENERA',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),

                const SizedBox(height: 30),

                const TextField(
                  decoration: InputDecoration(
                    labelText: 'Adres e-mail',
                    prefixIcon: Icon(Icons.email_outlined),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 18),

                const TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Hasło',
                    prefixIcon: Icon(Icons.lock_outline),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('ZALOGUJ SIĘ'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
