// Bande d'entrée (E), Ascenseur (A), Garages (G1, G2, G3), Bande de sortie (S), Rame de métro (M)
int nE = 0;         // Nombre total de voitures dans l'entrée
int nA = 0;         // Nombre total de voitures dans l'ascenseur
int nG1 = 0, nG2 = 0, nG3 = 0;  // Nombre de voitures dans les garages
int nS = 0;         // Nombre total de voitures dans la sortie
int nM_rame = 0;    // Nombre total de voitures dans la rame

int nBleuE = 0, nGrisE = 0;    // Nombre de voitures bleues/grises dans l'entrée
int nBleuA = 0, nGrisA = 0;    // Nombre de voitures bleues/grises dans l'ascenseur
int nBleuS = 0, nGrisS = 0;    // Nombre de voitures bleues/grises dans la sortie
int nBleuM = 0, nGrisM = 0;    // Nombre de voitures bleues/grises dans le métro

// Les garages ne contiennent que des voitures grises

final int POS_M = 0;   // Position du métro
final int POS_G1 = 1;  // Position du garage 1
final int POS_G2 = 2;  // Position du garage 2
final int POS_G3 = 3;  // Position du garage 3
final int POS_E = 4;   // Position de l'entrée
final int POS_S = 5;   // Position de la sortie

int position_A = POS_E;  // Au départ, l'ascenseur est à la position d'entrée

// Présence d'une rame de métro
boolean existe_M = false;

final int MAX_E = 4;     // Capacité bande d'entrée
final int MAX_S = 4;     // Capacité bande de sortie
final int MAX_A = 2;     // Capacité ascenseur
final int MAX_G1 = 4;    // Capacité garage 1
final int MAX_G2 = 4;    // Capacité garage 2
final int MAX_G3 = 4;    // Capacité garage 3
final int MAX_RAME = 12; // Capacité rame (3 wagons x 4 places)

// Variables pour l'interface utilisateur et l'animation
int btnWidth = 150; // Réintroduire btnWidth comme variable globale
int spacing = 10; // Espacement réduit entre les boutons
int btnHeight = 40;
int startY_buttons = 640;

// Images pour les voitures
PImage carImageBlue, carImageGrey;

void setup() {
  size(1000, 750);  // Taille de la fenêtre
  background(255);  // Fond blanc
  textSize(16);     // Taille du texte
  textAlign(CENTER, CENTER);  // Alignement du texte
  
  // Créer les images des voitures
  carImageBlue = createCarImage(color(50, 50, 200));
  carImageGrey = createCarImage(color(80, 80, 80));
}

// Créer une image simple de voiture
PImage createCarImage(color c) {
  PImage img = createImage(50, 30, ARGB);
  img.loadPixels();
  // Forme de la voiture
  for (int y = 0; y < 30; y++) {
    for (int x = 0; x < 50; x++) {
      int index = y * 50 + x;
      // Dessiner la carrosserie
      if (y > 8 && y < 22 && x > 2 && x < 48) {
        img.pixels[index] = c;
      }
      // Dessiner le toit
      else if (y > 4 && y < 12 && x > 10 && x < 40) {
        img.pixels[index] = c;
      }
      // Dessiner les roues
      else if ((dist(x, y, 15, 22) < 5 || dist(x, y, 35, 22) < 5)) {
        img.pixels[index] = color(20);
      }
      else {
        img.pixels[index] = color(0, 0, 0, 0);
      }
    }
  }
  img.updatePixels();
  return img;
}

void draw() {
  background(255);
  
  // Dessiner le système
  drawSystem();
  
  // Dessiner l'interface utilisateur
  drawUI();
}

