# Assignment 8: Building a Family Tree in Prolog

This project uses Prolog facts and rules to model a family tree. The program infers child, grandparent, sibling, and cousin relationships from parent facts. Recursive rules support queries about ancestors and descendants across multiple generations.

## Assignment files

| File | Contents |
| --- | --- |
| `family_tree.pl` | Family facts and relationship rules |
| `Sample_Queries.txt` | Sample queries and expected results |
| `Assignment_8_Family_Tree_APA7.docx` | Single-document submission with the implementation report, APA 7 references, complete source code, and sample queries |

## Running the program

1. Install [SWI-Prolog](https://www.swi-prolog.org/download/stable).
2. Open a terminal in the directory containing `family_tree.pl` and run:

   ```sh
   swipl -s family_tree.pl
   ```

3. At the `?-` prompt, enter a query from the guide. End each query with a period and press Enter. If prompted for another solution, type `;`.

For example, this query returns Arthur's descendants as a sorted list without duplicates.

```prolog
?- setof(X, descendant(X, arthur), Descendants).
Descendants = [ava, emma, liam, linda, mia, noah, olivia, robert].
```

## Verification

All 12 sample queries were run in SWI-Prolog and matched their expected results. The examples include a descendant search across three generations, a grandparent query that fails across three generations, and both successful and unsuccessful cousin queries.

## GitHub repository

[Assignment-8-Family-Tree-Prolog](https://github.com/pchalla76924/Assignment-8-Family-Tree-Prolog)
