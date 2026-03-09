#!/bin/bash

totalLogs=$(grep -c "" ./common_log)
suxxLogs=$(grep -c " 200 " ./common_log)
suxxLogsPerCem=$(($suxxLogs * 100 / $totalLogs ))
crawlerLogs=$(grep -i -c "bot\|crawler\|spider" ./common_log)
crawlerLogsPerCem=$(($crawlerLogs * 100 / $totalLogs ))

echo "$suxxLogs/$totalLogs ($suxxLogsPerCem%) requests succeeded (200 OKs)"

echo "$crawlerLogs/$totalLogs ($crawlerLogsPerCem%) requests were made by crawlers"
echo "$suxxLogsPerCem"

sleep 1
echo "$(grep -c "" ./common_log)"

echo "$(grep -c " 200 " ./common_log)"

echo -e "Crawler logs: $crawlerLogs \nPercentage: $crawlerLogsPerCem"

sleep 1 

logs="$(grep -i -c -E '\+http.*bot.*\)' ./common_log)"

echo "$logs"

topThree=$(grep -i -E '\+http.*bot.*\)' ./common_log | \
	cut -d '"' -f6 | \
	sort | \
	uniq -c | \
	sort -rn | \
	head -3)

echo "Top 3 crawlers"
echo "$topThree"

topThreeHTTP=$(grep -i -E '\+http.*bot.*\)' ./common_log | \
	cut -d '"' -f6 | \
	grep -o 'http[^(]*' | \
	sort | \
	uniq -c | \
	sort -rn | \
	head -3 | \
	while read count url; do
	    printf "    %4d %s\n" $count "$url"
	done)

echo "Top 3 crawlers HTTPs"
echo "$topThreeHTTP"
