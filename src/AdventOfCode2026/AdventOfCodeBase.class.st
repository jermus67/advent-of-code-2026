Class {
	#name : 'AdventOfCodeBase',
	#superclass : 'Object',
	#category : 'AdventOfCode2026-base',
	#package : 'AdventOfCode2026',
	#tag : 'base'
}

{ #category : 'initialization' }
AdventOfCodeBase class >> readFromStream: aStream [

	^ self new
		readFromStream: aStream
]

{ #category : 'initialization' }
AdventOfCodeBase >> readFromLine: aLine [

	self subclassResponsibility
]

{ #category : 'initialization' }
AdventOfCodeBase >> readFromStream: aStream [

	[ aStream atEnd ] whileFalse: [
		| line |
		line := aStream nextLine.
		self readFromLine: line.
		]
]
