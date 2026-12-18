import Foundation

struct Expense {
    var price: Double
    var category: Category
    var name: String
}

enum Category: String {
    case food, rent, subscriptions, fees, shopping, misc
}

var expenses: [Expense] = [
    Expense(price: 25000, category: .food, name: "Nasi Goreng"),
    Expense(price: 22000, category: .food, name: "Permen"),
    Expense(price: 21000, category: .food, name: "Ikan Goreng"),
    Expense(price: 1000, category: .food, name: "Cokelat"),
    Expense(price: 45000, category: .food, name: "Pizza"),
    Expense(price: 25000, category: .rent, name: "Kos"),
    Expense(price: 25000, category: .subscriptions, name: "Netflix")
]

func addExpense(inputSplitted: [String]) {
    guard inputSplitted.count > 1 else {
        print("please input the price, category, and name!")
        return
    }
    
    if let price = Double(inputSplitted[1]) {
        if let category = Category(rawValue: String(inputSplitted[2])) {
            
            let name = inputSplitted.dropFirst(3).joined(separator: " ").capitalized
            
            let newExpense = Expense(price: price, category: category, name: name)
            
            expenses.append(newExpense)
            
            print("added new expense!")
        } else {
            print("please input a valid category!")
        }
    } else {
        print("please input a valid amount!")
    }
}
 
func calculateTotal() {
    var totals: [Category: Double] = [:]
    
    for expense in expenses {
        totals[expense.category, default: 0] += expense.price
    }
    
    for (category, total) in totals {
        print("\(category): Rp \(total)")
    }
    
    print("Grand Total: Rp \(totals.values.reduce(0, +))")
}

func listExpenses(inputSplitted: [String]) {
    if inputSplitted.count > 1 {
        if let filteredCategory = Category(rawValue: String(inputSplitted[1])) {
            for expense in expenses {
                if filteredCategory == expense.category {
                    print("\(expense.name) | Rp \(expense.price) | \(expense.category)")
                }
            }
        } else {
            print("invalid category!")
        }
        
    } else {
        for expense in expenses {
            print("\(expense.name) | Rp \(expense.price) | \(expense.category)")
        }
    }
}

func deleteExpense(inputSplitted: [String]) {
    guard inputSplitted.count > 1 else {
        print("please input the index to delete!")
        return
    }
    
    if let index = Int(inputSplitted[1]) {
        if expenses.count > index {
            expenses.remove(at: index)
            print("removed expense successfully!")
        } else {
            print("index unavailable!")
        }
    } else {
        print("invalid index!")
    }
}

print("[add | list | total | delete | quit]")

while let input = readLine() {
    let inputSplitted = input.split(separator: " ").map(String.init)
    
    guard let command = inputSplitted.first else {
        print("invalid command!")
        break
    }
    
    switch command {
    case "add":
        addExpense(inputSplitted: inputSplitted)
        break
    case "list":
        listExpenses(inputSplitted: inputSplitted)
        break
    case "total":
        calculateTotal()
        break
    case "delete":
        deleteExpense(inputSplitted: inputSplitted)
        break
    case "quit":
        print("program ended.")
        exit(0)
    default:
        print("invalid command!")
        break
    }
}
