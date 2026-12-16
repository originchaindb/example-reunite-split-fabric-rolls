# Reunite split fabric rolls

**Textile dyeing** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3205) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#reunite-split-fabric-rolls)

**Can we find more of the same colour batch?** A curtain maker runs short of fabric. The colour name on a label can hide small differences between dye batches.

Look at the lot stamp on the first roll. Find another stamp that matches and leave the starting roll out of the search.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-reunite-split-fabric-rolls.git
cd example-reunite-split-fabric-rolls
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | lot | metres |
| --- | --- | --- |
| A | D1 | 7 |
| B | D2 | 12 |
| C | D1 | 8 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.rolls` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, lot
FROM unishop.rolls
WHERE id = 'A';
```

Roll A carries the stamp D one. Copy that clue onto your search card.

### 2. Answer the question

```sql
SELECT a.id, b.id, b.metres
FROM unishop.rolls a
JOIN unishop.rolls b ON a.lot = b.lot
WHERE a.id = 'A'
AND b.id <> a.id;
```

Join on the lot and exclude A itself. Roll C offers eight more metres from the same batch.

```json
[
  {
    "a.id": "A",
    "b.id": "C",
    "b.metres": 8
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Try starting at B. A lone roll should have no partner, even though it matches itself.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
