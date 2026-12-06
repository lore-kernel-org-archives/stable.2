Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516594;
	b=kSxXvDF2s5fNBbPe3tTNapvB/d4BVxX7zoHYzgEKsSMwVehKFhq2hZKcUhXt+WO62PLq
	 zB+X2DKLYNIdGXpzCOFzZuxjC8hfoAOXqqmMpaGca5CRIo3y3dbTKiZ6Mad+gG071Rzzw
	 1jdYeZzvytYhwfwco4ShsWEWQ+tHHMtuSs2/I7F3KY0MCj4LuKRGhEUO6Ob88hKrA/jfk
	 Os+GWrIRCX08jnxm0qnNmMEGNSzNR3gUFqb9cCRbIiuxpDf0J5nQlS+Nuvj78yX85RdFT
	 kRJNpPpy/5/5fz+vWomtYlqoT9XYLbZuHgIWxvfKSmxsl9ffQhHkXz1E7kbS4NOm37Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516594;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NwYva9q4YzRo3+YzaMZ4FkDzkv4U9uHnePaaEpBjOe0=;
	b=xWHOJ30yGIsqz/i/s696Zugy8YA8O1k/6/FQeA+oXCoWjKgWv0O3SDUdPaIyIq4YruBV
	 hgyx5hYWZ/oZsXCKZInesSdh6esGPJvxwaS8lQPRZLqcLO1gvw2MiiwQ56U9ZIvZ828zI
	 bICQZWB5qrnt2lcK22obL2rvRbC4Wnj28dUC+1Z++jZQgiQe4YfTIw9x6RaKQm86B4PLx
	 I8TqlKw2wvqVqCijL/fv6zUdR7Kd2lYMycoYU+GHlaHIKWCwcy0HbKzfnADdDzH8D7XJk
	 NpitqZLSS8GyTwhiOXOxFHni8uA6I/mUiNiLbWtmx0VnSwmbD6nJbSz9f2wpwrjQBHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6gpWszu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDBE606A31F;
	Sun,  6 Dec 2026 00:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6gpWszu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75391F00A07;
	Sun,  6 Dec 2026 00:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796516594;
	bh=NwYva9q4YzRo3+YzaMZ4FkDzkv4U9uHnePaaEpBjOe0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b6gpWszu0w/lF1EqZu8LfACAjbtsMIeNX2KgCPOfFO2wDZk6t+OV4wECRr60yk9EW
	 kpPFseNkQq6h1Vf0cUw96fv+B7Z6YDDCPwRKDKXVMXXtSZGwlzLOewK5SvZVl+PBf+
	 Otp6Vm0mizvJ0J+KIzmb37zp9hm1YwW6YEEWumq9WT71Qrd6Gte/OgPVHpSC0q/pW3
	 9wMIzw+78D/hQojkzCA9M6sdfZPC9DnX2Nk0HuwLnRe23rhN1b+HgxKsQQf+QRQ70o
	 s1T9yDfzHu17bOYEawNgxfHgXg98uf6oYDuYRVoDJpwe7qycNR5sCuI+0mOB/LX6XZ
	 4eO6F1yyAA3iA==
Subject: Re: [PATCH net v3 9/9] selftests: net: verify that IP refuses to
 fragment TLS offload data
From: netdev-bot+sashiko@kernel.org
To: rjethwani@purestorage.com
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, john.fastabend@gmail.com,
 kuba@kernel.org, sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 alice.kernel@fastmail.im, tariqt@nvidia.com
Date: Sun, 06 Dec 2026 00:23:13 +0000
Message-ID: <179651659346.3148.14658504854373290233@kernel.org>
In-Reply-To: <20261204235642.36653-10-rjethwani@purestorage.com>
References: <20261204235642.36653-10-rjethwani@purestorage.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] test_tls_offload_frag() checks only that the bpftrace binary
  and /sys/kernel/btf/vmlinux exist (lines 1053-1056).
- [Low] In tools/testing/selftests/drivers/net/hw/tls_hw_offload.c, the
  new helper set_pmtudisc_dont() was inserted between…
- [Low] The commit message leaves out information a maintainer or
  backporter needs.
- [Low] print_usage() in tls_hw_offload.c (line 792) documents the new -D
  option as client-only ('Clear DF, letting IP fragment (client)'), the…
- [Low] wait_bpftrace_attached() (tls_hw_offload.py:994-1008) builds fds
  = [stdout, stderr] and processes select()'s ready list in that order.
