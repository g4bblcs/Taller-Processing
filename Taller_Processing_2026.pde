import processing.sound.*;

SoundFile musica, musicaJuego;

int pantalla;
PImage menu;
String nombre = "";
boolean musicaMenu, musicaJ;

void setup() {

  fullScreen();

  menu = loadImage("menu.png");
  musica = new SoundFile(this, "chiikawa.wav");
  musicaJuego = new SoundFile(this, "oh my cat.wav");
  musica.play();
}

void draw() {

  background(0);

  if (pantalla == 0) {
    if (musicaMenu == false) {
      musica.loop();
      musicaMenu = true;
    }
    musicaJuego.pause();
    musicaJ = false;
    image(menu, 0, 0, width, height);

    fill(255);
    textSize(50);
    textAlign(CENTER);

    text("MI JUEGO", width/2, 150);

    fill(100, 0, 200);
    rect(width/2 - 150, 300, 300, 100);

    fill(255);
    text("JUGAR", width/2, 365);

    if (mousePressed &&
      mouseX > width/2 - 150 &&
      mouseX < width/2 + 150 &&
      mouseY > 300 &&
      mouseY < 400) {

      pantalla = 1;
    }
  } else if (pantalla == 1) {
    if (musicaJ == false) {
      musicaJuego.loop();
      musicaJ = true;
    }
    musicaMenu = false;
    musica.pause();
    background(30);
    fill(255);
    textSize(40);

    text("Escribe tu nombre:", width/2, 200);

    fill(255);
    rect(width/2 - 250, 250, 500, 80);

    fill(0);
    text(nombre, width/2, 305);

    if (keyPressed) {

      if (key != BACKSPACE &&
        key != ENTER &&
        key != RETURN) {

        nombre = nombre + key;

        delay(180);
      }

      if (key == ENTER || key == RETURN) {

        pantalla = 2;
      }
    }
    fill(200, 50, 50);
    rect(width/2 - 100, 400, 200, 70);

    fill(255);
    textSize(30);
    text("BORRAR", width/2, 445);

    if (mousePressed &&
      mouseX > width/2 - 100 &&
      mouseX < width/2 + 100 &&
      mouseY > 400 &&
      mouseY < 470) {

      nombre = "";

      delay(120);
    }
  } else if (pantalla == 2) {

    background(0, 50, 100);

    fill(255);

    textSize(50);

    text("Hola " + nombre, width/2, 200);

    text("Bienvenida al juego", width/2, 300);

    fill(150, 0, 200);
    rect(width/2 - 150, 500, 300, 100);
    fill(255);
    textSize(35);
    text("MENU", width/2, 565);
    if (mousePressed &&
      mouseX > width/2 - 150 &&
      mouseX < width/2 + 150 &&
      mouseY > 500 &&
      mouseY < 600) {
      pantalla = 0;
      nombre = "";
      musicaJuego.stop();
      musicaJ = false;
      delay(200);
    }
  }
}
