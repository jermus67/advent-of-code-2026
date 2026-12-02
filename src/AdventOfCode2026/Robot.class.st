Class {
	#name : 'Robot',
	#superclass : 'Object',
	#instVars : [
		'program',
		'waypoints',
		'stepCount'
	],
	#category : 'AdventOfCode2026-day2',
	#package : 'AdventOfCode2026',
	#tag : 'day2'
}

{ #category : 'initialization' }
Robot >> initialize [

	program := ''.
	waypoints := ''.
	stepCount := 0
]

{ #category : 'initialization' }
Robot >> readProgramFromStream: stream [

	[ stream atEnd ] whileFalse: [
		program := stream nextLine.
		]
]

{ #category : 'accessing' }
Robot >> stepCount [

	^ stepCount
]

{ #category : 'running' }
Robot >> traverseWaypoints [

	| index |
	
	index := 1.
	stepCount := 0.

	program do: [ :waypoint |
		   stepCount := stepCount + 1.
		   index := index + 1.
		   (index > waypoints size) ifTrue: [ index := 1 ].
			[ (waypoints at: index) = waypoint ] whileFalse: [
				index := index + 1.
				stepCount := stepCount + 1.
				(index > waypoints size) ifTrue: [ index := 1 ]
				]
		]
]

{ #category : 'accessing' }
Robot >> waypoints: someWaypoints [

	waypoints := someWaypoints
]
