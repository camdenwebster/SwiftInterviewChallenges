//
//  main.swift
//  InterviewChallenges
//
//  Created by Camden Webster on 8/8/25.
//

import Foundation

// MARK: - Practice Challenges
// Practice Challenge 1: Sum an array of numbers

func sum<T: Numeric>(_ numbers: [T]) -> T{
    return numbers.reduce(0, +)
}

let ints = [1, 2, 3]
let doubles = [1.0, 2.0, 3.0]
let floats = [1.0, 2.0, 3.0]

assert(sum(ints) == 6)
assert(sum(doubles) == 6)
assert(sum(floats) == 6)


// Practice challenge 2: Count the characters

func count(letter: Character, in input: String) -> Int {
    input.reduce(0) {
        $1 == letter ? $0 + 1 : $0
    }
}

assert(count(letter: "a", in: "The rain in Spain") == 2)
assert(count(letter: "i", in: "Mississippi") == 4)
assert(count(letter: "i", in: "Hacking with Swift") == 3)


// Practice challenge 3: Sort a string array by length

func sortByLength(_ strings: [String]) -> [String] {
    strings.sorted { $0.count > $1.count }
}


assert(sortByLength(["a", "abc", "ab"]) == ["abc", "ab", "a"])
assert(sortByLength(["paul", "taylor", "adele"]) == ["taylor", "adele", "paul"])
assert(sortByLength([]) == [])


// Practice challenge 4: Do two strings contain the same characters?

func areCharactersIdentical(in firstString: String, and secondString: String) -> Bool {
    return firstString.sorted() == secondString.sorted()
}

assert(areCharactersIdentical(in: "abca", and: "abca"))
assert(areCharactersIdentical(in: "abc", and: "cba"))
assert(areCharactersIdentical(in: "a1 b2", and: "b1 a2"))

assert(areCharactersIdentical(in: "abc", and: "abca") == false)
assert(areCharactersIdentical(in: "abc", and: "abca") == false)
assert(areCharactersIdentical(in: "abc", and: "Abc") == false)


// Practice challenge 5: Find n smallest

extension Collection where Iterator.Element: Comparable {
    func smallest(_ n: Int) -> [Iterator.Element] {
        Array(self.sorted().prefix(n))
    }
}

assert([1, 2, 3, 4].smallest(3) == [1, 2, 3])
assert(["q", "f", "k"].smallest(3) == ["f", "k", "q"])
assert([256, 16].smallest(3) == [16, 256])
assert([String]().smallest(3) == [])


// Practice challenge 6: Traversing the tree

class Node<Value> {
    var value: Value
    var left: Node?
    var right: Node?
    
    init(_ value: Value) {
        self.value = value
    }
    
    func traverse(_ body: (Node<Value>) -> Void) {
        left?.traverse(body)
        body(self)
        right?.traverse(body)
    }
}

let two = Node(2)
two.left = Node(1)
two.right = Node(3)

var values = [Int]()
two.traverse { values.append($0.value) }; assert(values == [1, 2, 3])

var sum = 0
two.traverse { sum += $0.value }
assert(sum == 6)


// MARK: - Fun Challenges
// Fizz Buzz

func fizzBuzz(_ input: Int) -> String {
    switch (input.isMultiple(of: 3), input.isMultiple(of: 5)) {
        case(true, false): "Fizz"
        case(false, true): "Buzz"
        case(true, true): "Fizz Buzz"
        case(false, false): String(input)
    }
}

assert(fizzBuzz(1) == "1")
assert(fizzBuzz(2) == "2")
assert(fizzBuzz(3) == "Fizz")
assert(fizzBuzz(4) == "4")
assert(fizzBuzz(5) == "Buzz")
assert(fizzBuzz(15) == "Fizz Buzz")


// Are the letters unique?
func lettersAreUnique(in input: String) -> Bool {
    Set(input).count == input.count
}

assert(lettersAreUnique(in: "No duplicates"))
assert(lettersAreUnique(in: "abcdefghijklmnopqrstuvwxyz"))
assert(lettersAreUnique(in: "AaBbCc"))
assert(lettersAreUnique(in: "Hello, world") == false)


// Are the letter occurrences unique?
func uniqueOccurrences(in string: String) -> Bool {
    var occurrences = [Character: Int]()
    for letter in string {
        occurrences[letter, default: 0] += 1
    }
    
    return occurrences.values.count == Set(occurrences.values).count
}

assert(uniqueOccurrences(in: "ABBCCCDDDD"))
assert(uniqueOccurrences(in: "AABACCCABD"))
assert(uniqueOccurrences(in: "HELLO") == false)
assert(uniqueOccurrences(in: "HeLlO") == false)

// Needles in a haystack
func count(needles: String, in haystack: String) -> Int {
    haystack.count(where: Set(needles).contains)
}

assert(count(needles: "Aa", in: "ABACA") == 3)
assert(count(needles: "abc", in: "abcabc") == 6)
assert(count(needles: "a", in: "AAA") == 0)


// Is a string a palindrome?
func isPalindrome(string: String) -> Bool {
    let lowercased = string.lowercased()
    return lowercased == String(lowercased.reversed())
}

assert(isPalindrome(string: "rotator"))
assert(isPalindrome(string: "Rats live on no evil star"))
assert(isPalindrome(string: "Never odd or even") == false)
assert(isPalindrome(string: "Hello, world") == false)

// Removing duplicate letters
func removeDuplicateCharacters(in string: String) -> String {
    var used = [Character]()
    
    for letter in string {
        if used.contains(letter) == false {
            used.append(letter)
        }
    }
    
    return String(used)
}

assert(removeDuplicateCharacters(in: "wombat") == "wombat")
assert(removeDuplicateCharacters(in: "hello") == "helo")
assert(removeDuplicateCharacters(in: "Mississippi") == "Misp")