// Fonction pour dessiner le système
void drawSystem() {
  // Définir les positions des éléments selon l'image
  int entreeY = 100;
  int entreeX = 100;
  int entreeWidth = 300;
  
  int ascenseurX = 450;
  int ascenseurWidth = 100;
  
  int sortieX = 600;
  int sortieWidth = 300;
  
  int metroY = 550;
  int garageY1 = 220;
  int garageY2 = 280;
  int garageY3 = 340;
  
  int garageX = 700;
  int garageWidth = 200;
  
  // Dessiner la bande d'entrée (E)
  fill(144, 238, 144);  // Vert clair
  rect(entreeX, entreeY, entreeWidth, 20);
  fill(0);
  text("E", entreeX + entreeWidth/2, entreeY + 40);
  
  // Dessiner les voitures dans l'entrée
  for (int i = 0; i < nBleuE; i++) {
    image(carImageBlue, entreeX + 20 + (i % 4) * 70, entreeY - 30, 50, 30);
  }
  for (int i = 0; i < nGrisE; i++) {
    image(carImageGrey, entreeX + 20 + ((nBleuE + i) % 4) * 70, entreeY - 30, 50, 30);
  }
  
  // Dessiner la bande de sortie (S)
  fill(255, 99, 71);  // Rouge clair
  rect(sortieX, entreeY, sortieWidth, 20);
  fill(0);
  text("S", sortieX + sortieWidth/2, entreeY + 40);
  
  // Dessiner les voitures dans la sortie
  for (int i = 0; i < nBleuS; i++) {
    image(carImageBlue, sortieX + 20 + (i % 4) * 70, entreeY - 30, 50, 30);
  }
  for (int i = 0; i < nGrisS; i++) {
    image(carImageGrey, sortieX + 20 + ((nBleuS + i) % 4) * 70, entreeY - 30, 50, 30);
  }
  
  // Dessiner l'ascenseur (A)
  // Couleur de l'ascenseur selon sa position
  if (position_A == POS_E || position_A == POS_S) {
    fill(255, 165, 0);  // Orange
  } else if (position_A == POS_M) {
    fill(100, 100, 255); // Bleu pour la position métro
  } else {
    fill(200, 200, 255); // Bleu clair pour les positions garage
  }
  
  // Position Y de l'ascenseur selon sa position
  int currentY = entreeY;
  if (position_A == POS_M) {
    currentY = metroY - 30;
  } else if (position_A == POS_G1) {
    currentY = garageY1;
  } else if (position_A == POS_G2) {
    currentY = garageY2;
  } else if (position_A == POS_G3) {
    currentY = garageY3;
  } else if (position_A == POS_S) {
    currentY = entreeY;
  }
  
  rect(ascenseurX, currentY, ascenseurWidth, 20);
  fill(0);
  text("A", ascenseurX + ascenseurWidth/2, currentY + 40);
  
  // Dessiner les voitures dans l'ascenseur
  for (int i = 0; i < nBleuA; i++) {
    image(carImageBlue, ascenseurX + 10 + (i % 2) * 55, currentY - 30, 50, 30);
  }
  for (int i = 0; i < nGrisA; i++) {
    image(carImageGrey, ascenseurX + 10 + ((nBleuA + i) % 2) * 55, currentY - 30, 50, 30);
  }
  
  // Dessiner les garages (G1, G2, G3)
  fill(200, 200, 255);
  rect(garageX, garageY1, garageWidth, 20);
  rect(garageX, garageY2, garageWidth, 20);
  rect(garageX, garageY3, garageWidth, 20);
  
  fill(0);
  text("G₁", garageX + garageWidth + 20, garageY1 + 10);
  text("G₂", garageX + garageWidth + 20, garageY2 + 10);
  text("G₃", garageX + garageWidth + 20, garageY3 + 10);
  
  // Dessiner les voitures dans les garages (seulement grises)
  for (int i = 0; i < nG1; i++) {
    image(carImageGrey, garageX + 10 + (i % 4) * 55, garageY1 - 30, 50, 30);
  }
  
  for (int i = 0; i < nG2; i++) {
    image(carImageGrey, garageX + 10 + (i % 4) * 55, garageY2 - 30, 50, 30);
  }
  
  for (int i = 0; i < nG3; i++) {
    image(carImageGrey, garageX + 10 + (i % 4) * 55, garageY3 - 30, 50, 30);
  }
  
  // Dessiner la rame de métro (M)
  noStroke(); // Supprime les traits noirs autour des éléments
  fill(100, 100, 255);  // Bleu
  if (existe_M) {
    // Dessiner les trois wagons
    int wagonWidth = 230;
    int totalWidth = 3 * wagonWidth + 10;
    rect(100, metroY, totalWidth, 80);
    
    // dessiner les séparations entre les wagons, avec stroke seulement pour les séparations des wagons
    stroke(0);
    strokeWeight(4);
    line(100 + wagonWidth, metroY, 100 + wagonWidth, metroY + 80);
    line(100 + 2 * wagonWidth, metroY, 100 + 2 * wagonWidth, metroY + 80);
    noStroke(); // désactiver stroke après avoir dessiné les séparations
    
    // dessiner les voitures dans les wagons
    int wagons = 3;
    int placesParWagon = MAX_RAME / wagons;
    
    // Wagon 1
    for (int i = 0; i < min(nBleuM, placesParWagon); i++) {
      image(carImageBlue, 110 + (i % 4) * 55, metroY + 15, 50, 30);
    }
    int grisWagon1 = min(nGrisM, placesParWagon - min(nBleuM, placesParWagon));
    for (int i = 0; i < grisWagon1; i++) {
      image(carImageGrey, 110 + ((min(nBleuM, placesParWagon) + i) % 4) * 55, metroY + 15, 50, 30);
    }
    
    // Wagon 2
    int bleuRestantes = max(0, nBleuM - placesParWagon);
    int bleuWagon2 = min(bleuRestantes, placesParWagon);
    for (int i = 0; i < bleuWagon2; i++) {
      image(carImageBlue, 110 + wagonWidth + (i % 4) * 55, metroY + 15, 50, 30);
    }
    int grisWagon2 = min(max(0, nGrisM - grisWagon1), placesParWagon - bleuWagon2);
    for (int i = 0; i < grisWagon2; i++) {
      image(carImageGrey, 110 + wagonWidth + ((bleuWagon2 + i) % 4) * 55, metroY + 15, 50, 30);
    }
    
    // Wagon 3
    int bleuRestantes2 = max(0, bleuRestantes - placesParWagon);
    int bleuWagon3 = min(bleuRestantes2, placesParWagon);
    for (int i = 0; i < bleuWagon3; i++) {
      image(carImageBlue, 110 + 2 * wagonWidth + (i % 4) * 55, metroY + 15, 50, 30);
    }
    int grisWagon3 = min(max(0, nGrisM - grisWagon1 - grisWagon2), placesParWagon - bleuWagon3);
    for (int i = 0; i < grisWagon3; i++) {
      image(carImageGrey, 110 + 2 * wagonWidth + ((bleuWagon3 + i) % 4) * 55, metroY + 15, 50, 30);
    }
    
    // dessiner les numéros des wagons
    fill(0);
    text("M", 100 + totalWidth/2, metroY + 100);
    text("Wagon 1", 100 + wagonWidth/2, metroY - 10);
    text("Wagon 2", 100 + wagonWidth + wagonWidth/2, metroY - 10);
    text("Wagon 3", 100 + 2 * wagonWidth + wagonWidth/2, metroY - 10);
  } else {
    // si la rame n'est pas là, juste dessiner le rail
    strokeWeight(10);
    stroke(100);
    line(100, metroY + 40, 800, metroY + 40);
    noStroke(); // désactiver stroke après avoir dessiné le rail
    
    fill(0);
    text("M", 450, metroY + 70);
  }
  
  // Les lignes de connexion sont maintenant masquées
  noStroke();
}


