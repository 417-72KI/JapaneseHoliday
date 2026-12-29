ver = 1.2.1

.SILENT:
.PHONY: test release crawl

test:
	CRAWLING=1 swift test

release:
	scripts/release.sh ${ver}

crawl:
 	CRAWLING=1 swift run

lint:
	CRAWLING=1 swift package swiftlint --quiet | grep -v '^warning: ' || [ $$? == 1 ]

format:
	CRAWLING=1 swift package swiftlint --quiet --fix | grep -v '^warning: ' || [ $$? == 1 ]
