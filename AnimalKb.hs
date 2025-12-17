module Main where

-- This shows what kind of animal it is
data Classification = Mammal | Bird | Reptile | Fish | Amphibian | Insect
  deriving (Show, Eq)

-- This shows where the animal lives
data Habitat = Forest | Desert | Ocean | River | Grassland | Arctic | Mountain
  deriving (Show, Eq)

-- This shows what the animal eats
data Diet = Herbivore | Carnivore | Omnivore
  deriving (Show, Eq)

-- This shows how two animals are related
data RelationType = PredatorPrey | Mutualistic | Competitor
  deriving (Show, Eq)

-- This connects two animals with their relationship
type Relationship = (String, String, RelationType)

-- List of animals and what type they are
animalClassifications :: [(String, Classification)]
animalClassifications =
  [ ("lion", Mammal)
  , ("zebra", Mammal)
  , ("elephant", Mammal)
  , ("wolf", Mammal)
  , ("rabbit", Mammal)
  , ("eagle", Bird)
  , ("snake", Reptile)
  , ("frog", Amphibian)
  , ("shark", Fish)
  , ("clownfish", Fish)
  , ("bee", Insect)
  ]

-- List of animals and where they live
animalHabitats :: [(String, Habitat)]
animalHabitats =
  [ ("lion", Grassland)
  , ("zebra", Grassland)
  , ("elephant", Forest)
  , ("wolf", Forest)
  , ("rabbit", Forest)
  , ("eagle", Mountain)
  , ("snake", Desert)
  , ("frog", River)
  , ("shark", Ocean)
  , ("clownfish", Ocean)
  , ("bee", Grassland)
  ]

-- List of animals and what they eat
animalDiets :: [(String, Diet)]
animalDiets =
  [ ("lion", Carnivore)
  , ("zebra", Herbivore)
  , ("elephant", Herbivore)
  , ("wolf", Carnivore)
  , ("rabbit", Herbivore)
  , ("eagle", Carnivore)
  , ("snake", Carnivore)
  , ("frog", Carnivore)
  , ("shark", Carnivore)
  , ("clownfish", Omnivore)
  , ("bee", Herbivore)
  ]

-- List of how animals are related to each other
relationships :: [Relationship]
relationships =
  [ ("lion", "zebra", PredatorPrey)
  , ("wolf", "rabbit", PredatorPrey)
  , ("eagle", "snake", PredatorPrey)
  , ("snake", "frog", PredatorPrey)
  , ("shark", "clownfish", PredatorPrey)
  , ("bee", "clownfish", Mutualistic)
  , ("lion", "wolf", Competitor)
  ]

-- This finds all animals of a specific type (like all mammals)
animalsByClassification :: Classification -> [String]
animalsByClassification c =
  [ a | (a,x) <- animalClassifications, x == c ]

-- This finds all animals that live in a specific place
animalsByHabitat :: Habitat -> [String]
animalsByHabitat h =
  [ a | (a,x) <- animalHabitats, x == h ]

-- This finds all animals that eat the same kind of food
animalsByDiet :: Diet -> [String]
animalsByDiet d =
  [ a | (a,x) <- animalDiets, x == d ]

-- This checks if two animals have a relationship
relationshipBetween :: String -> String -> [RelationType]
relationshipBetween a b =
  [ r | (x,y,r) <- relationships
      , (x == a && y == b)
     || ((r == Mutualistic || r == Competitor) && x == b && y == a)
  ]

-- This runs the program and shows example results
main :: IO ()
main = do
  print (animalsByClassification Mammal)
  print (animalsByHabitat Ocean)
  print (animalsByDiet Herbivore)
  print (relationshipBetween "lion" "zebra")
  print (relationshipBetween "lion" "wolf")
