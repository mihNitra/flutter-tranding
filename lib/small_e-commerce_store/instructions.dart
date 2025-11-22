import 'package:flutter/material.dart';

class InstructionsScreen extends StatefulWidget {
  const InstructionsScreen({super.key});

  @override
  State<InstructionsScreen> createState() => _InstructionScreenState();
}
class _InstructionScreenState extends State<InstructionsScreen> { 
  bool isFavorite = false;

@override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFFDF6F0),
        body: CustomScrollView(slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 250,
            backgroundColor: const Color.fromARGB(255, 96, 56, 0),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                iconSize: 40,
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    isFavorite = !isFavorite;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isFavorite 
                        ? 'Added to Favorite ❤️'
                        : 'Removed from Favorite 💔',
                      ),
                      duration: Duration(seconds: 1),
                      backgroundColor: isFavorite ? Colors.green : Colors.deepPurpleAccent,
                      )
                  );
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: ClipRRect(
                child: Image.network(
                  'https://cdn.mos.cms.futurecdn.net/FUi2wwNdyFSwShZZ7LaqWf.jpg',
                  fit: BoxFit.cover,
                ), // 👈 Replace with your image path
              ),
            ),
          ),

          // 🧾 Content
          SliverToBoxAdapter(
              child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      const Text(
                        'Salmon Eggs Eggs Benedict',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Tags
                      Row(
                        children: [
                          _buildTag("Breakfast"),
                          const SizedBox(width: 8),
                          _buildTag("American"),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Ingredients title + copy icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "Ingredients",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Icon(Icons.copy, size: 20, color: Colors.grey),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Ingredients card
                      Container(
                        padding: const EdgeInsets.all(16),
                        width: 250,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 237, 225, 216),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black38,
                              blurRadius: 4,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // ignore: sort_child_properties_last
                          children: [
                            Text("• 4 Eggs"),
                            Text("• 2 tbs White Wine Vinegar"),
                            Text("• 2 English Muffins"),
                            Text("• To serve Butter"),
                            Text("• 8 slices Smoked Salmon"),
                            Text("• 2 tsp Lemon Juice"),
                            Text("• 2 tsp White Wine Vinegar"),
                            Text("• 3 Yolks Egg"),
                            Text("• 125g Unsalted Butter"),
                          ],
                          spacing: 5,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Instructions section
                      const Text(
                        "Instructions",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                          padding: const EdgeInsets.all(16),
                          width: 320,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 237, 225, 216),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black38,
                                blurRadius: 4,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            // ignore: sort_child_properties_last
                            children: [
                              const Text(
                                "First make the Hollandaise sauce. Put "
                                "the lemon juice and vinegar in a small "
                                "bowl, add the egg yolks and whisk with "
                                "a balloon whisk until light and frothy. "
                                "Place the bowl over a pan of simmering "
                                "water and whisk until mixture thickens. "
                                "Gradually add the butter, whisking constantly until thick "
                                "- if it looks like it might be splitting, then whisk off the heat for a few mins. Season and keep warm.\n"
                                "\n"
                                "To poach the eggs, bring a large pan of "
                                "water to the boil and add the vinegar. "
                                "Lower the heat so that the water is simmering "
                                "gently. Stir the water so you have a slight whirlpool, then slide in the eggs one by one. "
                                "Cook each for about 4 mins, then remove with a slotted spoon.\n"
                                "\n"
                                "Lightly toast and butter the muffins, "
                                "then put a couple of slices of salmon on "
                                "each half. Top each with an egg, spoon "
                                "chopped chives.",
                                style: TextStyle(height: 1.5),
                              ),
                              const SizedBox(height: 50),
                            ],
                          )),
                      SizedBox(
                        height: 12,
                      ),
                      Text(
                        'Tags',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Tags
                      Row(
                        children: [
                          _buildTags("Bun"),
                          const SizedBox(width: 8),
                          _buildTags("Brunch"),
                        ],
                      ),
                      SizedBox(
                        height: 12,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 185, 118, 134).withOpacity(0.3),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black38,
                              blurRadius: 3,
                              offset: Offset(0, 4)
                            )
                          ]
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor:
                                  const Color.fromARGB(255, 219, 28, 28),
                              child: Text(
                                '▶',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 15),
                              ),
                            ),
                            SizedBox(width: 20,),
                            Column(mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text('Watch on YouTube \n'
                                'Tap to open video totorial'),
                                
                              ],
                            ),
                            SizedBox(width: 180,),
                            Row(
                              children: [
                                Icon(Icons.open_in_new)
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  )))
        ]));
  }

  // 🏷️ Helper widget for tags
  Widget _buildTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 237, 225, 216),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, color: Colors.black87),
      ),
    );
  }

  Widget _buildTags(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
          // color: const Color.fromARGB(255, 237, 225, 216),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color: const Color.fromARGB(255, 237, 225, 216), width: 2)),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, color: Colors.black87),
      ),
    );
  }
}
