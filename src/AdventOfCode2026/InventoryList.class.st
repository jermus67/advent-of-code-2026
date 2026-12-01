Class {
	#name : 'InventoryList',
	#superclass : 'Object',
	#instVars : [
		'list'
	],
	#category : 'AdventOfCode2026-day1',
	#package : 'AdventOfCode2026',
	#tag : 'day1'
}

{ #category : 'initialization' }
InventoryList class >> readFromStream: stream [

	^ self new
		readFromStream: stream;
		yourself
]

{ #category : 'accessing' }
InventoryList >> getLeastThree [

	^ (list asSortedCollection: [ :a :b | a count < b count ]) first: 3
]

{ #category : 'accessing' }
InventoryList >> getTopThree [

	^ (list asSortedCollection: [ :a :b | a count > b count ]) first: 3
]

{ #category : 'initialization' }
InventoryList >> initialize [ 

	super initialize.

	list := Dictionary new.
]

{ #category : 'initialization' }
InventoryList >> readFromLine: line [

	| id item |
	
	id := line asNumber.
	item := list at: id ifAbsent: [ ListItem withId: id ].
	item incrementCount.
	list at: id put: item
	
]

{ #category : 'initialization' }
InventoryList >> readFromStream: stream [

	[ stream atEnd ] whileFalse: [ 
		| line |
		line := stream nextLine.
		self readFromLine: line.
		]
]