// fonction pour dessiner l'interface utilisateur
void drawUI() {
  int startX = 20;
  int startY = startY_buttons;
  int colWidth = (width - 2*startX) / 6;
  int localBtnWidth = colWidth - spacing;
  
  // Première rangée de 6 boutons
  drawButton(startX, startY, "Nouvelle bleue", 1);
  drawButton(startX + colWidth, startY, "Nouvelle grise", 2);
  drawButton(startX + 2*colWidth, startY, "Entrée → Ascenseur", 3);
  drawButton(startX + 3*colWidth, startY, "Ascenseur → Garage", 4);
  drawButton(startX + 4*colWidth, startY, "Garage → Ascenseur", 5);
  drawButton(startX + 5*colWidth, startY, "Déplacer Ascenseur", 6);
  
  // Deuxième rangée de 6 boutons
  startY += btnHeight + spacing;
  drawButton(startX, startY, "Arrivée Métro", 7);
  drawButton(startX + colWidth, startY, "Départ Métro", 8);
  drawButton(startX + 2*colWidth, startY, "Ascenseur → Métro", 9);
  drawButton(startX + 3*colWidth, startY, "Métro → Ascenseur", 10);
  drawButton(startX + 4*colWidth, startY, "Ascenseur → Sortie", 11);
  drawButton(startX + 5*colWidth, startY, "Vider sortie", 12);
}

