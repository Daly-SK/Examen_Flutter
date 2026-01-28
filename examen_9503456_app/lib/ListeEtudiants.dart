import 'package:examen_9503456_app/Etudiants.dart';
import 'package:examen_9503456_app/EtudiantsDetails.dart';
import 'package:flutter/material.dart';

class Listeetudiants extends StatefulWidget {
  const Listeetudiants({super.key});

  @override
  State<Listeetudiants> createState() => _ContactlistState();
}

class _ContactlistState extends State<Listeetudiants> {
  List<Etudiants> contacts = [
    Etudiants("Mikaou", "Diallo", "3II", "9503535", "15,50"),
    Etudiants("Pydjo", "Coulibaly", "1CPB", "9503636", "18"),
    Etudiants("Daken", "Camara", "2FM", "9503737", "10;75"),
    Etudiants("Naomi", "Tall", "4ISR", "0000000000000", "13"),
    Etudiants("Mariline", "Monro", "3GLT", "S250645", "17"),
  ];

  var variable = true;
  TextEditingController nom = TextEditingController();
  TextEditingController prenom = TextEditingController();
  TextEditingController identifiant = TextEditingController();
  TextEditingController classe = TextEditingController();
  TextEditingController note = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Liste d'etudiant"),
        excludeHeaderSemantics: false,

        actions: [
          InkWell(
            onTap: () {
              variable = false;
              setState(() {});
              print("affichage du formulaire $variable");
            },
            child: Icon(Icons.add),
          ),
        ],
      ),
      body: variable
          ? showlistview()
          : Column(
              children: [
                Text("Ajout"),

                TextField(
                  controller: nom,
                  decoration: InputDecoration(
                    labelText: "nom",
                    hintText: "entrer Le nom de l'étudiant",
                  ),
                ),

                SizedBox(height: 10),
                TextField(
                  controller: prenom,
                  decoration: InputDecoration(
                    labelText: "prenom",
                    hintText: "entrer le prenom de l'étudiant",
                  ),
                ),

                SizedBox(height: 10),
                TextField(
                  controller: identifiant,
                  decoration: InputDecoration(
                    labelText: "numero de l'étudiant",
                    hintText: "entrer un numero de l'étudiant",
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: classe,
                  decoration: InputDecoration(
                    labelText: "classe ",
                    hintText: "Exemple 3II",
                  ),
                ),
                SizedBox(height: 10),
                TextField(
                  controller: classe,
                  decoration: InputDecoration(
                    labelText: "note ",
                    hintText: "exemple 20/20",
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    print("Enregistrement en cours......");
                    if (nom.text.isEmpty ||
                        prenom.text.isEmpty ||
                        identifiant.text.isEmpty ||
                        classe.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("veuillez remplir tous les champs"),
                        ),
                      );
                      setState(() {});
                    } else {
                      variable = true;
                      Etudiants c = Etudiants(
                        nom.text,
                        prenom.text,
                        identifiant.text,
                        classe.text,
                        note.text,
                      );
                      contacts.add(c);
                    }
                    setState(() {});
                  },
                  child: Text("Enregistrer"),
                ),
              ],
            ),
    );
  }

  Widget showlistview() {
    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, index) {
        return InkWell(
          onDoubleTap: () {
            contacts.remove(contacts[index]);
            setState(() {});
          },
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (context) =>
                    Etudiantsdetails(etudiants: contacts[index]),
              ),
            );
          },
          child: Card(
            elevation: 10,
            child: ListTile(
              leading: Text(contacts[index].classe),
              title: Text(contacts[index].nom),
              subtitle: Text(contacts[index].identifiant),
            ),
          ),
        );
      },
    );
  }
}
