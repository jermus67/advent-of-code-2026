Class {
	#name : 'ForestTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day3-tests',
	#package : 'AdventOfCode2026',
	#tag : 'day3-tests'
}

{ #category : 'accessing' }
ForestTest class >> defaultTimeLimit [
	^ 5 minutes 
]

{ #category : 'tests' }
ForestTest >> testCountRotatedSquares [

	| forest |
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-1.txt' asFileReference readStream.
	self assert: forest countRotatedSquares equals: 1.
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-11.txt' asFileReference readStream.	
	self assert: forest countRotatedSquares equals: 1.
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-14.txt' asFileReference readStream.	
	self assert: forest countRotatedSquares equals: 6.

	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-15.txt' asFileReference readStream.	
	self assert: forest countRotatedSquares equals: 6.

	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-16.txt' asFileReference readStream.	
	self assert: forest countRotatedSquares equals: 5.

	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-17.txt' asFileReference readStream.	
	self assert: forest countRotatedSquares equals: 196.
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/data.txt' asFileReference readStream.	
	self assert: forest countRotatedSquares equals: 1115.

]

{ #category : 'tests' }
ForestTest >> testCountRotatedSquaresFromPoint [

	| forest |
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-11.txt' asFileReference readStream.
	
	self assert: (forest countRotatedSquaresFrom: 1@2) equals: 1.

	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-1.txt' asFileReference readStream.
	
	self assert: (forest countRotatedSquaresFrom: 1@1) equals: 1.
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-12.txt' asFileReference readStream.
	
	self assert: (forest countRotatedSquaresFrom: 1@3) equals: 1.

	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-13.txt' asFileReference readStream.
	
	self assert: (forest countRotatedSquaresFrom: 1@5) equals: 1.

	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-14.txt' asFileReference readStream.
	
	self assert: (forest countRotatedSquaresFrom: 1@1) equals: 2.
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-15.txt' asFileReference readStream.
	
	self assert: (forest countRotatedSquaresFrom: 1@3) equals: 2.

]

{ #category : 'tests' }
ForestTest >> testCountSquares [

	| forest |
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-1.txt' asFileReference readStream.
		
	self assert: forest countSquares equals: 1.
	
	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-2.txt' asFileReference readStream.
	
	self assert: forest countSquares equals: 1.
	
	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-3.txt' asFileReference readStream.
	
	self assert: forest countSquares equals: 1.
	
	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-4.txt' asFileReference readStream.
	
	self assert: forest countSquares equals: 1.

	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-5.txt' asFileReference readStream.
	
	self assert: forest countSquares equals: 2.

	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-9.txt' asFileReference readStream.
	
	self assert: forest countSquares equals: 5.

	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-10.txt' asFileReference readStream.
	
	self assert: forest countSquares equals: 30.

	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/data.txt' asFileReference readStream.
	
	self assert: forest countSquares equals: 290.

]

{ #category : 'tests' }
ForestTest >> testCountSquaresFromPoint [

	| forest |
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-1.txt' asFileReference readStream.
		
	self assert: (forest countSquaresFrom: 1@1) equals: 1.
	
	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-2.txt' asFileReference readStream.
	
	self assert: (forest countSquaresFrom: 1@1) equals: 0.
	self assert: (forest countSquaresFrom: 1@2) equals: 1.
	
	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-3.txt' asFileReference readStream.
	
	self assert: (forest countSquaresFrom: 1@1) equals: 0.
	self assert: (forest countSquaresFrom: 3@2) equals: 1.
	
	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-4.txt' asFileReference readStream.
	
	self assert: (forest countSquaresFrom: 1@1) equals: 0.
	self assert: (forest countSquaresFrom: 2@2) equals: 1.

	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-9.txt' asFileReference readStream.
	
	self assert: (forest countSquaresFrom: 1@1) equals: 2.


]

{ #category : 'tests' }
ForestTest >> testInitialize [

	| forest |
	
	forest := Forest new.
	
	self assert: forest rows equals: 0.
	self assert: forest columns equals: 0.
]

{ #category : 'tests' }
ForestTest >> testIsRotatedSquare [

	| forest |
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-11.txt' asFileReference readStream.
		
	self assert: [forest isRotatedSquare: { 1@2 .  2@5 . 5@4 . 4@1 } ].
]

{ #category : 'tests' }
ForestTest >> testIsSquare [

	| forest |
	
	forest := Forest readFromStream: 
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-1.txt' asFileReference readStream.
		
	self assert: [forest isSquare: (1@1 corner: 5@5) ].
]

{ #category : 'tests' }
ForestTest >> testReadForest [

	| forest |
	
	forest := Forest readFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/3/example-1.txt' asFileReference readStream.
		
	self assert: forest rows equals: 5.
	self assert: forest columns equals: 5.
]
