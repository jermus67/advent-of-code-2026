Class {
	#name : 'RobotTest',
	#superclass : 'TestCase',
	#category : 'AdventOfCode2026-day2-tests',
	#package : 'AdventOfCode2026',
	#tag : 'day2-tests'
}

{ #category : 'accessing' }
RobotTest class >> waypoints [

	^ 'roygbv'
]

{ #category : 'tests' }
RobotTest >> testInitialWaypoints [

	| robot |
	
	robot := Robot new.
	robot waypoints: self class waypoints.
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

{ #category : 'tests' }
RobotTest >> testReorderdProgramForMaximalDistance [

	| robot |
	
	robot := Robot new.
	robot waypoints: self class waypoints.
	robot readProgramFromStream: 'vrvbvg' readStream.
	robot traverseWaypointsWithReorderedProgram.
	self assert: robot stepCount equals: 33.
	
	robot readProgramFromStream: 'groovyyoyo' readStream.
	robot traverseWaypointsWithReorderedProgram.
	self assert: robot stepCount equals: 55.
	
	robot readProgramFromStream: 'roygbvroygbvroygbv' readStream.
	robot traverseWaypointsWithReorderedProgram.
	self assert: robot stepCount equals: 103.
	
	robot readProgramFromStream:
		'pharo-local/iceberg/jermus67/advent-of-code-2026/input/day/2/input.txt' asFileReference readStream.
	robot traverseWaypointsWithReorderedProgram.
	self assert: robot stepCount equals: 6433.
]
