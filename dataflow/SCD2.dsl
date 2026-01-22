source(output(
		user_id as string,
		{subscription } as string,
		price as string,
		{location } as string,
		pincode as string
	),
	allowSchemaDrift: true,
	validateSchema: false,
	ignoreNoFilesFound: false) ~> scdsource
source(output(
		user_id as string,
		{subscription } as string,
		price as string,
		{location } as string,
		pincode as string,
		isactive as string
	),
	allowSchemaDrift: true,
	validateSchema: false,
	ignoreNoFilesFound: false) ~> tgtsource
scdsource derive(hash = md5(user_id,{subscription },price,{location },pincode)) ~> srchashderivedColumn1
tgtsource derive(hash = md5(user_id,{subscription },price,{location },pincode)) ~> srctgtderivedColumn1
srchashderivedColumn1, srctgtderivedColumn1 exists(srchashderivedColumn1@hash == srctgtderivedColumn1@hash,
	negate:true,
	broadcast: 'auto')~> doesnotexists1
doesnotexists1 derive(is_active = 1) ~> isActivederivedColumn1
isActivederivedColumn1 select(mapColumn(
		user_id,
		{subscription },
		price,
		{location },
		pincode,
		is_active
	),
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true) ~> select1
srctgtderivedColumn1, srchashderivedColumn1 exists(tgtsource@user_id == scdsource@user_id,
	negate:false,
	broadcast: 'auto')~> exists1
exists1, srchashderivedColumn1 exists(srctgtderivedColumn1@hash == srchashderivedColumn1@hash,
	negate:true,
	broadcast: 'auto')~> exists2
exists2 derive(isactive = 0) ~> isinactivederivedColumn1
isinactivederivedColumn1 alterRow(updateIf(true())) ~> updaterowalterRow1
updaterowalterRow1 select(mapColumn(
		user_id,
		{subscription },
		price,
		{location },
		pincode,
		isactive
	),
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true) ~> select2
select1 sink(allowSchemaDrift: true,
	validateSchema: false,
	input(
		user_id as string,
		{subscription } as string,
		price as string,
		{location } as string,
		pincode as string,
		isactive as string
	),
	umask: 0022,
	preCommands: [],
	postCommands: [],
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true,
	partitionBy('hash', 1)) ~> scdsink1
select2 sink(allowSchemaDrift: true,
	validateSchema: false,
	input(
		user_id as string,
		{subscription } as string,
		price as string,
		{location } as string,
		pincode as string,
		isactive as string
	),
	umask: 0022,
	preCommands: [],
	postCommands: [],
	skipDuplicateMapInputs: true,
	skipDuplicateMapOutputs: true,
	partitionBy('hash', 1)) ~> scdsink2