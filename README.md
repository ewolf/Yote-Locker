# Yote-Locker

A small exclusive lock built on a lock file and `flock`, used by [Yote-RecordStore](https://github.com/ewolf/Yote-RecordStore) (and so
Yote-ObjectStore) to let several processes safely share one data directory.

## Synopsis

```perl
use Yote::Locker;

my $locker = Yote::Locker->new( "/path/to/data/LOCK" );  # creates the file if needed; starts locked

# ... critical section ...
$locker->unlock;

$locker->lock;           # blocks until the lock is free
if ($locker->is_locked) { ... }
$locker->unlock;
```

## Methods

| Method | What it does |
|---|---|
| `new($lockfile)` | Opens (creating if needed) the lock file and takes an exclusive lock. Dies if it can't. |
| `lock` | Takes the exclusive lock, blocking until it's available. Returns immediately if already held. |
| `unlock` | Releases the lock and closes the file handle. |
| `is_locked` | True while this object holds the lock. |

The lock is released when the object goes out of scope.

## Notes

- `flock` locks are advisory: they only coordinate processes that also use them.
- Exclusive locks only; there is no shared or read lock.
- `flock` may not work across network filesystems such as NFS.

Part of the Yote stack. See [yapi-server](https://github.com/ewolf/yapi-server).

## License

Artistic License 2.0. See [LICENSE](LICENSE).
