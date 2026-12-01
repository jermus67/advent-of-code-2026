Class {
	#name : 'InventoryListTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day1-tests',
	#package : 'AdventOfCode2026',
	#tag : 'day1-tests'
}

{ #category : 'tests' }
InventoryListTest >> testInventoryListCountData [

	| list count |
	
	list := InventoryList
		readFromStream:
			'/home/jeroen/Projects/jermus67/advent-of-code-2026/input/input-day1-1.txt' asFileReference readStream.

	count := list getTopThree inject: 1 into: [ :result :each | result * each id ].

	self assert: count equals: 208811148.
]

{ #category : 'tests' }
InventoryListTest >> testInventoryListCountExample [

	| list count |
	
	list := InventoryList
		readFromStream:
			'/home/jeroen/Projects/jermus67/advent-of-code-2026/input/example-day1-1.txt' asFileReference readStream.

	count := list getTopThree inject: 1 into: [ :sum :each | sum * each id ].
	
	self assert: count equals: 186276.
]
