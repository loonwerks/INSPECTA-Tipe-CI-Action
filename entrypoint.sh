#!/bin/bash -l


echo "sysmlv2-files: $1"
echo "sourcepaths: $2"
echo "exclude-sourcepaths: $3"
echo "parseable-messages: $4"
echo "outputfile: $5"

# Capture the version of Sireum used for this run
sireum --version

runCommand=(sireum hamr sysml tipe)

if [[ -n $2 ]]; then
	sourcePaths=$(echo $2 | jq -r 'join(",")')
	if [[ -n $sourcePaths ]]; then
		runCommand+=(--sourcepath $sourcePaths)
	fi
fi

if [[ -n $3 ]]; then
	excludeSourcePaths=$(echo $2 | jq -r 'join(",")')
	if [[ -n $excludeSourcePaths ]]; then
		runCommand+=(--exclude $excludeSourcePaths)
	fi
fi
if [ "XX $4" = "XX true" ]; then
	runCommand+=(--parseable-messages)
fi

# SysMLv2 files
runCommand+=($(echo $1 | jq -r 'join(" ")'))

outputFile="tipe-check.out"
if [[ -n $5 ]]; then
	outputFile=$5
fi

echo "run command: ${runCommand[@]}" 

"${runCommand[@]}" >> "$outputFile" 2>&1

! grep sysml ${outputFile}
EXIT_CODE=$?

cat $outputFile

echo "timestamp=$(date)" >> $GITHUB_OUTPUT
echo "status=${EXIT_CODE}" >> $GITHUB_OUTPUT
echo "status-messages=$(cat ${outputFile} | jq -R -s '.')" >> $GITHUB_OUTPUT

echo "exit code: $EXIT_CODE"
