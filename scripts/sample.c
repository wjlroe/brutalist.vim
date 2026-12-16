#include <stdbool.h>
#include <stdio.h>
#include <string.h>

#define MAX_WORDS 64

/* A word and the number of times it appears. */
struct word {
	const char *text;
	size_t count;
};

static struct word words[MAX_WORDS];
static size_t nwords;

/* Count text once more. Returns false if the table is full. */
static bool
add(const char *text)
{
	for (size_t i = 0; i < nwords; i++) {
		if (strcmp(words[i].text, text) == 0) {
			words[i].count++;
			return true;
		}
	}
	if (nwords == MAX_WORDS)
		return false;
	words[nwords++] = (struct word){ text, 1 };
	return true;
}

int
main(int argc, char **argv)
{
	for (int i = 1; i < argc; i++) {
		if (!add(argv[i])) {
			fprintf(stderr, "too many words\n");
			return 1;
		}
	}

	// Print each word in the order it was first seen
	for (size_t i = 0; i < nwords; i++)
		printf("%4zu\t%s\n", words[i].count, words[i].text);
	return 0;
}