// Fonction pour dessiner un bouton
void drawButton(int x, int y, String label, int id) {
  // Calcul local de la largeur du bouton pour chaque appel
  int startX = 20;
  int localBtnWidth = ((width - 2*startX) / 6) - spacing;
  
  // Amélioration du style des boutons
  stroke(100); // Bordure grise
  strokeWeight(2);
  fill(220); // Fond légèrement plus clair
  rect(x, y, localBtnWidth, btnHeight, 8); // Rectangle avec coins arrondis
  noStroke(); // Désactiver le stroke pour le texte
  fill(0);
  text(label, x + localBtnWidth/2, y + btnHeight/2);
}

// Fonction pour gérer les clics sur les boutons
void mousePressed() {
  int startX = 20;
  int colWidth = (width - 2*startX) / 6;
  int btnWidth = colWidth - spacing;
  int startY = startY_buttons;
  
  // Vérifier les clics sur la première rangée
  if (mouseY >= startY && mouseY <= startY + btnHeight) {
    for (int i = 0; i < 6; i++) {
      if (mouseX >= startX + i*colWidth && mouseX <= startX + i*colWidth + btnWidth) {
        // Exécuter l'action correspondante au bouton
        switch (i + 1) {
          case 1: addNewBlueCar(); break;
          case 2: addNewGreyCar(); break;
          case 3: moveFromEntryToElevator(); break;
          case 4: moveFromElevatorToGarage(); break;
          case 5: moveFromGarageToElevator(); break;
          case 6: moveElevator(); break;
        }
      }
    }
  }
  // Vérifier les clics sur la deuxième rangée
  else if (mouseY >= startY + btnHeight + spacing && mouseY <= startY + 2*btnHeight + spacing) {
    for (int i = 0; i < 6; i++) {
      if (mouseX >= startX + i*colWidth && mouseX <= startX + i*colWidth + btnWidth) {
        // Exécuter l'action correspondante au bouton
        switch (i + 1) {
          case 1: metroArrive(); break;
          case 2: metroDepart(); break;
          case 3: moveFromElevatorToMetro(); break;
          case 4: moveFromMetroToElevator(); break;
          case 5: moveFromElevatorToExit(); break;
          case 6: emptySortie(); break;
        }
      }
    }
  }
}

// Ajouter une nouvelle voiture bleue à l'entrée
void addNewBlueCar() {
  if (nE < MAX_E) {
    nE++;
    nBleuE++;
    println("Nouvelle voiture BLEUE ajoutée à l'entrée. Total: " + nE);
  } else {
    println("La bande d'entrée est pleine !");
  }
}