- [Low] selftests: net: FRAG_BPFTRACE skb pointer reuse race in
  ip_do_fragment()
- [Low] selftests: net: unsorted CONFIG_NETFILTER entries in
  drivers/net/hw/config

--

selftests: net: verify that IP refuses to fragment TLS offload data

This commit adds test_tls_offload_frag(). The test pauses an offloaded TLS
echo and reroutes it onto a small-MTU policy route, on either the NIC or a
macvlan upper. It then uses bpftrace and nftables counters to check that
ip_do_fragment() refuses the marked skbs. It also adds a -D option that
sets IP_PMTUDISC_DONT on the client socket of the C helper, and extends
the drivers/net/hw selftests config.

> selftests: net: verify that IP refuses to fragment TLS offload data
>
> [ ... ]
>
> A stalled echo alone does not prove IP refused fragmentation. Verify
> that TX offload was active, ip_do_fragment() returned -EMSGSIZE for
> the marked skbs, and no fragment reached output or device egress.

[Severity: Low]
Could the commit message name the kernel fix this test depends on?

The -EMSGSIZE return that the bpftrace script checks for comes from "net:
don't fragment skbs that still need device crypto". The only hint in the
patch is the "Without the fix" comment above FRAG_BPFTRACE. The other two
tests in this series both quote the fix they fail without, for example:

  Without "tls: device: don't let the NIC encrypt fallback output again",
  the echo mismatches.

The subject also says "IP", but test_tls_offload_frag() only covers IPv4.
It calls cfg.require_ipver("4"), uses nft "table ip" and "ip frag-off",
and runs the client with -4. The harness never reaches the
IPV6_PMTUDISC_DONT branch of set_pmtudisc_dont().

The patch also adds 13 symbols to the shared drivers/net/hw config
(DEBUG_INFO_BTF, FUNCTION_TRACER, BPF_JIT, NETFILTER_EGRESS, NF_TABLES*,
IP_MULTIPLE_TABLES, INET_DIAG and others). It adds bpftrace, nft and ss as
new tool dependencies too. Would it be worth mentioning these in the
message?

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
> index 9c1c546d36cf6..73cb7a8a7b0f3 100644
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c

[ ... ]

> @@ -254,6 +257,19 @@ static int install_tls_key(int fd, int direction, int cipher)
>   * family and %zone scope IDs in link-local addresses). Returns the fd on
>   * success, -1 on error (with the fd already closed).
>   */
> +static int set_pmtudisc_dont(int fd, int family)
> +{
> +	int val;
> +
> +	if (family == AF_INET6) {
> +		val = IPV6_PMTUDISC_DONT;
> +		return setsockopt(fd, IPPROTO_IPV6, IPV6_MTU_DISCOVER, &val,
> +				  sizeof(val));
> +	}
> +	val = IP_PMTUDISC_DONT;
> +	return setsockopt(fd, IPPROTO_IP, IP_MTU_DISCOVER, &val, sizeof(val));
> +}
> +
>  static int client_connect_tls(void)

