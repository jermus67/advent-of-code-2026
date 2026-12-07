"
Please describe the package using the class comment of the included manifest class. The manifest class also includes other additional metadata for the package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : 'ManifestAdventOfCode2026',
	#superclass : 'PackageManifest',
	#category : 'AdventOfCode2026-Manifest',
	#package : 'AdventOfCode2026',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestAdventOfCode2026 class >> ruleCollectionProtocolRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#BarcodeList #shortestInstructionFor: #false)) #'2026-12-05T23:35:11.467398+01:00') #(#(#RGMethodDefinition #(#FancyMicrowave #collectThreeButtonNumbers #false)) #'2026-12-06T23:34:10.153242+01:00') #(#(#RGMethodDefinition #(#FancyMicrowave #collectButtonNumbersIn:for: #false)) #'2026-12-07T23:54:23.128964+01:00') )
]

{ #category : 'code-critics' }
ManifestAdventOfCode2026 class >> ruleLongMethodsRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#BarcodeList #shortestInstructionFor: #false)) #'2026-12-05T18:21:41.9502+01:00') )
]

{ #category : 'code-critics' }
ManifestAdventOfCode2026 class >> ruleReCollectionAtCollectionSizeRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#BarcodeListTest #testGetReadableColorsForBarcode #false)) #'2026-12-04T21:50:18.960648+01:00') )
]
