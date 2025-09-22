import processing.serial.*;

Serial puerto;
float dato = 0.0, dato1 = 0.0 ,dato2 = 0.0;

String valor= "";

ArrayList<Float> g1 = new ArrayList<Float>();


int max = 100;

void setup(){
  size (600,300);
  puerto = new Serial(this, "COM6", 115200);
  puerto.bufferUntil('\n');
}

void draw(){
  background(255);
  stroke(0);
  fill(0,255,0);
  textSize(24);
  text("Dato original:"+dato1,10,20);
  stroke(0,0,0);
  
  
  stroke(255,0,0);
  float yMin= map(100,10,100,height-10,100);
  line(0,yMin,width,yMin);
  stroke(0,0,255);
  noFill();
  beginShape();
  for (int i = 0; i < g1.size(); i++) {
    float y = g1.get(i); 
    vertex(i * (width / float(max)), y);
  }
  endShape();
 stroke(255,0,0);
  float yMax= map(10,10,100,height-10,100);
  line(0,yMax,width,yMax);
}



void serialEvent(Serial puerto){
  valor = puerto.readStringUntil('\n');
  if (valor != null ){
    dato = float(valor);
    dato1 = map (dato,1,4095,height-10,100);
    print(dato1+'\n');
    //dato2 = map (dato,1,500,50,100);

    g1.add(dato1);

    
    if (g1.size() > max)
    g1.remove(0);
    //if (g2.size() > max) g2.remove(0);
    //if (g3.size() > max) g3.remove(0);
  }
}
