import processing.serial.*;
Serial puerto;
float dato=0.0,dato1=0.0,dato2=0.0;
String valor="";
ArrayList<Float> g0=new ArrayList<Float>();
ArrayList<Float> g1=new ArrayList<Float>();
ArrayList<Float> g2=new ArrayList<Float>();
int max=100;

void setup(){
size(600,365);
puerto= new Serial(this,"COM6",115200);
puerto.bufferUntil('\n');
}
void draw(){
background(255);
text("Dato original: "+ dato,10,20);
stroke(0);
fill(100);
textSize(24);
text("Dato mapeado 1 y 50: "+ dato1,10,50);
stroke(0);
fill(100);
textSize(24);
text("Dato mapeado  2  50 y 100: "+dato2,10,80);
stroke(0,0,0);
fill(100);
stroke(0,0,0);

noFill();

// Gráfica 1: dato original (Rojo)
stroke(255, 0, 0);
beginShape();
for (int i = 0; i < g0.size(); i++) {
  float y = map(g0.get(i), 0, 500, 0, 100);  // escalar
  y += 100;  // desplazamiento
  vertex(i * (width / float(90)), y);
}
endShape();

// Gráfica 2: mapeado 1-50 (Verde)
stroke(0, 255, 0);
beginShape();
for (int i = 0; i < g1.size(); i++) {
  float y = g1.get(i) + 200;
  vertex(i * (width / float(90)), y);
}
endShape();

// Gráfica 3: mapeado 50-100 (Azul)
stroke(0, 0, 255);
beginShape();
for (int i = 0; i < g2.size(); i++) {
  float y = g2.get(i) + 210;
  vertex(i * (width / float(90)), y);
}
endShape();






}

void serialEvent(Serial puerto){
valor= puerto.readStringUntil('\n');
if(valor !=null){
dato=float(valor);
dato1=map(dato,1,500,1,50);
dato2=map(dato,1,500,50,100);
g0.add(dato);
g1.add(dato1);
g2.add(dato2);
if(g0.size()>max){
  g0.remove(0);
}
if(g1.size()>max){
  g1.remove(0);
}
if(g2.size()>max){
  g2.remove(0);
}

}
}
