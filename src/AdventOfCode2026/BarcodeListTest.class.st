"
fore each barcode:

	find the colors to use:
		find the colors in the barcode; pick one if none
		
	patternIndex := 0
	while no match (an patternIndex doesn't exceed barcode...):
		while no match and for each availabele potential pattern
			""extend the pattern""
			if current patternIndex in barcode is a color
				pick color and add to existing pattern at patternIndex
			else
				for each color to use
					create a new pattern with the color on patternIndex
				discard the old pattern
			""chec for matches""
			check if current patterns has a match
		increase patternIndex
"
Class {
	#name : 'BarcodeListTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day4-tests',
	#package : 'AdventOfCode2026',
	#tag : 'day4-tests'
}

{ #category : 'tests' }
BarcodeListTest >> testGetColorInstructionsForBarcode [

	| barcodeList |
	
	barcodeList := BarcodeList readFromStream: 'rgbrgbrgb' readStream.
	
	self assert: (barcodeList getColorInstructionsFrom: (barcodeList barcodes first)) equals: 'rgb'.
	
	barcodeList := BarcodeList readFromStream: '?rv' readStream.
	self assert: (barcodeList getColorInstructionsFrom: (barcodeList barcodes first)) equals: 'rv'.
	
	barcodeList := BarcodeList readFromStream: 'o??v???y' readStream.
	self assert: (barcodeList getColorInstructionsFrom: (barcodeList barcodes first)) equals: 'ovy'.
	
	barcodeList := BarcodeList readFromStream: '?????' readStream.
	self assert: (barcodeList getColorInstructionsFrom: (barcodeList barcodes first)) equals: ('' copyWith: barcodeList colors first).
]

{ #category : 'tests' }
BarcodeListTest >> testGetReadableColorsForBarcode [

	| barcodeList |
	
	barcodeList := BarcodeList readFromStream: 'rgbrgbrgb' readStream.
	
	self assert: (barcodeList getReadableColorsFrom: (barcodeList barcodes at: 1)) equals: 'rgb'.
	
	barcodeList := BarcodeList readFromStream: '?rv' readStream.
	self assert: (barcodeList getReadableColorsFrom: (barcodeList barcodes at: 1)) equals: 'rv'.
	
	barcodeList := BarcodeList readFromStream: 'o??v???y' readStream.
	self assert: (barcodeList getReadableColorsFrom: (barcodeList barcodes at: 1)) equals: 'ovy'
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

	| barcodeList |
	
	barcodeList := BarcodeList readFromStream: 'rgbrgbrgb' readStream.
	
	self assert: (barcodeList instructionCountFor: (barcodeList barcodes first)) equals: 3.
	
	barcodeList := BarcodeList readFromStream: '?rv' readStream.
	self assert: (barcodeList instructionCountFor: (barcodeList barcodes first)) equals: 2.
	
	barcodeList := BarcodeList readFromStream: 'o??v???y' readStream.
	self assert: (barcodeList instructionCountFor: (barcodeList barcodes first)) equals: 5.
	
	barcodeList := BarcodeList readFromStream: '?????' readStream.
	self assert: (barcodeList instructionCountFor: (barcodeList barcodes first)) equals: 1.
	
	barcodeList := BarcodeList readFromStream: 'og?y??' readStream.
	self assert: (barcodeList instructionCountFor: (barcodeList barcodes first)) equals: 4.
	
	self assert: (barcodeList instructionCountFor: 'b??') equals: 1.
	self assert: (barcodeList instructionCountFor: 'bgg?o???') equals: 5.
	self assert: (barcodeList instructionCountFor: 'gb??g??') equals: 2.
	self assert: (barcodeList isPattern: 'bovoy' aMatchFor: 'b???y??v').
	self assert: (barcodeList instructionCountFor: 'b???y??v') equals: 5.
	
	
]

{ #category : 'tests' }
BarcodeListTest >> testIsPatternAMatchForBarcode [

	| barcodeList |
	
	barcodeList := BarcodeList readFromStream: 'rgbrgbrgb' readStream.
	self assert: (barcodeList isPattern: 'rgb' aMatchFor: (barcodeList barcodes first)).
	
	barcodeList := BarcodeList readFromStream: '?rv' readStream.
	self deny: (barcodeList isPattern: 'rv' aMatchFor: (barcodeList barcodes first)).
	self assert: (barcodeList isPattern: 'vr' aMatchFor: (barcodeList barcodes first)).
	
	barcodeList := BarcodeList readFromStream: 'o??v???y' readStream.
	self assert: (barcodeList isPattern: 'ovyvo' aMatchFor: (barcodeList barcodes first)).
]

{ #category : 'tests' }
BarcodeListTest >> testShortestInstructionFor [

	| barcodeList |
	
	barcodeList := BarcodeList readFromStream: 'rgbrgbrgb' readStream.
	
	self assert: (barcodeList shortestInstructionFor: (barcodeList barcodes first)) equals: 'rgb'.
	
	barcodeList := BarcodeList readFromStream: '?rv' readStream.
	self assert: (barcodeList shortestInstructionFor: (barcodeList barcodes first)) equals: 'vr'.
	
	barcodeList := BarcodeList readFromStream: 'o??v???y' readStream.
	self assert: (barcodeList shortestInstructionFor: (barcodeList barcodes first)) equals: 'ovyvo'.
	
	barcodeList := BarcodeList readFromStream: '?????' readStream.
	self assert: (barcodeList shortestInstructionFor: (barcodeList barcodes first)) equals: ('' copyWith: barcodeList colors first).
	
	barcodeList := BarcodeList readFromStream: '?b??v?' readStream.
	self assert: (barcodeList shortestInstructionFor: (barcodeList barcodes first)) equals: 'vb'.

]
