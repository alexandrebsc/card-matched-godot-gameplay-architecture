class_name TutorialsConstants extends RefCounted

enum TutorialDictKeys {
    POP_UP_TITLE,
    POP_UP_MESSAGES,
    WIKI_TITLE,
    WIKI_MESSAGES,
}

enum TutorialTypes {
    GAME_MODE,
    CARDS,
    COMBO,
}

const AllTutorialTypes = [
    TutorialsConstants.TutorialTypes.GAME_MODE, 
    TutorialsConstants.TutorialTypes.COMBO, 
    TutorialsConstants.TutorialTypes.CARDS
]

const GameModesTutorials = {
    GameplayConstants.Modes.INFINITE: {
            TutorialDictKeys.POP_UP_TITLE: 'Game Mode Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match pairs of cards to score points'],
            TutorialDictKeys.WIKI_TITLE: 'Game Mode\nInfinite',
            TutorialDictKeys.WIKI_MESSAGES: ['Match pairs of cards to score points', 'New cards will reappear after pair matches', 'Make combos to score extra points', 'There are special cards'],
    },
    GameplayConstants.Modes.CLASSIC: {
            TutorialDictKeys.POP_UP_TITLE: 'Game Mode Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match all pairs of cards to win'],
            TutorialDictKeys.WIKI_TITLE: 'Game Mode\nClassic',
            TutorialDictKeys.WIKI_MESSAGES: ['Match all pairs of cards to win', 'No combo or special cards'],
    },
    GameplayConstants.Modes.CHALLENGE_REMEMBER_IT_ALL: {
            TutorialDictKeys.POP_UP_TITLE: 'Challenge Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Memorize all pairs shown at the start!', 'Goal: Match them all'],
            TutorialDictKeys.WIKI_TITLE: 'Challenge\nRemember it all',
            TutorialDictKeys.WIKI_MESSAGES: ['All pairs are shown at the start', 'You have few moves, sometimes, only one', 'Match them all to win'],
    },
    GameplayConstants.Modes.CHALLENGE_CLASSIC_RUSH: {
            TutorialDictKeys.POP_UP_TITLE: 'Challenge Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Time is limited, be fast!', 'Goal: Match all pairs before time is up'],
            TutorialDictKeys.WIKI_TITLE: 'Challenge\nClassic Rush',
            TutorialDictKeys.WIKI_MESSAGES: ['Time is limited', 'Match all pairs before time is up to win'],
    },
    GameplayConstants.Modes.CHALLENGE_EVERY_MOVE_COUNTS: {
            TutorialDictKeys.POP_UP_TITLE: 'Challenge Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Be wise about every move, you have the time!', 'Goal: Reduce the score to zero', 'Tip: use of combo to make more points'],
            TutorialDictKeys.WIKI_TITLE: 'Challenge\nEvery Move Counts',
            TutorialDictKeys.WIKI_MESSAGES: ['Infinite time', 'Limited amount of moves', 'Reduce the score to zero to win', 'Tip: use of combos to make more points'],
    },
    GameplayConstants.Modes.CHALLENGE_SHUFFLE_CAOS: {
            TutorialDictKeys.POP_UP_TITLE: 'Challenge Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match them fast, before they are shuffled again!', 'Goal: Reduce the score to zero'],
            TutorialDictKeys.WIKI_TITLE: 'Challenge\nShuffle Caos',
            TutorialDictKeys.WIKI_MESSAGES: ['Cards are shuffled periodically', 'Reduce the score to zero to win', 'Tip: match them as soon as you find the pair, before they are shuffled again'],
    },
    GameplayConstants.Modes.CHALLENGE_TRAP_FIELD: {
            TutorialDictKeys.POP_UP_TITLE: 'Challenge Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Watch out for the traps!', 'Goal: Reduce the score to zero'],
            TutorialDictKeys.WIKI_TITLE: 'Challenge\nBooby Trap Field',
            TutorialDictKeys.WIKI_MESSAGES: ['Lots of trap cards are on the game', 'Reduce the score to zero to win', "Tip: if you don't know the card, it might be a trap"],
    },
    GameplayConstants.Modes.CHALLENGE_ULTIMATE_MATCH: {
            TutorialDictKeys.POP_UP_TITLE: 'Challenge Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Use the your time and moves wisely!', 'Goal: Reduce the score to zero'],
            TutorialDictKeys.WIKI_TITLE: 'Challenge\nUltimate Match',
            TutorialDictKeys.WIKI_MESSAGES: ['Balanced match with limited moves and time', 'Reduce the score to zero to win'],
    },
}

