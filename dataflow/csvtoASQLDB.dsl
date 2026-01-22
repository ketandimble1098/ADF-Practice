source(output(
		{ID   Name               City           } as string
	),
	allowSchemaDrift: true,
	validateSchema: false,
	ignoreNoFilesFound: false) ~> source1
source1 derive(ID = substring({ID   Name               City           }, 1, 5),
		Name = substring({ID   Name               City           }, 6, 19),
		City = substring({ID   Name               City           }, 25, 15)) ~> derivedColumn1
derivedColumn1 select(mapColumn(
		ID,
		Name,
		City
	),
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true) ~> select
select sink(allowSchemaDrift: true,
	validateSchema: false,
	input(
		ID as integer,
		Name as string,
		City as string
	),
	deletable:false,
	insertable:true,
	updateable:false,
	upsertable:false,
	format: 'table',
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true,
	errorHandlingOption: 'stopOnFirstError') ~> sink1