let average = {};

// Propereties
average.numbers = [];

// Methods
average.getNumbers = function () {
  let txt = document.getElementById('numbers').value;
  this.numbers = txt.split('\n');
  for (i = 0; i < this.numbers.length; i++) {
    this.numbers[i] = parseFloat(this.numbers[i]);
  }
  // document.getElementById('result').innerHTML = "Средно аритметично = " +  this.calcAverage();
  let average = this.calcAverage();
  
  document.getElementById('result').innerHTML = "Стандартно отклонение = " +  this.calcDeviation(average);
}
