//
//  main.swift
//  0706012410021_Week2_UCWalk
//
//  Created by student on 19/02/26.
//

import Foundation

struct MenuItem {
    let name: String
    let price: Int
}

struct Cafeteria {
    let name: String
    let menu: [MenuItem]
}

struct CartItem {
    let cafeteriaName: String
    let item: MenuItem
    var quantity: Int
}

let allCafeterias = [
    Cafeteria(name: "Tuku-tuku", menu:
            [MenuItem(name: "Tahu isi", price: 5000),
            (MenuItem(name: "Nasi Kuning", price: 4000)),
            (MenuItem(name: "Nasi Campur", price: 3000)),
            (MenuItem(name: "Air Mineral", price: 2000))]),
    Cafeteria(name: "Gotri", menu:
            [MenuItem(name: "Tinorangsak", price: 30000),
            (MenuItem(name: "Berenebon", price: 20000)),
            (MenuItem(name: "Nike", price: 5000)),
            (MenuItem(name: "Saraba", price: 5000))]),
    Cafeteria(name: "Madam Lie", menu:
            [MenuItem(name: "Bebek Penyet", price: 10000),
            (MenuItem(name: "Nasi Goreng", price: 15000)),
            (MenuItem(name: "Ayam Penyet", price: 12000)),
            (MenuItem(name: "Mie Goreng", price: 18000))]),
    Cafeteria(name: "Kopte", menu:
            [MenuItem(name: "Kopi Tarik", price: 1000),
            (MenuItem(name: "Matcha latte", price: 1500)),
            (MenuItem(name: "Capuccino", price: 1200)),
            (MenuItem(name: "Afogado", price: 1800))])
]

var cart: [CartItem] = []
var isRunning = true

while isRunning {
    print("Welcome to UC-Walk Cafeteria")
    print("Please choose cafeteria:")

    for (index, cafe) in allCafeterias.enumerated() {
        print("[\(index + 1)] \(cafe.name)")
    }

    print("-")
    print("[S]hopping Cart")
    print("[Q]uit")
    print("Your Cafeteria Choice?", terminator: " ")
    
    if let input = readLine()?.uppercased() {
        switch input {
        case "Q":
            isRunning = false
            print("Thank You")
        case "S":
            showCart()
        case "1", "2", "3", "4":
            if let index = Int(input) {
                allCafe(cafe: allCafeterias[index - 1])
            }
        default:
            continue
        }
    }
}

func allCafe(cafe: Cafeteria) {
    var inCafe = true

    while inCafe {
        print("\nHi, welcome back to \(cafe.name)!")
        print("What would you like to order?")

        for (index, item) in cafe.menu.enumerated() {
            print("\(index + 1) \(item.name)")
        }

        print("-")
        print("[B]ack to Main Menu")
        print("Your menu choice?", terminator: " ")

        if let input = readLine(), let choice = Int(input) {
            if choice == 0 {
                inCafe = false
            } else if choice > 0 && choice <= cafe.menu.count {
                let selected = cafe.menu[choice - 1]
                print("\(selected.name) @ \(selected.price)")

                var ordering = true
                while ordering {
                    print("How many \(selected.name.lowercased()) do you want to buy?", terminator: " ")
                    if let qInput = readLine(), let qty = Int(qInput), qty > 0 {
                        cart.append(CartItem(cafeteriaName: cafe.name, item: selected, quantity: qty))
                        print("Thank you for ordering.")
                        ordering = false
                    }
                }
            }
        } else if let input = readLine(), input.uppercased() == "B" {
            inCafe = false
        }
    }
}

func showCart() {
    if cart.isEmpty {
        print("Your cart is empty.")
    } else {
        var grouped: [String: [CartItem]] = [:]
        for cartItem in cart {
            grouped[cartItem.cafeteriaName, default: []].append(cartItem)
        }
        for (cafeName, items) in grouped {
            print("Your order from \(cafeName):")
            for cartItem in items {
                print("- \(cartItem.item.name) x\(cartItem.quantity)")
            }
        }
    }

    print("Press [B] to go back")
    print("Press [P] to pay / checkout")
    print("Your choice?", terminator: " ")

    var inCart = true
    while inCart {
        if let input = readLine()?.uppercased() {
            switch input {
            case "B":
                inCart = false
            case "P":
                if cart.isEmpty {
                    print("Your cart is empty.")
                    inCart = false
                } else {
                    inCart = false
                    showPayment()
                }
            default:
                print("Press [B] to go back")
                print("Press [P] to pay / checkout")
                print("Your choice?", terminator: " ")
            }
        }
    }
}

func showPayment() {
    let total = cart.reduce(0) { $0 + ($1.item.price * $1.quantity) }
    print("Your total order: \(total)")

    var paid = false
    while !paid {
        print("Enter the amount of your money:", terminator: " ")
        if let input = readLine(), let amount = Int(input) {
            if amount <= 0 {
                print("Payment can't be zero.")
            } else if amount < total {
                print("Please enter a valid amount.")
            } else {
                let change = amount - total
                print("Your total order: \(total)")
                print("You pay: \(amount) Change: \(change)")
                print("\nEnjoy your meals!")
                cart.removeAll()
                paid = true
                print("Press [return] to go back to main screen:", terminator: " ")
                _ = readLine()
            }
        } else {
            print("Please enter a valid amount.")
        }
    }
}
