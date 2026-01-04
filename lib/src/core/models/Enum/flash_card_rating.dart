enum FlashCardRating {
  again(0),   
  unsure(1),  
  good(2),    
  mastered(3); 

  final int value;

  const FlashCardRating(this.value);
}