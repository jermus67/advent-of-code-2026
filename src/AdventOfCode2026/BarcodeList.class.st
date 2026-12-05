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

{ #category : 'accessing' }
BarcodeList >> barcodes [

	^ barcodes
]

{ #category : 'accessing' }
BarcodeList >> colors [

	^ colors
]

{ #category : 'accessing' }
BarcodeList >> getColorInstructionsFrom: barcode [

	| instructions |
	
	instructions := self getReadableColorsFrom: barcode.

	instructions ifEmpty: [ instructions := instructions copyWith: colors first ].
	
	^ instructions
]

{ #category : 'accessing' }
BarcodeList >> getReadableColorsFrom: barcode [
	
	^ String streamContents: [ :stream | | unique |
		unique := Set new.
		barcode do: [ :color |
			(color = $?) ifFalse: [
				(unique includes: color) ifFalse: [
					unique add: color.
					stream nextPut: color ] ] ] ].
	
]

{ #category : 'initialization' }
BarcodeList >> initialize [ 

	super initialize.
	barcodes := OrderedCollection new.
	colors := 'roygbv'.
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

{ #category : 'testing' }
BarcodeList >> isPattern: pattern aMatchFor: barcode [

	| patternIndex barcodeIndex match |
	
	patternIndex := 1.
	barcodeIndex := 1.
	match := true.
	
	[ match & (barcodeIndex <= barcode size)] whileTrue: [
		match := ((barcode at: barcodeIndex) == $?) | ((barcode at: barcodeIndex) == (pattern at: patternIndex)).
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

	| instructionColors instructions instructionIndex match potentialMatches |
	
	instructionColors := self getColorInstructionsFrom: barcode.
	potentialMatches := Set new.
	
	instructions := ''.
	instructionIndex := 1.
	
	potentialMatches add: instructions.
	
	match := false.
	
	[ match & (instructionIndex > barcode size) ] whileFalse: [
		| newPotentialMatches |
		newPotentialMatches := Set new.
		
		potentialMatches do: [ :potentialMatch |
			((barcode at: instructionIndex) = $?)
				ifFalse: [
					newPotentialMatches add: (potentialMatch copyWith: (barcode at: instructionIndex)) ]
				ifTrue: [
					instructionColors do: [ :color | newPotentialMatches add: (potentialMatch copyWith: color) ] ].
						
		newPotentialMatches do: [ :maybe |
			match ifFalse: [
				match := self isPattern: maybe aMatchFor: barcode.
				match ifTrue: [ instructions := maybe copy ] ] ] ].
	
		potentialMatches := newPotentialMatches.
		instructionIndex := instructionIndex + 1 ].

  ^ instructions
]
