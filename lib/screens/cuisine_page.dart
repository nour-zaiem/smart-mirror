import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class CuisinePage extends StatefulWidget {
  const CuisinePage({super.key});

  @override
  State<CuisinePage> createState() => _CuisinePageState();
}

class _CuisinePageState extends State<CuisinePage> {
  final TextEditingController _searchController = TextEditingController();
  late UserProvider _userProvider;
  
  // Méthodes pour obtenir les données de l'utilisateur connecté
  List<Map<String, dynamic>> get fridgeItems => _userProvider.getFridgeItems();
  List<Map<String, dynamic>> get freezerItems => _userProvider.getFreezerItems();
  List<Map<String, dynamic>> get randoItems => _userProvider.getRandoItems();

  @override
  void initState() {
    super.initState();
    _userProvider = Provider.of<UserProvider>(context, listen: false);
    _searchController.addListener(() {
      setState(() {});
    });
  }

  // Méthode pour filtrer les items selon la recherche
  List<Map<String, dynamic>> _filterItems(List<Map<String, dynamic>> items) {
    if (_searchController.text.isEmpty) {
      return items;
    }
    return items.where((item) {
      final name = item['name'].toString().toLowerCase();
      final searchQuery = _searchController.text.toLowerCase();
      return name.contains(searchQuery);
    }).toList();
  }

