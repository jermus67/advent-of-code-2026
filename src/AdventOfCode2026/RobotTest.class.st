Class {
	#name : 'RobotTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day2-tests',
	#package : 'AdventOfCode2026',
	#tag : 'day2-tests'
}

{ #category : 'as yet unclassified' }
RobotTest class >> initialWaypoints [

	^ 'roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv'
]

{ #category : 'tests' }
RobotTest >> testInitialWaypoints [

	| robot |
	
	robot := Robot new.
	robot waypoints: self class initialWaypoints.
	robot readProgramFromStream: 'obbvb' readStream.
	robot traverseWaypoints.
	self assert: robot stepCount equals: 16.
	
	robot readProgramFromStream: 'roygbv' readStream.
	robot traverseWaypoints.
	self assert: robot stepCount equals: 11.
	
	robot readProgramFromStream: 'vbgyor' readStream.
	robot traverseWaypoints.
	self assert: robot stepCount equals: 30.
	
	robot readProgramFromStream: 'vvvvvv' readStream.
	robot traverseWaypoints.
	self assert: robot stepCount equals: 35.
	
	robot readProgramFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/2/input.txt' asFileReference readStream.
	robot traverseWaypoints.
	self assert: robot stepCount equals: 3930.
]