// Ajouter une nouvelle voiture grise à l'entrée
void addNewGreyCar() {
  if (nE < MAX_E) {
    nE++;
    nGrisE++;
    println("Nouvelle voiture GRISE ajoutée à l'entrée. Total: " + nE);
  } else {
    println("La bande d'entrée est pleine !");
  }
}

// Déplacer des voitures de l'entrée vers l'ascenseur
void moveFromEntryToElevator() {
  if (position_A == POS_E && nE > 0 && nA < MAX_A) {
    // Priorité aux voitures bleues (destinées à sortir)
    int bleuToMove = min(nBleuE, MAX_A - nA);
    
    // S'il reste de la place et des voitures grises, les déplacer aussi
    int grisToMove = min(nGrisE, MAX_A - nA - bleuToMove);
    
    // Mettre à jour les compteurs
    nBleuA += bleuToMove;
    nGrisA += grisToMove;
    nBleuE -= bleuToMove;
    nGrisE -= grisToMove;
    
    nA = nBleuA + nGrisA;
    nE = nBleuE + nGrisE;
    
    println(bleuToMove + " voiture(s) BLEUE(S) et " + grisToMove + 
            " voiture(s) GRISE(S) déplacée(s) de l'entrée vers l'ascenseur");
  } else {
    println("Impossible de déplacer des voitures vers l'ascenseur");
    if (position_A != POS_E) println("- L'ascenseur n'est pas à la position d'entrée");
    if (nE <= 0) println("- Pas de voitures dans l'entrée");
    if (nA >= MAX_A) println("- L'ascenseur est plein");
  }
}

// déplacer l'ascenseur vers une autre position
void moveElevator() {
  // changer cycliquement la position de l'ascenseur
  position_A = (position_A + 1) % 6;
  println("Ascenseur déplacé vers la position: " + getPositionName(position_A));
}

// Obtenir le nom de la position à partir de l'indice
String getPositionName(int pos) {
  switch (pos) {
    case POS_M: return "Métro";
    case POS_G1: return "Garage 1";
    case POS_G2: return "Garage 2";
    case POS_G3: return "Garage 3";
    case POS_E: return "Entrée";
    case POS_S: return "Sortie";
    default: return "Inconnue";
  }
}

// Déplacer des voitures de l'ascenseur vers un garage
void moveFromElevatorToGarage() {
  // Vérifier s'il y a des voitures grises dans l'ascenseur
  if (nGrisA <= 0) {
    println("Pas de voitures GRISES dans l'ascenseur pour aller au garage");
    return;
  }
  
  if (position_A == POS_G1 && nG1 < MAX_G1) {
    int toMove = min(nGrisA, MAX_G1 - nG1);
    nG1 += toMove;
    nGrisA -= toMove;
    nA = nBleuA + nGrisA;
    println(toMove + " voiture(s) GRISE(S) déplacée(s) vers le garage G1");
  } else if (position_A == POS_G2 && nG2 < MAX_G2) {
    int toMove = min(nGrisA, MAX_G2 - nG2);
    nG2 += toMove;
    nGrisA -= toMove;
    nA = nBleuA + nGrisA;
    println(toMove + " voiture(s) GRISE(S) déplacée(s) vers le garage G2");
  } else if (position_A == POS_G3 && nG3 < MAX_G3) {
    int toMove = min(nGrisA, MAX_G3 - nG3);
    nG3 += toMove;
    nGrisA -= toMove;
    nA = nBleuA + nGrisA;
    println(toMove + " voiture(s) GRISE(S) déplacée(s) vers le garage G3");
  } else {
    println("Impossible de déplacer des voitures vers un garage");
    println("- L'ascenseur n'est pas à une position de garage ou le garage est plein");
  }
}

