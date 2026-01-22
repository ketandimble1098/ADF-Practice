source(output(
		Prop_0 as string,
		trans_id as string,
		account_id as string,
		type as string,
		operation as string,
		amount as string,
		balance as string,
		k_symbol as string,
		bank as string,
		account as string,
		year as string,
		month as string,
		day as string,
		fulldate as string,
		fulltime as string,
		fulldatewithtime as string
	),
	allowSchemaDrift: true,
	validateSchema: false,
	ignoreNoFilesFound: false) ~> source1
source1 derive(filename = ('transactions'+year+ '.csv')) ~> derivedColumn1
derivedColumn1 sink(allowSchemaDrift: true,
	validateSchema: false,
	input(
		Date as string,
		Open as string,
		High as string,
		Low as string,
		Close as string,
		Volume as string,
		{Adj Close} as string
	),
	rowUrlColumn:'filename',
	umask: 0022,
	preCommands: [],
	postCommands: [],
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true) ~> sink1