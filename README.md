# Animal Knowledge Base (Haskell)

## Description
This project is a simple animal knowledge base written in Haskell.  
It stores information about animals, including their classification, habitat, diet, and relationships.  
The program allows querying this information using GHCI.

---

## Files
- `AnimalKB.hs` – contains the Haskell source code
- `README.md` – instructions for running the program

---

## How the code was written
- The code was written using **Visual Studio Code (VS Code)**.
- The Haskell file was saved as `AnimalKB.hs` inside a project folder.

---

## How to run the program using GHCI (Mac)

1. Open **Terminal**
2. Navigate to the project folder:
   ```bash
   cd ~/Desktop/HaskellProject

3. load the file in GHCI
        ghci AnimalKB.hs
4. Run the application: 
    use main function to run the whole apllication or you can use the following queries to text the functionality of the application

    animalsByClassification Mammal
    animalsByHabitat Ocean
    animalsByDiet Herbivore
    relationshipBetween "lion" "zebra"
    relationshipBetween "lion" "wolf"
    