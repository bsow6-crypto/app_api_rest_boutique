import 'package:flutter/material.dart';

class EndDrawerperso extends StatefulWidget {
  const EndDrawerperso({super.key});

  @override
  State<EndDrawerperso> createState() => _EndDrawerpersoState();
}

class _EndDrawerpersoState extends State<EndDrawerperso> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          SizedBox(
            height: 120,
            child: DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ), child:Text('Menu'),

            ),
            

          ),
          
          ListTile(
            leading: Icon(Icons.home),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: Text('Accueil'),
            onTap: (){
              Navigator.pushNamedAndRemoveUntil(
                context,
                 "/page-acceuil",
                  (predicate)=>false,
                  );
            },

          ),
         Divider(color: Theme.of(context).colorScheme.tertiary,thickness: 2),
         ListTile(
            leading: Icon(Icons.countertops),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: Text('Compteur'),
            onTap: (){
              Navigator.pushNamedAndRemoveUntil(
                context,
                 "/page-compteur",
                  (predicate)=>false,
                  );
            },

          ),
          ListTile(
            leading: Icon(Icons.person),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: Text('Détails profil'),
            onTap: (){
              Navigator.pushNamedAndRemoveUntil(
                context,
                 "/page-détails-profil",
                  (predicate)=>false,
                  );
            },

          ),
          ListTile(
            leading: Icon(Icons.home),
            tileColor: Theme.of(context).colorScheme.secondary,
            title: Text('Boutique'),
            onTap: (){
              Navigator.pushNamedAndRemoveUntil(
                context,
                 "/page-boutique",
                  (predicate)=>false,
                  );
            },

          ),
        ],
      ),
      
    );
  }
}