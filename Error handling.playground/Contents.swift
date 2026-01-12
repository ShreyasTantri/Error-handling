import UIKit

enum LoginError: Error {
    case invalidEmail
    case weakPassword
    case wrongPassword
    case noNetwork
}

func login(email: String, password: String) throws {
    guard email.contains("@") else {
        throw LoginError.invalidEmail
    }
    
    guard password.count >= 5 else {
        throw LoginError.weakPassword
    }
    
    guard password == "password" else {
        throw LoginError.wrongPassword
    }
    print("Login Success Method from inside")
}

do {
    try login(email: "abc@", password: "password")
    print("Login Success")
} catch LoginError.invalidEmail {
    print("Invalid Email")
} catch LoginError.weakPassword {
    print("Weak Password")
} catch LoginError.wrongPassword {
    print("Wrong Password")
} catch {
    print("Unknown Error")
}

try? login(email: "abc", password: "password")

// Generics + Error handling
enum Result<Success, Failure: Error> {
    case success(Success)
    case failure(Failure)
}

enum InformationError: Error, CustomStringConvertible {
    case notIntrested
    case overloadedInfo
    
    var description: String {
        switch self {
        case .notIntrested:
            "Not Intrested"
        case .overloadedInfo:
            "Info Overloaded"
        }
    }
}

enum APIResponseEnum {
    case apiResponse(response: Data)
    case apiError(error: Error)
}

enum Weekday: String {
    case sunday, monday, tuesday, wednesday, thursday, friday, saturday
}


func printWeekday(_ weekDay: Weekday) {
    print(weekDay.rawValue)
}

printWeekday(.sunday)


struct Information {
    let topic: String
    let intrestRank: Int
    let isReallyIntrested: Bool
}

func getInformation(request: String) -> Result<Information, InformationError> {
    if request.isEmpty {
        return .failure(.notIntrested)
    }
    let information = Information(topic: request, intrestRank: 5, isReallyIntrested: false)
    return .success(information)
}

let informationResult = getInformation(request: "")

switch informationResult {
case .success(let intrest):
    print(intrest.topic)
case .failure(let error):
    print(error.description)
}
