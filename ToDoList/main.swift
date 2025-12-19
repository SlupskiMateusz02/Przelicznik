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
    if let km = Double(wczytajDane()), km > 0
    {
        let mile = km * 0.6214
        let wynik = String(format: "%.2f", mile)
        print ("\(km) Km to: \(wynik) Mil. \n")
    }else
    {
        print("Podano niepoprawne dane.")
    }
    
    // przelicznik stopni
case 2:
    print("Podaj ilośc stopni do przeliczenia: ", terminator:  "")
    if let celsjusz = Double(wczytajDane()), celsjusz > 0
    {
        let Fahrenheit = celsjusz * 1.8 + 32
        let wynik  = String(format: "%.2f", Fahrenheit)
        
        print("\(celsjusz) stopni celsujesza to \(wynik) stopni fahrenheita. \n")
    }else
    {
        print("Podano niepoprawne dane.")
    }
    
    // przelicznik walut
case 3:
    print("Podaj ile PLN chcesz zamienić na Dolary:  ", terminator: "")
    
    if let zloty = Double(wczytajDane()), zloty > 0
    {
        let dolar = zloty * 0.28
        let wynik = String(format: "%.2f", dolar)
        
        print("\(zloty) złoty to \(wynik) dolarów. \n")
    }else
    {
        print("Podano niepoprawne dane.")
    }
    
    // wyjście z programu
case 4:
    print("Kończę działanie programu.")
    break
    
    // walidacja
default:
    print("Podano błędne dane")
}