  // Méthode pour vérifier le statut d'expiration
  Map<String, dynamic> _checkExpirationStatus(String? date) {
    if (date == null || date.isEmpty) {
      return {'hasStatus': false, 'statusType': null};
    }
    
    try {
      // Parser la date (format JJ/MM/AAAA)
      final parts = date.split('/');
      if (parts.length != 3) {
        return {'hasStatus': false, 'statusType': null};
      }
      
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);
      
      final expirationDate = DateTime(year, month, day);
      final now = DateTime.now();
      final difference = expirationDate.difference(now).inDays;
      
      // Si la date est passée
      if (difference < 0) {
        return {'hasStatus': true, 'statusType': 'warning'};
      }
      
      // Si la date est dans moins de 3 jours (proche)
      if (difference <= 3) {
        return {'hasStatus': true, 'statusType': 'warning'};
      }
      
      // Si la date est dans plus de 3 jours (lointaine)
      return {'hasStatus': true, 'statusType': 'check'};
      
    } catch (e) {
      return {'hasStatus': false, 'statusType': null};
    }
  }

  void _deleteItem(String category, int index) {
    setState(() {
      switch (category) {
        case 'fridge':
          final items = List<Map<String, dynamic>>.from(fridgeItems);
          items.removeAt(index);
          _userProvider.updateFridgeItems(items);
          break;
        case 'freezer':
          final items = List<Map<String, dynamic>>.from(freezerItems);
          items.removeAt(index);
          _userProvider.updateFreezerItems(items);
          break;
        case 'rando':
          final items = List<Map<String, dynamic>>.from(randoItems);
          items.removeAt(index);
          _userProvider.updateRandoItems(items);
          break;
      }
    });
  }

  void _addItem(String category) {
    _showAddItemDialog(category);
  }

  void _showAddItemDialog(String category) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController quantityController = TextEditingController();
    final TextEditingController dateController = TextEditingController();
    
    String selectedCategory = category;
    String selectedIcon = 'tomate.png';

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, dialogSetState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.8,
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Titre
                    Text(
                      'Ajouter un produit',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3748),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Contenu scrollable
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Sélection de la catégorie
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Catégorie:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF4A5568),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  children: [
                                    _buildCategoryChip('Frigo', 'fridge', selectedCategory, (value) {
                                      dialogSetState(() {
                                        selectedCategory = value;
                                        selectedIcon = 'tomate.png';
                                      });
                                    }),
                                    _buildCategoryChip('Congélateur', 'freezer', selectedCategory, (value) {
                                      dialogSetState(() {
                                        selectedCategory = value;
                                        selectedIcon = 'pain.png';
                                      });
                                    }),
                                    _buildCategoryChip('Rando', 'rando', selectedCategory, (value) {
                                      dialogSetState(() {
                                        selectedCategory = value;
                                        selectedIcon = 'eau.png';
                                      });
                                    }),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            
                            // Sélection de l'image
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Image:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF4A5568),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    _buildImageChip('tomate.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('lasagne.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('viande.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('fraise.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('jus.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('pain.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('thon.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('pharma.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('eau.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('fromage.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('lait.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                    _buildImageChip('poulet.png', selectedIcon, (value) {
                                      dialogSetState(() {
                                        selectedIcon = value;
                                      });
                                    }),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            
                            // Champ nom
                            TextField(
                              controller: nameController,
                              decoration: InputDecoration(
                                labelText: 'Nom du produit',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                            ),
                            const SizedBox(height: 12),
                            
                            // Champ quantité
                            TextField(
                              controller: quantityController,
                              decoration: InputDecoration(
                                labelText: 'Quantité',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                            ),
                            const SizedBox(height: 12),
                            
                            // Champ date
                            TextField(
                              controller: dateController,
                              decoration: InputDecoration(
                                labelText: 'Date (JJ/MM/AAAA)',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                hintText: 'ex: 25/12/2025',
                                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    // Boutons
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: Text(
                            'Annuler',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            if (nameController.text.isNotEmpty && quantityController.text.isNotEmpty) {
                              Map<String, dynamic> newItem = {
                                'icon': selectedIcon,
                                'name': nameController.text,
                                'date': dateController.text.isNotEmpty ? dateController.text : null,
                                'quantity': quantityController.text,
                                'hasStatus': false,
                              };
                              
                              setState(() {
                                switch (selectedCategory) {
                                  case 'fridge':
                                    final items = List<Map<String, dynamic>>.from(fridgeItems);
                                    items.add(newItem);
                                    _userProvider.updateFridgeItems(items);
                                    break;
                                  case 'freezer':
                                    final items = List<Map<String, dynamic>>.from(freezerItems);
                                    items.add(newItem);
                                    _userProvider.updateFreezerItems(items);
                                    break;
                                  case 'rando':
                                    final items = List<Map<String, dynamic>>.from(randoItems);
                                    items.add(newItem);
                                    _userProvider.updateRandoItems(items);
                                    break;
                                }
                              });
                              Navigator.of(context).pop();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFE91E63),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text('Ajouter'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCategoryChip(String label, String value, String selectedCategory, Function(String) onSelected) {
    return ChoiceChip(
      label: Text(label),
      selected: selectedCategory == value,
      onSelected: (bool selected) {
        if (selected) onSelected(value);
      },
      backgroundColor: Colors.grey.shade200,
      selectedColor: Colors.blue.shade100,
    );
  }

  Widget _buildImageChip(String imagePath, String selectedIcon, Function(String) onSelected) {
    return Container(
      width: 50,
      height: 50,
      child: ChoiceChip(
        label: Container(
          width: 40,
          height: 40,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              'assets/images/$imagePath',
              width: 40,
              height: 40,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    Icons.image,
                    size: 16,
                    color: Colors.grey.shade400,
                  ),
                );
              },
            ),
          ),
        ),
        selected: selectedIcon == imagePath,
        onSelected: (bool selected) {
          if (selected) onSelected(imagePath);
        },
        backgroundColor: Colors.grey.shade100,
        selectedColor: Colors.green.shade100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: selectedIcon == imagePath ? Colors.green.shade300 : Colors.grey.shade300,
            width: selectedIcon == imagePath ? 2 : 1,
          ),
        ),
      ),
    );
  }

  Widget _buildIconChip(String icon, String selectedIcon, Function(String) onSelected) {
    return ChoiceChip(
      label: Text(icon, style: TextStyle(fontSize: 20)),
      selected: selectedIcon == icon,
      onSelected: (bool selected) {
        if (selected) onSelected(icon);
      },
      backgroundColor: Colors.grey.shade200,
      selectedColor: Colors.green.shade100,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/cuisineF.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // En-tête avec titre et boutons d'action
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFFE91E63), // Fond rose/rouge
                ),
                child: Column(
                  children: [
                    // Première ligne: titre et boutons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'YOUR FOOD',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const Text(
                              'Liste Anti-Gaspillage',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                        // Boutons d'action
                        Row(
                          children: [
                            _buildActionButton('0', Colors.white),
                            const SizedBox(width: 8),
                            _buildActionButton('✓', Colors.green),
                            const SizedBox(width: 8),
                            _buildActionButton('⚠', Colors.orange),
                            const SizedBox(width: 8),
                            _buildActionButton('☰', Colors.white),
                            const SizedBox(width: 8),
                            _buildActionButton('✕', Colors.white, isLarge: true),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    // Barre de recherche
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Rechercher...',
                          prefixIcon: const Icon(Icons.search, color: Colors.grey),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.clear, color: Colors.grey),
                            onPressed: () {
                              _searchController.clear();
                            },
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Corps avec scroll
              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Section Frigo - ROUGE
                          _buildFoodSection(
                            title: 'Frigo',
                            count: _filterItems(fridgeItems).length,
                            containerColor: const Color(0xFFFF3B30), // Rouge
                            category: 'fridge',
                            items: List.generate(_filterItems(fridgeItems).length, (index) => 
                              _buildFoodItem(
                                icon: _filterItems(fridgeItems)[index]['icon'],
                                name: _filterItems(fridgeItems)[index]['name'],
                                date: _filterItems(fridgeItems)[index]['date'],
                                quantity: _filterItems(fridgeItems)[index]['quantity'],
                                hasStatus: _filterItems(fridgeItems)[index]['hasStatus'] ?? false,
                                statusType: _filterItems(fridgeItems)[index]['statusType'],
                                category: 'fridge',
                                index: index,
                                containerColor: const Color(0xFFFF3B30), // Rouge
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),

                          // Section Congélateur - BLEU
                          _buildFoodSection(
                            title: 'Congélateur',
                            count: _filterItems(freezerItems).length,
                            containerColor: const Color(0xFF007AFF), // Bleu
                            category: 'freezer',
                            items: List.generate(_filterItems(freezerItems).length, (index) => 
                              _buildFoodItem(
                                icon: _filterItems(freezerItems)[index]['icon'],
                                name: _filterItems(freezerItems)[index]['name'],
                                date: _filterItems(freezerItems)[index]['date'],
                                quantity: _filterItems(freezerItems)[index]['quantity'],
                                hasStatus: _filterItems(freezerItems)[index]['hasStatus'] ?? false,
                                statusType: _filterItems(freezerItems)[index]['statusType'],
                                category: 'freezer',
                                index: index,
                                containerColor: const Color(0xFF007AFF), // Bleu
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),

                          // Section Rando - VERT
                          _buildFoodSection(
                            title: 'Rando',
                            count: _filterItems(randoItems).length,
                            containerColor: const Color(0xFF34C759), // Vert
                            category: 'rando',
                            items: List.generate(_filterItems(randoItems).length, (index) => 
                              _buildFoodItem(
                                icon: _filterItems(randoItems)[index]['icon'],
                                name: _filterItems(randoItems)[index]['name'],
                                date: _filterItems(randoItems)[index]['date'],
                                quantity: _filterItems(randoItems)[index]['quantity'],
                                hasStatus: _filterItems(randoItems)[index]['hasStatus'] ?? false,
                                statusType: _filterItems(randoItems)[index]['statusType'],
                                category: 'rando',
                                index: index,
                                containerColor: const Color(0xFF34C759), // Vert
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),

                          // Section Images - Produits disponibles
                          _buildImageSection(),

                          // Icône d'ananas en bas
                          const SizedBox(height: 30),
                          const Center(
                            child: Text(
                              '🍍',
                              style: TextStyle(fontSize: 30),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(String text, Color color, {bool isLarge = false}) {
    return Container(
      width: isLarge ? 40 : 32,
      height: isLarge ? 40 : 32,
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: isLarge ? 18 : 14,
          ),
        ),
      ),
    );
  }

  Widget _buildFoodSection({
    required String title,
    required int count,
    required Color containerColor,
    required String category,
    required List<Widget> items,
  }) {
    return Column(
      children: [
        // En-tête de section
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () {},
                ),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: containerColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'X$count',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: containerColor,
                    ),
                  ),
                ),
              ],
            ),
            IconButton(
              icon: const Icon(Icons.add, size: 24),
              onPressed: () => _addItem(category),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Liste des items
        Column(children: items),
      ],
    );
  }

  Widget _buildImageSection() {
    return Container(
      constraints: BoxConstraints(
        maxHeight: 300,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // En-tête de section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.image, size: 20),
                    onPressed: () {},
                  ),
                  Text(
                    'Produits disponibles',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          
          // Contenu scrollable
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ligne 1: Produits laitiers et viande
                  Text(
                    'Produits laitiers & Viande',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildImageCard('fromage.png', 'Fromage'),
                      _buildImageCard('lait.png', 'Lait'),
                      _buildImageCard('poulet.png', 'Poulet'),
                    ],
                  ),
                  
                  const SizedBox(height: 15),
                  
                  // Ligne 2: Fruits
                  Text(
                    'Fruits',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildImageCard('abricot.png', 'Abricot'),
                      _buildImageCard('banane.png', 'Banane'),
                      _buildImageCard('cerise.png', 'Cerise'),
                      _buildImageCard('citron.png', 'Citron'),
                      _buildImageCard('fraise.png', 'Fraise'),
                      _buildImageCard('orange.png', 'Orange'),
                      _buildImageCard('peche.png', 'Pêche'),
                      _buildImageCard('poire.png', 'Poire'),
                      _buildImageCard('pomme.png', 'Pomme'),
                      _buildImageCard('raisin.png', 'Raisin'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCard(String imagePath, String label) {
    return Container(
      width: 60,
      height: 75,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Colors.grey.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/$imagePath',
            width: 30,
            height: 30,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Icon(
                  Icons.image,
                  size: 16,
                  color: Colors.grey.shade400,
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodItem({
    required String icon,
    required String name,
    String? date,
    required String quantity,
    bool hasStatus = false,
    String? statusType,
    required String category,
    required int index,
    required Color containerColor,
  }) {
    // Calculer automatiquement le statut d'expiration
    final expirationStatus = _checkExpirationStatus(date);
    final actualHasStatus = expirationStatus['hasStatus'] as bool;
    final actualStatusType = expirationStatus['statusType'] as String?;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: containerColor.withOpacity(0.6), 
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: containerColor.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icône de l'aliment (image)
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: containerColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: containerColor.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/$icon',
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.image,
                      size: 20,
                      color: Colors.grey.shade400,
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Informations
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D3748),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (date != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          date,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: containerColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        quantity,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: containerColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Statut et bouton suppression
          Row(
            children: [
              if (actualHasStatus)
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: (actualStatusType == 'check' ? Colors.green : Colors.orange).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    actualStatusType == 'check' ? Icons.check_circle : Icons.warning,
                    color: actualStatusType == 'check' ? Colors.green : Colors.orange,
                    size: 18,
                  ),
                ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                  onPressed: () => _deleteItem(category, index),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}