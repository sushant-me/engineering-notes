**A stream is cancelled by a single four-byte `RST_STREAM` frame carrying the same stream id as the `HEADERS` frame, which is the whole asymmetry behind Rapid Reset; the frames can be built by hand and read back with `text2pcap` and `tshark`.**

```bash
python3 -c 'f=bytes.fromhex("505249202a20485454502f322e300d0a0d0a534d0d0a0d0a" "000000040000000000" "00000101050000000182" "00000403000000000100000008");print("\n".join("%06x %s"%(i," ".join("%02x"%b for b in f[i:i+16])) for i in range(0,len(f),16)))' > /tmp/h2.txt
text2pcap -q -T 40000,80 /tmp/h2.txt /tmp/h2.pcap
tshark -r /tmp/h2.pcap -Y http2 -T fields -e http2.type -e http2.streamid -e http2.rst_stream.error
```

`tshark` prints `4,1,3` for `http2.type` and `8` for `http2.rst_stream.error` on stream `1`: SETTINGS, HEADERS, then a CANCEL reset that ends a stream the peer had already accepted — the ratio of type `3` to type `1` frames is the counter worth alerting on.
Failure looks like types `4,1` with no `3` (no cancellation in the capture), or no HTTP/2 dissection at all when the client preface is missing from the stream, since resets are only counted once the connection has parsed as HTTP/2.
