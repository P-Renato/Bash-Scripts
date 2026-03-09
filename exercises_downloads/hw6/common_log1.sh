#!/bin/bash

totalLogs=$(grep -c "" ./common_log)
suxxLogs=$(grep -c " 200 " ./common_log)
suxxLogsPerCem=$(($suxxLogs * 100 / $totalLogs ))
crawlerLogs=$(grep -i -c "bot\|crawler\|spider" ./common_log)
crawlerLogsPerCem=$(($crawlerLogs * 100 / $totalLogs ))

echo "$suxxLogs/$totalLogs ($suxxLogsPerCem%) requests succeeded (200 OKs)"

echo "$crawlerLogs/$totalLogs ($crawlerLogsPerCem%) requests were made by crawlers"

sleep 1 

topThree=$(grep -i -E '\+http.*bot.*\)' ./common_log | \
	cut -d '"' -f6 | \
	sort | \
	uniq -c | \
	sort -rn | \
	head -3)

topThreeHTTP=$(echo "$topThree" | while read count agent; do
            url=$(echo "$agent" | grep -o 'http[^)]*')
	    printf "    %4d %s\n" $count "$url"
	done)

echo "Top 3 crawlers HTTPs"
echo "$topThreeHTTP"

sleep 1
echo "=========================="

topThreeCourses=$(grep -i -E '\+http.*bot.*\)' ./common_log | \
	

