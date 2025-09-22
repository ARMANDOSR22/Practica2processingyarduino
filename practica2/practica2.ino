void setup() {
  // put your setup code here, to run once:
Serial.begin(115200);
}

void loop() {
int a = analogRead(35);

Serial.println(a);

delay(1000);
}