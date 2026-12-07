Class {
	#name : 'FancyMicrowave',
	#superclass : 'AdventOfCodeBase',
	#instVars : [
		'buttons',
		'display',
		'operations'
	],
	#category : 'AdventOfCode2026-day5',
	#package : 'AdventOfCode2026',
	#tag : 'day5'
}

{ #category : 'accessing' }
FancyMicrowave >> buttons [

	^ buttons
]

{ #category : 'querying' }
FancyMicrowave >> collectAnyButtonNumbers [

	| numbers |
	
	numbers := Set new.
	numbers add: display.
	
	self collectButtonNumbersIn: numbers for: display.
			
	^ numbers inject: 0 into: [ :result :number | result + number asNumber ]
]

{ #category : 'querying' }
FancyMicrowave >> collectButtonNumbersIn: set for: dsp [

	| btns resetDisplay |
		
	btns := buttons copy.
	resetDisplay := dsp copy.

	btns do: [ :button |
		display := resetDisplay copy.
		
		button key value: button value.
		((set includes: display)|(display size > 4)) ifFalse: [ 
			set add: display.
			self collectButtonNumbersIn: set for: display.
			]
		]
]

{ #category : 'querying' }
FancyMicrowave >> collectThreeButtonNumbers [

	| numbers b1s b2s b3s r1 r2 r3 |
	
	numbers := Set new.
	numbers add: display.
	
	b1s := buttons copy.
	b2s := buttons copy.
	b3s := buttons copy.
	
	r1 := display copy.

	b1s do: [ :b1 |
		display := r1 copy.
		
		b1 key value: b1 value.
		numbers add: display.

		r2 := display copy.
		
		b2s do: [ :b2 |
			display := r2 copy.
			
			b2 key value: b2 value.
			numbers add: display.
			
			r3 := display copy.

			b3s do: [ :b3 |
				display := r3 copy.
				
				b3 key value: b3 value.
				numbers add: display ] ] ].
			
	^ numbers inject: 0 into: [ :result :number | result + number asNumber ]
]

{ #category : 'initialization' }
FancyMicrowave >> createButtonAppendFrom: buttonDefinition [

	| values |
	
	values := buttonDefinition substrings: ' '.
	
	buttons add: ((operations at: 'append') -> values)
]

{ #category : 'initialization' }
FancyMicrowave >> createButtonBackSpaceFrom: buttonDefinition [

	| values |
	
	values := buttonDefinition substrings: 'bksp'.
	
	buttons add: ((operations at: 'backspace') -> values)
]

{ #category : 'initialization' }
FancyMicrowave >> createButtonDivideFrom: buttonDefinition [

	| values |
	
	values := buttonDefinition substrings: '/'.
	
	buttons add: ((operations at: 'divide') -> values)
]

{ #category : 'initialization' }
FancyMicrowave >> createButtonMultiplyFrom: buttonDefinition [

	| values |
	
	values := buttonDefinition substrings: '*'.
	
	buttons add: ((operations at: 'multiply') -> values).
	
	^ self
]

{ #category : 'initialization' }
FancyMicrowave >> createButtonOctalFrom: buttonDefinition [

	| values |
	
	values := buttonDefinition substrings: 'oct'.
	
	buttons add: ((operations at: 'octal') -> values)
]

{ #category : 'initialization' }
FancyMicrowave >> createButtonReplaceFrom: buttonDefinition [

	| values |
	
	values := buttonDefinition substrings: '->'.
	
	buttons add: ((operations at: 'replace') -> values)
]

{ #category : 'accessing' }
FancyMicrowave >> display [

	^ display.
]

{ #category : 'private - testing' }
FancyMicrowave >> display: value [

	display := value 	
	
]

{ #category : 'operations' }
FancyMicrowave >> displayAppend: value [

	display := (display asNumber = 0)
		ifTrue: [ value ]
		ifFalse: [ display , value ]
]

{ #category : 'operations' }
FancyMicrowave >> displayBackspace [

	display := display allButLast.
	display := display isEmpty ifTrue: [ '0' ] ifFalse: [ display ]

]

{ #category : 'operations' }
FancyMicrowave >> displayDivide: value [

	display := (display asNumber // value asNumber) asString

]

{ #category : 'operations' }
FancyMicrowave >> displayMultiply: value [

	display := (display asNumber * value asNumber) asString

]

{ #category : 'operations' }
FancyMicrowave >> displayOctal [

	display := (display asNumber) printStringBase: 8.

]

{ #category : 'operations' }
FancyMicrowave >> displayReplace: oldValue with: newValue [

	display := display copyReplaceAll: oldValue with: newValue 

]

{ #category : 'initialization' }
FancyMicrowave >> initialize [ 

	super initialize.
	buttons := OrderedCollection new.
	display := '0'.
	operations := Dictionary new.
	operations at: 'append' put: [ :values | self displayAppend: values first ].
	operations at: 'multiply' put: [ :values | self displayMultiply: values first ].
	operations at: 'divide' put: [ :values | self displayDivide: values first ].
	operations at: 'replace' put: [ :values | self displayReplace: values first with: values second ].
	operations at: 'octal' put: [ :values | self displayOctal ].
	operations at: 'backspace' put: [ :values | self displayBackspace ]
	
	"
		'[]' -> [ :inputs | self displayAppend: inputs first ].
		'[/]' -> [ :inputs | self displayDivide: inputs first ].
		'[oct]' -> [ :inputs inputs empty | self displayAsOctal ].
		'[bksp]' -> [ :inputs inputs empty | self displayRemoveLast ].
		'[->]' -> [ :inputs | self displayReplace: inputs first with: inputs last ]
	}
	"
]

{ #category : 'initialization' }
FancyMicrowave >> inspectButtonDefinition: buttonDefinition [

	| content |

	content := buttonDefinition copyFrom: 2 to: buttonDefinition size - 1.
	(content includesSubstring: 'oct') ifTrue: [ ^ self createButtonOctalFrom: content ].
	(content includesSubstring: 'bksp') ifTrue: [ ^ self createButtonBackSpaceFrom: content ].
	(content beginsWith: '/') ifTrue: [ ^ self createButtonDivideFrom: content ].
	(content includesSubstring: '->') ifTrue: [ ^ self createButtonReplaceFrom: content ].
	(content beginsWith: '*') ifTrue: [ ^ self createButtonMultiplyFrom: content ].
	^ self createButtonAppendFrom: content
]

{ #category : 'initialization' }
FancyMicrowave >> inspectButtonDefinitions: buttonDefinitions [

	buttonDefinitions do: [ :buttonDefinition |
		self inspectButtonDefinition: buttonDefinition.
		].
]

{ #category : 'private - testing' }
FancyMicrowave >> pushButton: aButton [

	| button |
	
	button := buttons at: aButton.
	
	button key value: button value.
	
	
]

{ #category : 'initialization' }
FancyMicrowave >> readFromLine: aLine [

	| buttonDefinitions |
	
	buttonDefinitions := aLine allRegexMatches: '\[([^]]*)\]'.

	self inspectButtonDefinitions: buttonDefinitions
]
