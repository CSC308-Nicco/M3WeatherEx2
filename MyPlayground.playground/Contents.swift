import UIKit

func name(a: Int, b: Int) -> Int
{
    return a + b
}

class ViewController: UIViewController
{
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    func name(a: Int, b: Int) -> Int
    {
        return a + b
    }
}

func generateRandomNumber() -> Int
{
    return Int.random(in: 1 ... 100)
}

generateRandomNumber()

let name: String? = "John"

let display1 = name!
print(display1)

if let display2 = name
{
    print(display2)
}
else
{
    print("Guest")
}

let display3 = name ?? "Guest"
