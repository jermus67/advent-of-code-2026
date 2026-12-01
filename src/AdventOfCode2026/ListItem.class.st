Class {
	#name : 'ListItem',
	#superclass : 'Object',
	#instVars : [
		'id',
		'count'
	],
	#category : 'AdventOfCode2026-day1',
	#package : 'AdventOfCode2026',
	#tag : 'day1'
}

{ #category : 'initialization' }
ListItem class >> withId: id [

	^ self new
		id: id;
		yourself 
]

{ #category : 'accessing' }
ListItem >> count [

	^ count
	
]

{ #category : 'accessing' }
ListItem >> id [

	^ id
	
]

{ #category : 'accessing' }
ListItem >> id: anId [

	id := anId
	
]

{ #category : 'accessing' }
ListItem >> incrementCount [

	count := count + 1.
	
]

{ #category : 'initialization' }
ListItem >> initialize [ 

	super initialize.
	
	id := 0.
	count := 0
]

{ #category : 'printing' }
ListItem >> printOn: aStream [

	super printOn: aStream.
	
	aStream
		nextPutAll: ' (id:';
		nextPutAll: id asString;
		nextPutAll: ', count:';
		nextPutAll: count asString;
		nextPutAll: ')'
]
