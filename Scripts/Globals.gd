extends Node
enum PlayerState {JUMP, FALLING, INACTION, SPRINTING, WALKING, IDLE}
enum growState {SPROUT, SEEDLING, GROWN}
enum PlayerAction {NONE ,WATER, PLANT, HARVEST, SELL}
enum AvailiblePots {ONE, TWO, THREE, FOUR, FIVE, SIX}
enum CartRewards {POT, FERTILIZER, DECOR}
var beancount = 0
var totalbeans = 3
