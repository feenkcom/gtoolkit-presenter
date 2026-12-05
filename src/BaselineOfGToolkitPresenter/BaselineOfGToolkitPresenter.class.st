Class {
	#name : #BaselineOfGToolkitPresenter,
	#superclass : #BaselineOf,
	#category : #BaselineOfGToolkitPresenter
}

{ #category : #baseline }
BaselineOfGToolkitPresenter >> baseline: spec [
	<baseline>
	spec for: #'common' do: [
		spec
			baseline: 'Brick' with: [
				spec repository: 'github://feenkcom/Brick:v0.9.208/src' ].
		spec
			baseline: 'GToolkit4Pharo' with: [
				spec repository: 'github://feenkcom/gt4pharo:v0.7.390/src' ].
		spec
			baseline: 'GToolkitExamplesCommandLine' with: [
				spec repository: 'github://feenkcom/gtoolkit-examples:v0.8.157/src' ].

		spec package: 'GToolkit-Presenter' with: [
			spec requires: #(#GToolkitExamplesCommandLine #Brick) ].
		spec package: 'GToolkit-Explainer' with: [
			spec requires: #(#Brick #GToolkit4Pharo #'GToolkit-Presenter') ].
		spec package: 'GToolkit-Presenter-Examples' with: [
			spec requires: #(#'GToolkit-Presenter') ].
	]
]
