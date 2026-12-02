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

{ #category : 'running' }
Robot >> executInstruction: instruction startingAt: startIndex [

	| count index |
	
	count := 1.
	index := startIndex incrementWrappingAt: waypoints size.
	
	[ (waypoints at: index) = instruction ] whileFalse: [
		count := count + 1.
		index := index incrementWrappingAt: waypoints size.
		].
	
	^ Step new count: count; index: index; yourself
]

{ #category : 'initialization' }
Robot >> initialize [

	program := ''.
	waypoints := ''.
	stepCount := 0
]

{ #category : 'running' }
Robot >> lookaheadFromWaypoint: waypointIndex forInstruction: instructionIndex [

	| steps maxDistance currentInstructionIndex |
	
	steps := OrderedCollection new.
	maxDistance := 0.
	currentInstructionIndex := instructionIndex.
	
	[ (currentInstructionIndex > program size) | (maxDistance = waypoints size) ] whileFalse: [
		| potentialStep |
		potentialStep :=  self executInstruction: (program at: currentInstructionIndex) startingAt: waypointIndex.
		potentialStep instruction: currentInstructionIndex.
		maxDistance := maxDistance max: potentialStep count.
		steps add: potentialStep.
		currentInstructionIndex := currentInstructionIndex + 1.
		].
	
	^ (steps sort: [ :a :b | a count > b count]) first.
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

	| index step |
	
	index := 1.
	stepCount := 0.

	program do: [ :waypoint |
		step := self executInstruction: waypoint startingAt: index.
		stepCount := stepCount + step count.
		index := step index.
	].

]

{ #category : 'running' }
Robot >> traverseWaypointsWithReorderedProgram [

	| index |
		
	stepCount := 0.
  index := 1.

	1 to: program size do: [ :currentInstruction |
		| step tmp |
		
		step := self lookaheadFromWaypoint: index forInstruction: currentInstruction.
		
		"swap instructions"
		tmp := program at: currentInstruction.
		program at: currentInstruction put: (program at: step instruction).
		program at: (step instruction) put: tmp.
		
		stepCount := stepCount + step count.
		index := step index.
	]

]

{ #category : 'accessing' }
Robot >> waypoints: someWaypoints [

	waypoints := someWaypoints
]
