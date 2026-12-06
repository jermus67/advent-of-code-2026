Class {
	#name : 'BarcodeListTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day4-tests',
	#package : 'AdventOfCode2026',
	#tag : 'day4-tests'
}

{ #category : 'accessing' }
BarcodeListTest class >> defaultTimeLimit [
	^ 30 minutes 
]

{ #category : 'tests' }
BarcodeListTest >> testInstructionCount [

	| barcodeList |
	
	barcodeList := BarcodeList 
		readFromStream:
			'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/4/example-1.txt' asFileReference readStream.
		self assert: barcodeList instructionCount equals: 16.
	
	barcodeList := BarcodeList
		readFromStream:
			'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/4/data.txt' asFileReference readStream.
	self assert: barcodeList instructionCount equals: 7924.
	
]

{ #category : 'tests' }
BarcodeListTest >> testInstructionCountFor [

	self assert: (BarcodeList new instructionCountFor: 'rgbrgbrgb') equals: 3.
	self assert: (BarcodeList new instructionCountFor: '?rv') equals: 2.
	self assert: (BarcodeList new instructionCountFor: 'o??v???y') equals: 5.
	self assert: (BarcodeList new instructionCountFor: '?????') equals: 1.
	self assert: (BarcodeList new instructionCountFor: 'og?y??') equals: 4.
	self assert: (BarcodeList new instructionCountFor: 'b??') equals: 1.
	self assert: (BarcodeList new instructionCountFor: 'bgg?o???') equals: 5.
	self assert: (BarcodeList new instructionCountFor: 'gb??g??') equals: 2.
	
	self assert: (BarcodeList new isPattern: 'b???y' aMatchFor: 'b???y??v').
	self assert: (BarcodeList new instructionCountFor: 'b???y??v') equals: 5.
	
	
]

{ #category : 'tests' }
BarcodeListTest >> testInstructionCountLong [

	| barcodeList |
	
	barcodeList := BarcodeList 
		readFromStream:
			'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/4/example-2.txt' asFileReference readStream.
		self assert: barcodeList instructionCountLong equals: 16.
	
	barcodeList := BarcodeList
		readFromStream:
			'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/4/data.txt' asFileReference readStream.
	self assert: barcodeList instructionCountLong equals: 1872.
	
]

{ #category : 'tests' }
BarcodeListTest >> testIsPatternAMatchFor [
	
	self assert: (BarcodeList new isPattern: 'rgb' aMatchFor: 'rgbrgbrgb').
	
	self deny: (BarcodeList new isPattern: 'rv' aMatchFor: '?rv').
	self assert: (BarcodeList new isPattern: 'vr' aMatchFor: '?rv').
	self assert: (BarcodeList new isPattern: '?r' aMatchFor: '?rv').
	
	self assert: (BarcodeList new isPattern: 'ovyvo' aMatchFor: 'o??v???y').

]

{ #category : 'tests' }
BarcodeListTest >> testShortestInstructionFor [
	
	self assert: (BarcodeList new shortestInstructionFor: 'rgbrgbrgb') equals: 'rgb'.
	self assert: (BarcodeList new shortestInstructionFor: '?rv') equals: '?r'.
	self assert: (BarcodeList new shortestInstructionFor: 'o??v???y') equals: 'o??v?'.
	self assert: (BarcodeList new shortestInstructionFor: '?????') equals: '?'.
	self assert: (BarcodeList new shortestInstructionFor: '?b??v?') equals: '?b'.

]
