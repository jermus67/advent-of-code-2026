Class {
	#name : 'FancyMicrowaveTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day5',
	#package : 'AdventOfCode2026',
	#tag : 'day5'
}

{ #category : 'tests' }
FancyMicrowaveTest >> testAnyButtonPress [

	| microwave |
	
  microwave := FancyMicrowave readFromStream: '[9] [*9] [/2] [1->9] [oct] [bksp]' readStream.
  self assert: microwave collectAnyButtonNumbers equals: 35332647.

	microwave := FancyMicrowave readFromStream: '[oct] [bksp] [0->2] [*7] [9] [/2] [8] [1->9] [*5]' readStream.
	self assert: microwave collectAnyButtonNumbers equals: 42939414.

]

{ #category : 'tests' }
FancyMicrowaveTest >> testDisplayAppend [

	| microwave |
	
	microwave := FancyMicrowave readFromStream: '[3]' readStream.
	self assert: microwave display equals: '0'.
	microwave pushButton: 1.
	self assert: microwave display equals: '3'.
	microwave pushButton: 1.
	self assert: microwave display equals: '33'.

]

{ #category : 'tests' }
FancyMicrowaveTest >> testDisplayBackspace [

	| microwave |
	
  microwave := FancyMicrowave readFromStream: '[bksp]' readStream.
  self assert: microwave display equals: '0'.
  microwave display: '26'.
  microwave pushButton: 1.
  self assert: microwave display equals: '2'.
	microwave pushButton: 1.
	self assert: microwave display equals: '0'.

]

{ #category : 'tests' }
FancyMicrowaveTest >> testDisplayDivide [

	| microwave |
	
	microwave := FancyMicrowave readFromStream: '[/7]' readStream.	
  self assert: microwave display equals: '0'.
  microwave pushButton: 1.
  self assert: microwave display equals: '0'.
  microwave display: '118'.
  microwave pushButton: 1.
  self assert: microwave display equals: '16'.
	microwave pushButton: 1.
	self assert: microwave display equals: '2'.
]

{ #category : 'tests' }
FancyMicrowaveTest >> testDisplayMultiply [

	| microwave |
	
  microwave := FancyMicrowave readFromStream: '[*11]' readStream.
  self assert: microwave display equals: '0'.
  microwave pushButton: 1.
  self assert: microwave display equals: '0'.
  microwave display: '123'.
  microwave pushButton: 1.
  self assert: microwave display equals: '1353'.
]

{ #category : 'tests' }
FancyMicrowaveTest >> testDisplayOctal [

	| microwave |
	
  microwave := FancyMicrowave readFromStream: '[oct]' readStream.
  self assert: microwave display equals: '0'.
  microwave pushButton: 1.
  self assert: microwave display equals: '0'.
  microwave display: '123'.
  microwave pushButton: 1.
  self assert: microwave display equals: '173'.
	microwave pushButton: 1.
	self assert: microwave display equals: '255'.

]

{ #category : 'tests' }
FancyMicrowaveTest >> testDisplayReplaceWith [

	| microwave |
	
  microwave := FancyMicrowave readFromStream: '[1->8]' readStream.
  self assert: microwave display equals: '0'.
  microwave pushButton: 1.
  self assert: microwave display equals: '0'.
  microwave display: '101'.
  microwave pushButton: 1.
  self assert: microwave display equals: '808'.

	microwave readFromStream: '[0->8]' readStream.
	microwave display: '0'.
	microwave pushButton: 2.
	self assert: microwave display equals: '8'.
]

{ #category : 'tests' }
FancyMicrowaveTest >> testThreeButtonPress [

	| microwave |
	
  microwave := FancyMicrowave readFromStream: '[9] [*9] [/2] [1->9] [oct] [bksp]' readStream.
  self assert: microwave collectThreeButtonNumbers equals: 4268.

	microwave := FancyMicrowave readFromStream: '[oct] [bksp] [0->2] [*7] [9] [/2] [8] [1->9] [*5]' readStream.
	self assert: microwave collectThreeButtonNumbers equals: 22743.

]
