Extension { #name : 'Integer' }

{ #category : '*AdventOfCode2026' }
Integer >> incrementWrappingAt: maxValue [
	"Returns an increment of the value, wrapping at maxValue"

	^ self \\ maxValue + 1
]
