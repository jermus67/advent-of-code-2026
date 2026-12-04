Class {
	#name : 'Forest',
	#superclass : 'AdventOfCodeBase',
	#instVars : [
		'rows',
		'columns',
		'trees'
	],
	#category : 'AdventOfCode2026-day3',
	#package : 'AdventOfCode2026',
	#tag : 'day3'
}

{ #category : 'accessing' }
Forest >> columns [

	^ columns
]

{ #category : 'querying' }
Forest >> countRotatedSquares [

	| count |
	
	count := 0.
	
	1 to: (rows - 1) do: [ :row |
		1 to: (columns - 1) do: [ :column |
			count := count + (self countRotatedSquaresFrom: row@column).
			].
		].
	
	^ count
]

{ #category : 'querying' }
Forest >> countRotatedSquaresFrom: point [

	| squares |
	
	squares := 0.
	
	point y + 1 to: columns do: [ :newY |
		point x to: rows do: [ :newX |
			| deltaX deltaY topRight topLeft bottomLeft bottomRight |
			deltaX := newX - point x.
			deltaY := newY - point y.
			
			topLeft := point.
			topRight := (topLeft x + deltaX)@(topLeft y + deltaY).
			bottomRight := (topRight x + deltaY)@(topRight y - deltaX).
			bottomLeft := (bottomRight x - deltaX)@(bottomRight y - deltaY).
			
			(self isRotatedSquare: { topLeft . topRight . bottomRight . bottomLeft }) ifTrue: [ squares := squares + 1 ]
		]
	].
	
	^ squares
]

{ #category : 'querying' }
Forest >> countSquares [

	| count |
	
	count := 0.
	
	1 to: (rows - 1) do: [ :row |
		1 to: (columns - 1) do: [ :column |
			count := count + (self countSquaresFrom: row@column).
			].
		].
	
	^ count
]

{ #category : 'querying' }
Forest >> countSquaresFrom: point [

	| maxDistance squares |
	
	squares := 0.
	
	maxDistance := (rows - point x) min: (columns - point y).
	
	point x + 1 to: (point x + maxDistance) do: [ :newX |
		| length |
		length := newX - point x.
		(self isSquare: (point extent: length@length)) ifTrue: [ squares := squares + 1 ]
		].
	
	^ squares
]

{ #category : 'initialization' }
Forest >> initialize [ 

	super initialize.
	rows := 0.
	columns := 0.
	trees := Dictionary new.
]

{ #category : 'testing' }
Forest >> isRotatedSquare: points [

	^ points inject: true into: [ :intermediate :each |
			intermediate & ((trees at: each ifAbsent: [$.]) = $#).
		]
]

{ #category : 'testing' }
Forest >> isSquare: square [

	^ ((trees at: square topLeft) = $#)
	& ((trees at: square topRight) = $#)
	& ((trees at: square bottomLeft) = $#)
	& ((trees at: square bottomRight) = $#)
]

{ #category : 'initialization' }
Forest >> readFromLine: aLine [

	rows := rows + 1.
	columns := 0.
		
	aLine do: [ :each |
		columns := columns + 1.
		
		trees at: rows@columns put: each.
		]
]

{ #category : 'accessing' }
Forest >> rows [

	^ rows
]
