import Foundation

enum Category {
    case food, rent, subscriptions
}

struct Expense {
    let name: String?;
    let amount: Double?;
    let category: Category?;
}

var expenses: [Expense] = []

var input: String? = ""

while input != "exit" {
    input = readLine()
    let inputSplitted = input?.split(separator: " ", maxSplits: 3)
    let command = inputSplitted?[0]
    
    switch command {
    case "add":
        let name = inputSplitted?[3] ?? ""
        let amount: Double? = Double(inputSplitted?[1] ?? "")
        let categoryInput = inputSplitted?[2] ?? ""
        var category = ""
        
        let newExpense = Expense(name: String(name), amount: amount, category: category)
        
    default:
        print("invalid command")
    }
}

print("Bye :)")

func calculateTotals() {
    
}
