Class {
	#name : 'Step',
	#superclass : 'Object',
	#instVars : [
		'count',
		'index',
		'instruction'
	],
	#category : 'AdventOfCode2026-day2',
	#package : 'AdventOfCode2026',
	#tag : 'day2'
}

{ #category : 'accessing' }
Step >> count [

	^ count
]

{ #category : 'accessing' }
Step >> count: newCount [

	count := newCount.
]

{ #category : 'accessing' }
Step >> index [

	^ index
]

{ #category : 'accessing' }
Step >> index: newIndex [

	index := newIndex.
]

{ #category : 'initialization' }
Step >> initialize [ 

	super initialize.
	count := 0.
	index := 0.
	instruction := 0.
]

{ #category : 'accessing' }
Step >> instruction [

	^ instruction
]

{ #category : 'accessing' }
Step >> instruction: instructionIndex [

	instruction := instructionIndex 
]

{ #category : 'printing' }
Step >> printOn: aStream [

	super printOn: aStream.
	
	aStream
		nextPutAll: '(count:';
		nextPutAll: count asString;
		nextPutAll: ', index:';
		nextPutAll: index asString;
		nextPutAll: ', instruction:';
		nextPutAll: instruction asString;
		nextPutAll: ')'
]