// Déplacer des voitures d'un garage vers l'ascenseur
void moveFromGarageToElevator() {
  if (nA >= MAX_A) {
    println("L'ascenseur est plein");
    return;
  }
  
  if (position_A == POS_G1 && nG1 > 0) {
    int toMove = min(nG1, MAX_A - nA);
    nG1 -= toMove;
    nGrisA += toMove;
    nA = nBleuA + nGrisA;
    println(toMove + " voiture(s) GRISE(S) déplacée(s) du garage G1 vers l'ascenseur");
  } else if (position_A == POS_G2 && nG2 > 0) {
    int toMove = min(nG2, MAX_A - nA);
    nG2 -= toMove;
    nGrisA += toMove;
    nA = nBleuA + nGrisA;
    println(toMove + " voiture(s) GRISE(S) déplacée(s) du garage G2 vers l'ascenseur");
  } else if (position_A == POS_G3 && nG3 > 0) {
    int toMove = min(nG3, MAX_A - nA);
    nG3 -= toMove;
    nGrisA += toMove;
    nA = nBleuA + nGrisA;
    println(toMove + " voiture(s) GRISE(S) déplacée(s) du garage G3 vers l'ascenseur");
  } else {
    println("Impossible de déplacer des voitures depuis un garage");
    println("- L'ascenseur n'est pas à une position de garage ou le garage est vide");
  }
}

// Déplacer des voitures de l'ascenseur vers le métro
void moveFromElevatorToMetro() {
  if (position_A == POS_M && nA > 0 && existe_M && nM_rame < MAX_RAME) {
    // Priorité aux voitures BLEUES pour le métro
    int bleuToMove = min(nBleuA, MAX_RAME - nM_rame);
    
    // S'il reste de la place et des voitures grises, les déplacer aussi
    int grisToMove = min(nGrisA, MAX_RAME - nM_rame - bleuToMove);
    
    // Mettre à jour les compteurs
    nBleuM += bleuToMove;
    nGrisM += grisToMove;
    nBleuA -= bleuToMove;
    nGrisA -= grisToMove;
    
    nM_rame = nBleuM + nGrisM;
    nA = nBleuA + nGrisA;
    
    println(bleuToMove + " voiture(s) BLEUE(S) et " + grisToMove + 
            " voiture(s) GRISE(S) déplacée(s) vers le métro");
  } else {
    println("Impossible de déplacer des voitures vers le métro");
    if (position_A != POS_M) println("- L'ascenseur n'est pas à la position du métro");
    if (nA <= 0) println("- Pas de voitures dans l'ascenseur");
    if (!existe_M) println("- Pas de rame de métro présente");
    if (nM_rame >= MAX_RAME) println("- La rame de métro est pleine");
  }
}

// Déplacer des voitures du métro vers l'ascenseur
void moveFromMetroToElevator() {
  if (position_A == POS_M && nM_rame > 0 && nA < MAX_A) {
    // Priorité aux voitures bleues pour sortir du métro
    int bleuToMove = min(nBleuM, MAX_A - nA);
    
    // S'il reste de la place et des voitures grises, les déplacer aussi
    int grisToMove = min(nGrisM, MAX_A - nA - bleuToMove);
    
    // Mettre à jour les compteurs
    nBleuA += bleuToMove;
    nGrisA += grisToMove;
    nBleuM -= bleuToMove;
    nGrisM -= grisToMove;
    
    nA = nBleuA + nGrisA;
    nM_rame = nBleuM + nGrisM;
    
    println(bleuToMove + " voiture(s) BLEUE(S) et " + grisToMove + 
            " voiture(s) GRISE(S) déplacée(s) du métro vers l'ascenseur");
  } else {
    println("Impossible de déplacer des voitures depuis le métro");
    if (position_A != POS_M) println("- L'ascenseur n'est pas à la position du métro");
    if (nM_rame <= 0) println("- Pas de voitures dans le métro");
    if (nA >= MAX_A) println("- L'ascenseur est plein");
  }
}

// Vider la bande de sortie
void emptySortie() {
  if (nS > 0) {
    println(nBleuS + " voiture(s) BLEUE(S) et " + nGrisS + 
            " voiture(s) GRISE(S) sortie(s) du système");
    nBleuS = 0;
    nGrisS = 0;
    nS = 0;
  } else {
    println("Pas de voitures dans la bande de sortie");
  }
}

