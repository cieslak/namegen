import Foundation
import ArgumentParser

@main
struct NameGen: ParsableCommand {
    
    struct NameFragment: ExpressibleByArrayLiteral {
        let text: String
        let flag: Int
        init(arrayLiteral: Any...) {
            if arrayLiteral.count != 2 {
                text = ""
                flag = 0
            } else {
                text = arrayLiteral[0] as? String ?? ""
                flag = arrayLiteral[1] as? Int ?? 0
            }
        }
    }
    
    @Option(name: [.long, .short], help: "Number of names to generate.")
    var number: Int = 20
    
    @Option(name: [.long, .customLong("min")], help: "Minimum number of syllables.")
    var minimumSyllables: Int = 3
    
    @Option(name: [.long, .customLong("max")], help: "Maximum number of syllables.")
    var maximumSyllables: Int = 5
    
    mutating func validate() throws {
        guard minimumSyllables > 0 else {
            throw ValidationError("Minimum syllables must be greater than zero.")
        }
        guard maximumSyllables > minimumSyllables else {
            throw ValidationError("Maximum syllables must be more than minimum syllables.")
        }
        guard number > 0 else {
            throw ValidationError("Must generate at least one name.")
        }
    }
    
    mutating func run() throws {
        let vowels: [NameFragment] = [["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["a", 7], ["e", 7], ["i", 7], ["o", 7], ["u", 7],
        ["ae", 7], ["ai", 7], ["ao", 7], ["au", 7], ["aa", 7],
        ["ea", 7], ["eo", 7], ["eu", 7], ["ee", 7],
        ["ia", 7], ["io", 7], ["iu", 7], ["ii", 7],
        ["oa", 7], ["oe", 7], ["oi", 7], ["ou", 7], ["oo", 7],
        ["eau", 7],
        ["'", 4],
        ["y", 7]]
        
        let consonants: [NameFragment] = [["b", 7],  ["c", 7],  ["d", 7],  ["f", 7],  ["g", 7],  ["h", 7],
        ["j", 7],  ["k", 7],  ["l", 7],  ["m", 7],  ["n", 7],  ["p", 7],
        ["qu", 6],  ["r", 7], ["s", 7],  ["t", 7],  ["v", 7],  ["w", 7],
        ["x", 7],  ["y", 7],  ["z", 7],
        // Blends, sorted by second character:
        ["sc", 7],
        ["ch", 7],  ["gh", 7],  ["ph", 7], ["sh", 7],  ["th", 7], ["wh", 6],
        ["ck", 5],  ["nk", 5],  ["rk", 5], ["sk", 7],  ["wk", 0],
        ["cl", 6],  ["fl", 6],  ["gl", 6], ["kl", 6],  ["ll", 6], ["pl", 6], ["sl", 6],
        ["br", 6],  ["cr", 6],  ["dr", 6],  ["fr", 6],  ["gr", 6],  ["kr", 6],
        ["pr", 6],  ["sr", 6],  ["tr", 6],
        ["ss", 5],
        ["st", 7],  ["str", 6],
        // Repeat some entries to make them more common.
        ["b", 7],  ["c", 7],  ["d", 7],  ["f", 7],  ["g", 7],  ["h", 7],
        ["j", 7],  ["k", 7],  ["l", 7],  ["m", 7],  ["n", 7],  ["p", 7],
        ["r", 7], ["s", 7],  ["t", 7],  ["v", 7],  ["w", 7],
        ["b", 7],  ["c", 7],  ["d", 7],  ["f", 7],  ["g", 7],  ["h", 7],
        ["j", 7],  ["k", 7],  ["l", 7],  ["m", 7],  ["n", 7],  ["p", 7],
        ["r", 7], ["s", 7],  ["t", 7],  ["v", 7],  ["w", 7],
        ["br", 6],  ["dr", 6],  ["fr", 6],  ["gr", 6],  ["kr", 6]]
        
        for _ in 0..<number {
            var name = ""
            var data: NameFragment
            let length = Int.random(in: minimumSyllables...maximumSyllables)
            var isVowel = Bool.random()
            for i in 1...length {
                repeat {
                    if isVowel {
                        data = vowels[Int.random(in: 0..<vowels.count)]
                    } else {
                        data = consonants[Int.random(in: 0..<consonants.count)]
                    }
                    if i == 1 {
                        if data.flag & 2 != 0 { break }
                    } else if i == length {
                        if data.flag & 1 != 0 { break }
                    } else {
                        if data.flag & 4 != 0 { break }
                    }
                } while true
                name.append(data.text)
                isVowel.toggle()
            }
            print(name.capitalized)
        }
    }
}


