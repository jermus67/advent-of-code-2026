Class {
	#name : 'ListItemTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day1-tests',
	#package : 'AdventOfCode2026',
	#tag : 'day1-tests'
}

{ #category : 'tests' }
ListItemTest >> testCreateWithId [

	| item |
	
	item := ListItem withId: 34.
	
	self assert: item id equals: 34.
	self assert: item count equals: 0.
]

{ #category : 'tests' }
ListItemTest >> testIncrement [

	| item |
	
	item := ListItem withId: 34.
	
	self assert: item id equals: 34.
	self assert: item count equals: 0.
	
	item incrementCount.
	
	self assert: item count equals: 1.
	
	item incrementCount.
	item incrementCount.
	
	self assert: item count equals: 3.
]