// Arrivée d'une rame de métro
void metroArrive() {
  if (!existe_M) {
    existe_M = true;
    
    // Arriver avec un nombre aléatoire de voitures (entre 0 et 12)
    int totalVoitures = int(random(13));
    
    // Répartir entre bleues et grises (70% grises, 30% bleues)
    nGrisM = int(totalVoitures * 0.7);
    nBleuM = totalVoitures - nGrisM;
    
    nM_rame = nBleuM + nGrisM;
    
    println("Une rame de métro est arrivée avec " + nBleuM + 
            " voiture(s) BLEUE(S) et " + nGrisM + " voiture(s) GRISE(S)");
  } else {
    println("Une rame est déjà présente");
  }
}

// Départ d'une rame de métro
void metroDepart() {
  if (existe_M) {
    existe_M = false;
    println("La rame de métro est partie avec " + nBleuM + 
            " voiture(s) BLEUE(S) et " + nGrisM + " voiture(s) GRISE(S)");
    nBleuM = 0;
    nGrisM = 0;
    nM_rame = 0;
  } else {
    println("Pas de rame présente");
  }
}

// Déplacer des voitures de l'ascenseur vers la sortie
void moveFromElevatorToExit() {
  if (position_A == POS_S && nA > 0 && nS < MAX_S) {
    // Priorité aux voitures bleues pour la sortie
    int bleuToMove = min(nBleuA, MAX_S - nS);
    
    // S'il reste de la place et des voitures grises, les déplacer aussi
    int grisToMove = min(nGrisA, MAX_S - nS - bleuToMove);
    
    // Mettre à jour les compteurs
    nBleuS += bleuToMove;
    nGrisS += grisToMove;
    nBleuA -= bleuToMove;
    nGrisA -= grisToMove;
    
    nS = nBleuS + nGrisS;
    nA = nBleuA + nGrisA;
    
    println(bleuToMove + " voiture(s) BLEUE(S) et " + grisToMove + 
            " voiture(s) GRISE(S) déplacée(s) vers la sortie");
  } else {
    println("Impossible de déplacer des voitures vers la sortie");
    if (position_A != POS_S) println("- L'ascenseur n'est pas à la position de sortie");
    if (nA <= 0) println("- Pas de voitures dans l'ascenseur");
    if (nS >= MAX_S) println("- La bande de sortie est pleine");
  }
}

// de plus si on veut utiliser direct des touche d pc
// appelée lorsqu'une touche est pressée
void keyPressed() {
  switch (key) {
    case 'b':
    case 'B':
      // Nouvelle voiture bleue
      addNewBlueCar();
      break;
      
    case 'g':
    case 'G':
      // Nouvelle voiture grise
      addNewGreyCar();
      break;
      
    case 'e':
    case 'E':
      // Entrée → Ascenseur
      moveFromEntryToElevator();
      break;
      
    case 'm':
    case 'M':
      // Déplacer l'ascenseur
      moveElevator();
      break;
      
    case 'k':
    case 'K':
      // Ascenseur → Garage
      moveFromElevatorToGarage();
      break;
      
    case 'r':
    case 'R':
      // Garage → Ascenseur
      moveFromGarageToElevator();
      break;
      
    case 'a':
    case 'A':
      // Arrivée Métro
      metroArrive();
      break;
      
    case 'd':
    case 'D':
      // Départ Métro
      metroDepart();
      break;
      
    case 's':
    case 'S':
      // Ascenseur → Sortie
      moveFromElevatorToExit();
      break;
      
    case 't':
    case 'T':
      // Ascenseur → Métro
      moveFromElevatorToMetro();
      break;
      
    case 'y':
    case 'Y':
      // Métro → Ascenseur
      moveFromMetroToElevator();
      break;
      
    case 'v':
    case 'V':
      // Vider sortie
      emptySortie();
      break;
  }
}