const CardsWithTutorial = [
    CardsConstants.CardSpriteFrame.FACE_DOUBLE,
    CardsConstants.CardSpriteFrame.FACE_EYES,
    CardsConstants.CardSpriteFrame.FACE_ODDS,
    CardsConstants.CardSpriteFrame.FACE_EVENS,
    CardsConstants.CardSpriteFrame.FACE_TIME,
    CardsConstants.CardSpriteFrame.FACE_JOKER,
    CardsConstants.CardSpriteFrame.FACE_RANDOM,
    CardsConstants.CardSpriteFrame.FACE_SHUFFLE,
    CardsConstants.CardSpriteFrame.FACE_BOMB,
    CardsConstants.CardSpriteFrame.FACE_LOCK,
    CardsConstants.CardSpriteFrame.FACE_THIEF,
]

const CardsTutorials = {
    CardsConstants.CardSpriteFrame.FACE_DOUBLE: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Double Pair', 'Matching a pair doubles points scored for a limited time'],
            TutorialDictKeys.WIKI_TITLE: 'Double Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['Matching a pair doubles points scored for a limited time'],
    },
    CardsConstants.CardSpriteFrame.FACE_EYES: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Eyes Pair', 'Matching a pair reveals all cards for a few seconds'],
            TutorialDictKeys.WIKI_TITLE: 'Eyes Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['Matching a pair reveals all cards for a few seconds'],
    },
    CardsConstants.CardSpriteFrame.FACE_ODDS: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Odds Pair', 'Matching a pair marks the backs of all odd-numbered cards'],
            TutorialDictKeys.WIKI_TITLE: 'Odds Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['Matching a pair marks the backs of all odd-numbered cards'],
    },
    CardsConstants.CardSpriteFrame.FACE_EVENS: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Evens Pair', 'Matching a pair marks the backs of all even-numbered cards'],
            TutorialDictKeys.WIKI_TITLE: 'Evens Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['Matching a pair marks the backs of all even-numbered cards'],
    },
    CardsConstants.CardSpriteFrame.FACE_TIME: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Time Pair', 'As soon as it is flipped, the clock starts to tick for it to disappear', 'Match a pair earn extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Time Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['When flipped, the clock starts', 'If not matched in time, it will disappear', 'Match a pair earn extra points'],
    },
    CardsConstants.CardSpriteFrame.FACE_JOKER: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Joker Card', 'The joker matches with any card'],
            TutorialDictKeys.WIKI_TITLE: 'Joker Card',
            TutorialDictKeys.WIKI_MESSAGES: ['The joker matches with any card'],
    },
    CardsConstants.CardSpriteFrame.FACE_RANDOM: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Random Pair', 'When matched, they will randomize its face'],
            TutorialDictKeys.WIKI_TITLE: 'Random Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['When matched, they will randomize its face'],
    },
    CardsConstants.CardSpriteFrame.FACE_SHUFFLE: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Shuffle Card', 'Be aware, they will shuffle all cards'],
            TutorialDictKeys.WIKI_TITLE: 'Shuffle Card',
            TutorialDictKeys.WIKI_MESSAGES: ['When flipped, they will shuffle all cards', 'After shuffling all cards, it disappears'],
    },
    CardsConstants.CardSpriteFrame.FACE_BOMB: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Bomb Pair', 'The fuse was lit, match it before it explodes', 'Exploding reduce scored points', 'Match a pair earn extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Bomb Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['Match it before it explodes', 'Exploding reduce scored points', 'After exploding, it disappears', 'Match a pair earn extra points'],
    },
    CardsConstants.CardSpriteFrame.FACE_LOCK: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Lock Pair', 'When flipped, some cards will be locked', 'To unlock, match the lock pair'],
            TutorialDictKeys.WIKI_TITLE: 'Lock Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['When flipped, some cards will be locked', 'To unlock, match the lock pair'],
    },
    CardsConstants.CardSpriteFrame.FACE_THIEF: {
            TutorialDictKeys.POP_UP_TITLE: 'Card Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Thief Pair', 'Be alert, when flipped it steals all revealed pairs', 'Match it to send the thief to jail'],
            TutorialDictKeys.WIKI_TITLE: 'Thief Pair',
            TutorialDictKeys.WIKI_MESSAGES: ['When flipped, it steals all revealed pairs', 'Match it to send the thief to jail'],
    },
}


