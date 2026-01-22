source(output(
		EMPLOYEE_ID as short,
		FIRST_NAME as string,
		LAST_NAME as string,
		EMAIL as string,
		PHONE_NUMBER as string,
		HIRE_DATE as string,
		JOB_ID as string,
		SALARY as short,
		COMMISSION_PCT as short,
		MANAGER_ID as short,
		DEPARTMENT_ID as short
	),
	allowSchemaDrift: true,
	validateSchema: false,
	ignoreNoFilesFound: false) ~> employeesource
source(output(
		DEPARTMENT_ID as short,
		DEPARTMENT_NAME as string,
		MANAGER_ID as short,
		LOCATION_ID as short
	),
	allowSchemaDrift: true,
	validateSchema: false,
	ignoreNoFilesFound: false) ~> departmentsource
employeesource, departmentsource join(employeesource@DEPARTMENT_ID == departmentsource@DEPARTMENT_ID,
	joinType:'inner',
	matchType:'exact',
	ignoreSpaces: false,
	broadcast: 'auto')~> join1
join1 aggregate(groupBy(JOB_ID,
		DEPARTMENT_NAME),
	salary = sum(SALARY)) ~> aggregate1
aggregate1 sink(allowSchemaDrift: true,
	validateSchema: false,
	umask: 0022,
	preCommands: [],
	postCommands: [],
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true) ~> sink1