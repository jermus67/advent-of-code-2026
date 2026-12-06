"
Use the barcode to get the initial pattern.

c + c => match
c + ? => match
? + ? => match
? + c => put c in pattern ... and call it a match!

if no match: redo with one larger set of instructions.
"
Class {
	#name : 'BarcodeList',
	#superclass : 'AdventOfCodeBase',
	#instVars : [
		'barcodes',
		'colors'
	],
	#category : 'AdventOfCode2026-day4',
	#package : 'AdventOfCode2026',
	#tag : 'day4'
}

{ #category : 'initialization' }
BarcodeList >> initialize [ 

	super initialize.
	barcodes := OrderedCollection new.
]

{ #category : 'querying' }
BarcodeList >> instructionCount [

	| count |
	
	count := 0.
	
	barcodes do: [ :barcode |
		count := count + (self instructionCountFor: barcode) ].
	
	^ count

]

{ #category : 'querying' }
BarcodeList >> instructionCountFor: barcode [
	
	^ (self shortestInstructionFor: barcode) size

]

{ #category : 'querying' }
BarcodeList >> instructionCountLong [

	| longBarcode |
	
	longBarcode := String streamContents: [ :stream | barcodes do: [ :barcode | stream nextPutAll: barcode ] ].
	
	^ self instructionCountFor: longBarcode.
]

{ #category : 'testing' }
BarcodeList >> isPattern: aPattern aMatchFor: barcode [

	| pattern patternIndex barcodeIndex match |
	
	pattern := aPattern copy.
	patternIndex := 1.
	barcodeIndex := 1.
	match := true.
	
	[ match & (barcodeIndex <= barcode size)] whileTrue: [
	  ((barcode at: barcodeIndex) = $?) ifFalse: [ 
			((pattern at: patternIndex) = $?)
				ifTrue: [ pattern at: patternIndex put: (barcode at: barcodeIndex) ]
				ifFalse: [ 
					match := (barcode at: barcodeIndex) = (pattern at: patternIndex) ]
			 ].
		barcodeIndex := barcodeIndex + 1.
		patternIndex := patternIndex incrementWrappingAt: pattern size. 
	].
	
  ^ match
]

{ #category : 'initialization' }
BarcodeList >> readFromLine: aLine [

	barcodes add: aLine.
]

{ #category : 'querying' }
BarcodeList >> shortestInstructionFor: barcode [

	| match pattern patternSize |
	
	match := false.
	pattern := ''.
	patternSize := 1.
	
	[ match | (patternSize > barcode size) ] whileFalse: [ 
		pattern := barcode first: patternSize.
		match := self isPattern: pattern aMatchFor: barcode.
		patternSize := patternSize + 1 ].	

	^ pattern

]