const ComboTutorials = {
    PointsCalculator.Combos.EVENS_AND_ODDS_SEQUENCES: {
            TutorialDictKeys.POP_UP_TITLE: 'Combo Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match consecutive even or odd pairs for extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Combo\nEvens or Odds',
            TutorialDictKeys.WIKI_MESSAGES: ['Match consecutive even or odd pairs for extra points'],
    },
    PointsCalculator.Combos.SAME_SUIT_SEQUENCES: {
            TutorialDictKeys.POP_UP_TITLE: 'Combo Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match consecutive pairs of the same suit for extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Combo\nSame Suit',
            TutorialDictKeys.WIKI_MESSAGES: ['Match consecutive pairs of the same suit for extra points'],
    },
    PointsCalculator.Combos.SUM_TEN: {
            TutorialDictKeys.POP_UP_TITLE: 'Combo Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match numerical pairs that add up to more than ten for extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Combo\nSum Ten',
            TutorialDictKeys.WIKI_MESSAGES: ['Match numerical pairs that add up to more than ten for extra points'],
    },
    PointsCalculator.Combos.NUMBER_SEQUENCES: {
            TutorialDictKeys.POP_UP_TITLE: 'Combo Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match consecutive pairs with sequential numbers to earn extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Combo\nNumber Sequence',
            TutorialDictKeys.WIKI_MESSAGES: ['Match consecutive pairs with sequential numbers to earn extra points'],
    },
    PointsCalculator.Combos.ROYAL_FAMILY_MEMBERS: {
            TutorialDictKeys.POP_UP_TITLE: 'Combo Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match consecutive pairs with different members of the royal family to earn extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Combo\nRoyal Family Members',
            TutorialDictKeys.WIKI_MESSAGES: ['Match consecutive pairs with different members of the royal family to earn extra points'],
    },
    PointsCalculator.Combos.SAME_NUMBER_PAIRS: {
            TutorialDictKeys.POP_UP_TITLE: 'Combo Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match consecutive pairs with the same face to earn extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Combo\nSame Face Pairs',
            TutorialDictKeys.WIKI_MESSAGES: ['Match consecutive pairs with the same face to earn extra points'],
    },
    PointsCalculator.Combos.BY_NUMBER_OF_PAIRS: {
            TutorialDictKeys.POP_UP_TITLE: 'Combo Tutorial',
            TutorialDictKeys.POP_UP_MESSAGES: ['Match pairs consecutively for extra points'],
            TutorialDictKeys.WIKI_TITLE: 'Combo\nMultiple Matches',
            TutorialDictKeys.WIKI_MESSAGES: ['Match pairs consecutively for extra points'],
    },
}

const MAP_TUTORIALS_BY_TYPE = {
    TutorialTypes.GAME_MODE: GameModesTutorials,
    TutorialTypes.CARDS: CardsTutorials,
    TutorialTypes.COMBO: ComboTutorials,
}