source(output(
		employee_id as integer,
		department_id as integer,
		name as string,
		age as integer,
		gender as string,
		salary as integer,
		hire_date as string
	),
	allowSchemaDrift: true,
	validateSchema: false,
	ignoreNoFilesFound: false) ~> source1
source1 alterRow(upsertIf(1==1)) ~> upsertalterRow1
upsertalterRow1 sink(allowSchemaDrift: true,
	validateSchema: false,
	input(
		employee_id as integer,
		department_id as integer,
		name as string,
		age as integer,
		gender as string,
		salary as integer,
		hire_date as string,
		fileName as string
	),
	deletable:false,
	insertable:false,
	updateable:false,
	upsertable:true,
	keys:['employee_id'],
	format: 'table',
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true,
	errorHandlingOption: 'stopOnFirstError',
	mapColumn(
		employee_id,
		department_id,
		name,
		age,
		gender,
		salary,
		hire_date
	)) ~> sink1