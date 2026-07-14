import 'package:app_api_rest_boutique/components/end_drawer.dart';
import 'package:flutter/material.dart';

class PageCompteur extends StatefulWidget {
  const PageCompteur({super.key});

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {

  int _Compteur =0;

  @override
  Widget build(BuildContext context) {
    print("Construction de la page compteur");
    
    return Scaffold(
      endDrawer: EndDrawerperso(),
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor,
        title: Text("page Compteur"),
      ),
      body: Center(
        child: SafeArea(
          bottom: true,
          child: Container(
            margin: EdgeInsets.all(10),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              border:Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3,
          
          
              ),
              //BorderRadius:BorderRadius.circular(10),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text("valeur :",
                style: Theme.of(context).textTheme.titleLarge,
                ),
                Text("$_Compteur",
                style: Theme.of(context).textTheme.titleMedium,
                ),
                Text("Cliquer sur le bouton en bas pour incrémenter",
                style: Theme.of(context).textTheme.bodySmall,

                )
                
          

              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
         // print("vous avez cliqué sur le bouton");
         setState(() {
           _Compteur++;
         });
         print("la valeur du compteur est : $_Compteur");

        },
        child: const Icon(Icons.add),
      ),
    );
  }
}