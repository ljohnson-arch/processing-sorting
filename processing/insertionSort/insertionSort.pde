import java.util.Arrays;

float[] numbers = new float[100];
 int minIdx = 0;
int count = 1;
void setup() {
  size(600, 400);
  frameRate(4);
  
  for (int i = 0; i < numbers.length; i++) {
    numbers[i] = (float)Math.random();
  }
  
  // print(Arrays.toString(numbers));
}

void draw() {
  drawBars();
  
  // sorting algorithm here (just one step)
  if(count < numbers.length){
    float key = numbers[count];
    int j = count - 1;
    while(j >= 0 && numbers[j] > key){
        numbers[j + 1] = numbers[j];
        j--;
    }
    numbers[j + 1] = key;
    count++;
  }
    
  
}

void drawBars() {
  background(200);
  fill(40);
  for (int i = 0; i < numbers.length; i++) {
    float spacing = (float)width / numbers.length; 
    rect(i * spacing, height, spacing, -numbers[i] * height);
  }
}
