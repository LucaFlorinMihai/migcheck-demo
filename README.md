# migcheck-demo

The database of a small imaginary shop, to show what
[migcheck](https://github.com/LucaFlorinMihai/migcheck) does on a pull request.

**Look at the [open pull request](https://github.com/LucaFlorinMihai/migcheck-demo/pulls).**
It adds two migrations that both look harmless:

| Migration | What it does |
|---|---|
| `0002_add_tracking_number.sql` | Adds an empty column to `orders` |
| `0003_orders_id_bigint.sql` | Changes the type of `orders.id` from `int` to `bigint` |

The second one rewrites the whole table under a lock that blocks reads and
writes. On a laptop with a few hundred rows nobody notices. The workflow assumes
50 million orders in production, runs both migrations on a throwaway Postgres and
writes the result in a comment.

The pull request stays open and its check stays red on purpose.

## Files

- `db/schema.sql`: the schema in production
- `db/migrations/`: the migrations
- `.github/workflows/migcheck.yml`: runs migcheck on every pull request
