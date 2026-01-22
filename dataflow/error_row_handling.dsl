source(output(
		employee_id as short,
		department_id as short,
		name as string,
		age as short,
		gender as string,
		salary as integer,
		hire_date as string
	),
	allowSchemaDrift: true,
	validateSchema: false,
	ignoreNoFilesFound: false) ~> source1
source1 split(isNull(toDate(hire_date, 'dd-MM-yyyy')),
	disjoint: false) ~> conditionalsplit1@(errorRow, goodRow)
conditionalsplit1@errorRow derive(filename = 'emp_new.csv') ~> derivedColumn1
conditionalsplit1@goodRow derive(filename = 'emp_new.csv') ~> derivedColumn2
derivedColumn1 sink(allowSchemaDrift: true,
	validateSchema: false,
	input(
		employee_id as integer,
		department_id as integer,
		name as string,
		age as integer,
		gender as string,
		salary as integer,
		hire_date as date,
		fileName as string
	),
	deletable:false,
	insertable:true,
	updateable:false,
	upsertable:false,
	format: 'table',
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true,
	errorHandlingOption: 'stopOnFirstError') ~> sink1
derivedColumn2 sink(allowSchemaDrift: true,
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
	insertable:true,
	updateable:false,
	upsertable:false,
	format: 'table',
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true,
	errorHandlingOption: 'stopOnFirstError') ~> sink2