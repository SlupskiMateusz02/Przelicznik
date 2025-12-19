import Foundation

// funkcja do pobierania danych

func wczytajDane() -> String
{
    if let input = readLine(), !input.isEmpty
    {
        return input
    }else
    {
        print("Proszę podać poprawne dane!")
        return wczytajDane()
    }
}


// Menu

print("1. Km na Mile.")
print("2. Celsjuesz na Fahrenheit.")
print("3. Złotówki na Dolary")
print("4. Wyjście. \n")

print("Co chcesz przeliczyć: ", terminator: "")


// Pobranie wyboru od użytkownika
let choice = Int(wczytajDane())


// instrukcja switch case

switch choice
{
    // przelicznik kilometrów na mile
case 1:
    print("Podaj liczbe Km: ", terminator: "")
    if let km = Double(wczytajDane())
    {
        let mile = km * 0.6214
        let wynik = String(format: "%.2f", mile)
        print ("\(km) Km to: \(wynik) Mil.")
    }
    
    // przelicznik stopni
case 2:
    print("Podaj ilośc stopni do przeliczenia: ", terminator:  "")
    if let celsjusz = Double(wczytajDane())
    {
        let Fahrenheit = celsjusz * 1.8 + 32
    }
    
default:
    ("Zamkyma program")
}