[Severity: Low]
Was set_pmtudisc_dont() meant to go above this comment? The block comment
for client_connect_tls() ("Open a TCP connection to server_ip:server_port,
switch to the TLS ULP ... Returns the fd on success, -1 on error (with the
fd already closed)") now sits directly above set_pmtudisc_dont().

set_pmtudisc_dont() returns setsockopt()'s 0/-1 and does not close the fd.
The caller does that. client_connect_tls() is now left without a comment.

[ ... ]

> @@ -818,6 +841,9 @@ int main(int argc, char *argv[])
>  		case 'P':
>  			pause_mid = 1;
>  			break;
> +		case 'D':
> +			pmtudisc_dont = 1;
> +			break;
>  		case 'T':
>  			io_timeout_s = atoi(optarg);
>  			if (io_timeout_s < 1 || io_timeout_s > 120) {

[Severity: Low]
This isn't a bug, but print_usage() marks -D as "(client)", the same as
-P. The server-mode block later in main() warns about and clears the
other client-only options:

	if (is_server) {
		...
		if (pause_mid) {
			printf("warning: -P is ignored in server mode\n");
			pause_mid = 0;
		}
	}

Should -D get the same "ignored in server mode" warning? At the moment
"server -D" is accepted without any message.

> diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> index e1382cee8dd13..a937ec979a7bf 100755
> --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py

[ ... ]

> @@ -873,6 +894,240 @@ def test_tls_offload_upper_reroute(cfg):

[ ... ]

> +def wait_bpftrace_attached(trace, timeout=30):
> +    """Wait until bpftrace reports its probes attached, on either pipe."""
> +    fds = [trace.proc.stdout.fileno(), trace.proc.stderr.fileno()]
> +    deadline = time.monotonic() + timeout
> +    seen = b""
> +    while b"attached_probes" not in seen and b"Attaching " not in seen:
> +        left = deadline - time.monotonic()
> +        rlist = select.select(fds, [], [], left)[0] if left > 0 else []
> +        if not rlist:
> +            raise KsftFailEx(f"bpftrace did not attach: {seen!r}")
> +        for fd in rlist:
> +            data = os.read(fd, 4096)
> +            if not data:
> +                raise KsftFailEx(f"bpftrace exited: {seen!r}")

[Severity: Low]
Can this lose bpftrace's error message? Suppose bpftrace writes an error
to stderr and exits before this loop reads it. select() then returns both
fds. stdout is first in fds, so its EOF raises "bpftrace exited: b''"
before the pending stderr data is read.

The exception then leaves the with bkg(...) block. bkg.__exit__() stores
the rest of the output in trace.stderr through _cleanup_quietly(), but
nothing prints it. With fail=False, no CmdExitFailure carries it either.

Would reading every ready fd before raising, or including trace.stderr in
the exception, show the real cause?

[ ... ]

> +def test_tls_offload_frag(cfg, upper):

[ ... ]

> +    require_tls_setup(cfg)
> +    if 'Tx' not in cfg.tls_hw_directions:
> +        raise KsftSkipEx("Fragmentation test requires DUT TLS TX offload")
> +    cfg.require_ipver("4")
> +    cfg.require_cmd("nft")
> +    cfg.require_cmd("bpftrace")
> +    cfg.require_cmd("ss")
> +    if not os.path.exists("/sys/kernel/btf/vmlinux"):
> +        raise KsftSkipEx("Fragmentation test requires CONFIG_DEBUG_INFO_BTF")

[Severity: Medium]
These checks only confirm that the bpftrace binary and vmlinux BTF exist.
FRAG_BPFTRACE also needs fentry/fexit trampoline support, the "args.skb"
syntax, and a traceable ip_finish_output2(). What happens when one of
those is missing?

bpftrace would fail to parse or attach and then exit.
wait_bpftrace_attached() turns that into a test failure:

            if not data:
                raise KsftFailEx(f"bpftrace exited: {seen!r}")

That would happen with an older bpftrace that only accepts "args->" for
fentry probes. I believe "args." arrived around 0.21, but have not
confirmed that. It would also happen on an arch without ftrace direct-call
trampolines. Either way the result is a failure rather than a skip. Every
other missing prerequisite in this function raises KsftSkipEx.

netpoll_basic.py also fails when bpftrace fails, but it only uses a plain
kprobe.

Would it make sense to treat a bpftrace startup failure as KsftSkipEx, or
to check for fentry support up front?

[ ... ]

> @@ -873,6 +894,240 @@ def test_tls_offload_upper_reroute(cfg):
>                      f"({sent} bytes)")
>  
>  
> +def client_mss(peer, port):
> +    """The MSS the test client's established socket sizes segments by.
> +
> +    -O prints one line per socket. Not finding exactly one is a test
> +    failure; ss not reporting the MSS of the one found is a skip.
> +    """
> +    out = cmd(f"ss -tinHO state established dst {peer} "
> +              f"dport = :{port}").stdout
> +    socks = [line for line in out.splitlines() if line.strip()]
> +    if len(socks) != 1:
> +        raise KsftFailEx(f"Expected one client socket to port {port}, "
> +                         f"found {len(socks)}: {out.strip()!r}")
> +    # Not advmss: or rcvmss:.
> +    found = re.search(r"\bmss:(\d+)", socks[0])
> +    if not found:
> +        raise KsftSkipEx(f"ss reports no mss: for the client socket: "
> +                         f"{socks[0].strip()!r}")
> +    return int(found.group(1))
> +
> +
> +def frag_reroute(cfg, port, dev):
> +    """Reroute the connection onto a small-MTU route without TCP noticing.
> +
> +    TCP keeps sizing segments for the socket's route, but the route chain
> +    re-runs the lookup (ip_route_me_harder()) after marking the skb, so
> +    each segment leaves through the policy route and exceeds its MTU. A
> +    full segment is the MSS plus at least 40 bytes of headers, so an MTU
> +    of at most the MSS is below it whatever the path the connection
> +    started on.
> +    """
> +    peer = cfg.remote_addr_v["4"]
> +    mtu = min(FRAG_MTU, client_mss(peer, port))
> +    if mtu < 68:
> +        raise KsftSkipEx(f"MSS {mtu} leaves no IPv4 MTU below the segments")
> +    ip(f"route add {peer}/32 dev {dev} mtu {mtu} table {FRAG_RT_TABLE}")
> +    defer(ip, f"route del {peer}/32 dev {dev} table {FRAG_RT_TABLE}")
> +    # "create" fails if the table exists, so never delete one we do not own.
> +    cmd(f"nft create table ip {FRAG_NFT_TABLE}")
> +    defer(cmd, f"nft delete table ip {FRAG_NFT_TABLE}")
> +    cmd(f"nft add chain ip {FRAG_NFT_TABLE} out "
> +        "{ type route hook output priority mangle ; }")
> +    cmd(f"nft add rule ip {FRAG_NFT_TABLE} out ip daddr {peer} "
> +        f"tcp dport {port} meta mark set {FRAG_MARK}")
> +
> +
> +def frag_count_egress(dev):
> +    """Count the rerouted flow's IPv4 fragments that reach dev.
> +
> +    Egress runs before validate_xmit_skb(), so this also counts fragments
> +    that tls_sw_fallback() or the driver would drop.
> +    """
> +    table = f"netdev {FRAG_NFT_EGRESS_TABLE}"
> +    cmd(f"nft create table {table}")
> +    defer(cmd, f"nft delete table {table}")
> +    cmd(f"nft add counter {table} frags")
> +    cmd(f"nft add chain {table} out "
> +        f"{{ type filter hook egress device {dev} priority 0 ; }}")
> +    cmd(f"nft add rule {table} out meta mark {FRAG_MARK} "
> +        "ip frag-off & 0x3fff != 0 counter name frags")
> +
> +
> +def read_nft_counter(family, table, name):
> +    """Packet count of a named nftables counter."""
> +    out = json.loads(cmd(f"nft --json list counter {family} {table} "
> +                         f"{name}").stdout)
> +    return next(obj["counter"]["packets"] for obj in out["nftables"]
> +                if "counter" in obj)
> +
> +
> +# @ret: ip_do_fragment() return values for rerouted segments. @frags:
> +# their fragments handed to ip_finish_output2(). Without the fix, a
> +# fragment can fail in output() and never reach the egress counter, so
> +# count both. The skb is not dereferenced on return, where it may be
> +# freed. frag_off is read bytewise to avoid a byte swap.
> +FRAG_BPFTRACE = f"""
> +fentry:ip_do_fragment
> +/args.skb->mark == {FRAG_MARK}/
> +{{
> +    @in[(uint64)args.skb] = 1;
> +}}
> +fexit:ip_do_fragment
> +/@in[(uint64)args.skb]/
> +{{
> +    @ret[retval] = count();
> +    delete(@in[(uint64)args.skb]);
> +}}
> +fentry:ip_finish_output2
> +/args.skb->mark == {FRAG_MARK}/
> +{{
> +    $frag_off = args.skb->head + args.skb->network_header + 6;
> +    if ((*(uint8 *)$frag_off & 0x3f) || *(uint8 *)($frag_off + 1)) {{
> +        @frags = count();
> +    }}
> +}}
> +"""
> +
> +
> +def wait_bpftrace_attached(trace, timeout=30):
> +    """Wait until bpftrace reports its probes attached, on either pipe."""
> +    fds = [trace.proc.stdout.fileno(), trace.proc.stderr.fileno()]
> +    deadline = time.monotonic() + timeout
> +    seen = b""
> +    while b"attached_probes" not in seen and b"Attaching " not in seen:
> +        left = deadline - time.monotonic()
> +        rlist = select.select(fds, [], [], left)[0] if left > 0 else []
> +        if not rlist:
> +            raise KsftFailEx(f"bpftrace did not attach: {seen!r}")
> +        for fd in rlist:
> +            data = os.read(fd, 4096)
> +            if not data:
> +                raise KsftFailEx(f"bpftrace exited: {seen!r}")
> +            seen += data
> +
> +
> +def bpftrace_maps(stdout):
> +    """Maps from bpftrace's JSON output, by name without the "@"."""
> +    maps = {}
> +    for line in stdout.splitlines():
> +        try:
> +            obj = json.loads(line)
> +        except ValueError:
> +            continue
> +        if obj.get("type") == "map":
> +            for name, value in obj["data"].items():
> +                maps[name.lstrip("@")] = value
> +    return maps
> +
> +
> +def frag_route_dev(cfg, upper):
> +    """Return the device for the small-MTU route, setting it up if needed."""
> +    if not upper:
> +        return cfg.ifname
> +    setup_macvlan(cfg)
> +    return MACVLAN_IFNAME
> +
> +
> +@ksft_variants([
> +    KsftNamedVariant("same_dev", False),
> +    KsftNamedVariant("upper", True),
> +])
> +@ksft_disruptive
> +def test_tls_offload_frag(cfg, upper):
> +    """IP must not fragment kTLS offload plaintext.
> +
> +    Every rerouted segment must be refused by ip_do_fragment(), and the
> +    connection must stall rather than deliver or corrupt data: the server
> +    must have received nothing beyond the bytes echoed before the pause.
> +    Segments under the MTU, such as a record's tail, can still leave, but
> +    out of order behind a refused one. MTU probing is off, as it would
> +    shrink the MSS and end the stall.
> +    """
> +    require_tls_setup(cfg)
> +    if 'Tx' not in cfg.tls_hw_directions:
> +        raise KsftSkipEx("Fragmentation test requires DUT TLS TX offload")
> +    cfg.require_ipver("4")
> +    cfg.require_cmd("nft")
> +    cfg.require_cmd("bpftrace")
> +    cfg.require_cmd("ss")
> +    if not os.path.exists("/sys/kernel/btf/vmlinux"):
> +        raise KsftSkipEx("Fragmentation test requires CONFIG_DEBUG_INFO_BTF")
> +
> +    peer = cfg.remote_addr_v["4"]
> +    dev = frag_route_dev(cfg, upper)
> +    sysctl_set("net.ipv4.tcp_mtu_probing", 0)
> +    # frag_reroute() fills the table; until then, lookups fall through it.
> +    ip(f"rule add fwmark {FRAG_MARK} lookup {FRAG_RT_TABLE}")
> +    defer(ip, f"rule del fwmark {FRAG_MARK} lookup {FRAG_RT_TABLE}")
> +    frag_count_egress(dev)
> +
> +    port = rand_port()
> +    server_cmd = (f"{cfg.bin_remote} server -p {port} -c 128 -v 1.2 -4 "
> +                  f"-T {FRAG_SERVER_IO_TIMEOUT_S}")
> +    client_cmd = (f"{cfg.bin_local} client -s {peer} -p {port} -c 128 "
> +                  "-v 1.2 -4 -P -D")
> +
> +    tls_before = read_tls_stats()
> +    peer_before = read_tls_stats(host=cfg.remote)
> +    # Both helpers stall and time out, so check their outcome below.
> +    with bkg(["bpftrace", "-f", "json", "-e", FRAG_BPFTRACE],
> +             fail=False) as trace:
> +        wait_bpftrace_attached(trace)
> +        with bkg(server_cmd, host=cfg.remote, exit_wait=True, fail=False,
> +                 timeout=FRAG_SERVER_LIFETIME_S + 15) as server:
> +            wait_port_listen(port, host=cfg.remote)
> +            with bkg(client_cmd, ksft_wait=30, fail=False,
> +                     timeout=FRAG_CLIENT_LIFETIME_S + 15) as client:
> +                frag_reroute(cfg, port, dev)
> +    tls_after = read_tls_stats()
> +    peer_after = read_tls_stats(host=cfg.remote)
> +
> +    dev_tx = stat_diff(tls_before, tls_after, 'TlsTxDevice')
> +    ksft_ge(dev_tx, 1,
> +            comment=f"HW TX offload not engaged (TlsTxDevice={dev_tx})")
> +
> +    maps = bpftrace_maps(trace.stdout)
> +    rets = maps.get("ret", {})
> +    refused = rets.get(str(-errno.EMSGSIZE), 0)
> +    ksft_ge(refused, 1,
> +            comment=f"no rerouted segment was refused by ip_do_fragment() "
> +                    f"(returns: {rets})")
> +    ksft_eq(sum(rets.values()), refused,
> +            comment=f"ip_do_fragment() returned other than -EMSGSIZE for "
> +                    f"rerouted segments (returns: {rets})")
> +    built = maps.get("frags", 0)
> +    ksft_eq(built, 0,
> +            comment=f"ip_do_fragment() passed {built} fragments of rerouted "
> +                    f"segments to ip_finish_output2()")
> +
> +    ksft_in("Resumed", client.stdout,
> +            comment="client never resumed after the reroute")
> +    ksft_not_in("mismatch", client.stdout,
> +                comment="client got a corrupted echo")
> +    stalled = (client.ret == -signal.SIGALRM or
> +               "Resource temporarily unavailable" in client.stdout)
> +    ksft_eq(stalled, True,
> +            comment=f"client did not stall (exit {client.ret}): "
> +                    f"{client.stdout.strip()}")
> +    decrypt_err = stat_diff(peer_before, peer_after, 'TlsDecryptError')
> +    ksft_eq(decrypt_err, 0,
> +            comment=f"peer failed to decrypt (TlsDecryptError={decrypt_err})")
> +    # The server reports its total once its recv times out.
> +    received = re.search(r"Total received: (\d+) bytes", server.stdout)
> +    ksft_eq(received is not None, True,
> +            comment=f"server did not report its total: "
> +                    f"{server.stdout.strip()}")
> +    ksft_eq(int(received.group(1)) if received else None, PAUSED_ECHO_BYTES,
> +            comment="server received data sent after the reroute")
> +
> +    frags = read_nft_counter("netdev", FRAG_NFT_EGRESS_TABLE, "frags")
> +    ksft_eq(frags, 0,
> +            comment=f"offload plaintext was fragmented "
> +                    f"({frags} fragments reached {dev})")
> +
> +
>  def main() -> None:
>      """Set up the DUT/peer environment and run the offload test suites."""
>      with NetDrvEpEnv(__file__, nsim_test=False) as cfg:

[Severity: Low]
Can this attribute the wrong return value to a rerouted segment? @in
is keyed only by the skb address, but ip_do_fragment() always gives
the skb away before it returns. It calls kfree_skb() on the fail path,
which includes the new -EMSGSIZE refusal. It calls consume_skb() on
the slow path, and output() on the frag_list path. The comment above
notes that the skb may be freed by the time fexit runs. Its address
can also have been reused by then.

__ip_queue_xmit() calls ip_local_out() with BHs enabled. Between the
kfree_skb() and the fexit trampoline, another CPU, or a softirq on
this one, can allocate an skb at the same address and send it through
ip_do_fragment(). Suppose that unmarked skb's fexit runs first. It
matches @in, adds its own return value (0 for a successful
fragmentation) to @ret, and deletes the entry. The real -EMSGSIZE
sample is then dropped. The ksft_eq(sum(rets.values()), refused, ...)
check fails even though the kernel behaved correctly. Two marked skbs
sharing an address the same way would collapse into a single @in
entry, and one of their samples would be lost.

This needs concurrent IPv4 fragmentation on the DUT, so it should be
rare. When it does happen, it shows up as a flaky failure that is hard
to explain. Would keying @in by tid, or by tid and skb, instead of the
bare pointer be enough here? Or is there a way to record the outcome
without relying on the address of an skb that has already been freed?

[ ... ]

> diff --git a/tools/testing/selftests/drivers/net/hw/config b/tools/testing/selftests/drivers/net/hw/config
> --- a/tools/testing/selftests/drivers/net/hw/config
> +++ b/tools/testing/selftests/drivers/net/hw/config
> @@ -23,6 +31,11 @@ CONFIG_NET_IPGRE_DEMUX=y
>  CONFIG_NET_IPIP=y
>  CONFIG_NETKIT=y
>  CONFIG_NET_SCH_INGRESS=y
> +CONFIG_NETFILTER=y
> +CONFIG_NETFILTER_EGRESS=y
> +CONFIG_NF_TABLES=m
> +CONFIG_NF_TABLES_IPV4=y
> +CONFIG_NF_TABLES_NETDEV=y
>  CONFIG_SYNC_FILE=y
>  CONFIG_TLS=y
>  CONFIG_TLS_DEVICE=y

[Severity: Low]
This isn't a bug, but the new CONFIG_NETFILTER and
CONFIG_NETFILTER_EGRESS lines land after CONFIG_NET_SCH_INGRESS. The
file is kept sorted. Commit 0e1368a28dd5 ("selftests: drv-net: fix
sort order of makefile and config") fixed it up last time. The order
used is the one that puts CONFIG_NETKIT between CONFIG_NET_IPIP and
CONFIG_NET_SCH_INGRESS. In that order, both new symbols belong ahead
of CONFIG_NET_IPGRE_DEMUX rather than after CONFIG_NET_SCH_INGRESS.
Could they be moved there?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204235642.36653-1-rjethwani%40purestorage.com
