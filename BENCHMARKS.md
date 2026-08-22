# Performance benchmarks

Run benchmarks with:

```sh
TERM=xterm-256color mops bench
```

Saved results are committed under `.bench/`.

## Notification batch collection

At 10,000 items on moc 1.8.2:

| Collection | Build and convert instructions | Garbage collected |
| --- | ---: | ---: |
| `Buffer` | 3,392,685 | 78.96 KiB |
| Core `List` | 4,987,367 | 84.35 KiB |
| Core `PureList` | 2,533,993 | 351.91 KiB |

`PureList` uses about 25% fewer instructions than `Buffer`, but creates about 4.5 times as much garbage because preserving append order requires a reverse before array conversion. Core `List` is worse than `Buffer` on both measured dimensions. Subscriber retains `Buffer` for notification backlog and confirmation batching to control allocation and garbage-collection pressure.
