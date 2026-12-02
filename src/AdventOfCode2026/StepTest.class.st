Class {
	#name : 'StepTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day2-tests',
	#package : 'AdventOfCode2026',
	#tag : 'day2-tests'
}

{ #category : 'tests' }
StepTest >> testCreate [

	| step |
	
	step := Step new.
	
	self assert: step count equals: 0.
	self assert: step index equals: 0.
	self assert: step instruction equals: 0.
]

{ #category : 'tests' }
StepTest >> testSet [

	| step |
	
	step := Step new.
	step count: 2.
	step index: 5.
	step instruction: 3.
	
	self assert: step count equals: 2.
	self assert: step index equals: 5.
	self assert: step instruction equals: 3.
]
