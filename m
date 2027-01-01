Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768975;
	b=xHxvUqrLAGDXGaL2YR/o2oYlGRvSs3umA3gRyUNRKt6h8iYIFkyuaLUZRG2ktUNqHlrK
	 zVK6sjqdsUCxiFb7LVBAS2jzvuDFLow7fbNISwovQ+5UJo9DzKbuKJnbEfcwiXtWTqETB
	 uR8iSDv+Al+gmO9a+i5Jglkn3Cko2q3roY/Yp3jBJ7wtSofk6XAllgBUvfTDVxXc5+32c
	 oxXEL+Hzi9FGm0RFU8PRN04k0ixgurWq9Tk6U8n8mZ6hue4ZS7dTCSI44VX/m4dEipshC
	 6EbXCj+GIcfvE2o/JWrRx0HwMU4ogP0Ba88rtrnqUnEGOtUHhlDdLgDp/8CtNve8mag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768975;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/UHd0LhWrrf+hBQsR/3Q9TOxQyaD6TyQgY7/1A5J8aE=;
	b=0fXywag2Bp9YxhhyDC8A+IupDf1L8ZVCUfrBnf50M67ShP66snwVYTSXujsRacVtsTFR
	 eBcR3zqe5S1Ekx1s/X/weKMpaOhfoVn/1mqwP9jOG3R77UwFWmGSJ/Ynq6k3mGsyWfjuA
	 tIO6aQ6l/jhcbKXXa0Fa/ce7JARATQ70KJfqi3kNamlZgtjQvgZDB26JXRdvhRuKXHvj7
	 EoYh1WANmv9Ca8D4ldqqgIQEF+gjdECt2nP9bDt7wa1CmTeQWPylbxhpSP3VXQ6KXXx89
	 NzvyaTkRvgvMeQinh6TNm8qZfIMgggsbf5ract3vmftF62MU9g7xVzsGWYztF5kfy3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXVGHXj2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E6F606A683;
	Fri,  1 Jan 2027 02:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fXVGHXj2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF691F000C4;
	Fri,  1 Jan 2027 02:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798768975;
	bh=/UHd0LhWrrf+hBQsR/3Q9TOxQyaD6TyQgY7/1A5J8aE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fXVGHXj2fNpBBZ135gNTgSMyZAs3kJ63+df52VHHQgofNFc5izaapEVckp4F5S5Ny
	 gtxDrJfrDKRMu/i4jApQqVS1gUlkUIPuOLvYf2T4zINZREMRL5Y9BliWTME9B0RWNs
	 m5SaOuUIp87W1U9Yo2vDBeLXrMq0wzSL87nFy6c6pjNtSL42r4DvLk/+jLfdKkpTaX
	 m5F2mI64uxtbCgKALJqzu0UouqHcdUcYTi4NmwfAMM4OrRfhjuwN4cNGAgSyTYVSdw
	 yEieZd3hTaMLZX7O1H8K9Yu9EcFNzl7bu8rrV/fupfvWdwWDk6BGCjmsyp5jKU3/99
	 3gVX2XNCnmFrw==
Subject:
 Re: [PATCH net v2] net: count qdisc transmits in the tunnel recursion level
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, dsahern@kernel.org, idosch@nvidia.com,
 andrew+netdev@lunn.ch, horms@kernel.org, bigeasy@linutronix.de,
 linux-rt-devel@lists.linux.dev, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Fri, 01 Jan 2027 02:02:53 +0000
Message-ID: <179876897398.2435140.13794463831962341211@kernel.org>
In-Reply-To: <20261229140131.731-1-sbfmt06@gmail.com>
References: <20261229140131.731-1-sbfmt06@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The nest level belongs to the CPU (or, on PREEMPT_RT, the
  task) that runs the qdisc, not to the packet.
- [Low] The permanent changelog under-reports the behaviour change.
- [Low] The commit message says net_tx_action() also counts the device
  'so that the limit does not depend on where the qdisc runs'.
- [Low] The documentation and diagnostics attached to the tunnel
  recursion check no longer match what it measures.

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the comment
  above IP_TUNNEL_RECURSION_LIMIT (include/net/ip_tunnels.h:30-34) says…

--

net: count qdisc transmits in the tunnel recursion level

This commit adds a qdisc_nest counter that is raised around __dev_xmit_skb()
in __dev_queue_xmit() and around qdisc_run() in net_tx_action(). The tunnel
recursion checks in iptunnel_xmit() and ip6tunnel_xmit() now use the sum of
this counter and the existing recursion counter, so that stacked devices with
a qdisc can no longer overflow the stack before the tunnel limit is reached.

> net_tx_action() starts on another stack, but count the device there as
> well, so that the limit does not depend on where the qdisc runs.

[Severity: Low]
Is this statement accurate for a chain of devices?

When a qdisc in the middle of a tunnel chain runs from net_tx_action() in
net/core/dev.c, the levels accumulated above it are gone and counting
restarts at one.

With four nested gretap devices and direct qdisc runs, the tunnel checks see
levels 1, 3, 5 and 7, so the fourth tunnel drops the packet.

If __qdisc_run() exhausts its quota on the second device and calls
__netif_schedule(), that qdisc runs from net_tx_action() instead. The second,
third and fourth tunnels then see 1, 3 and 5, and the packet passes.

The stack is still safe in that case, but could the changelog say that the
limit applies per execution stack?

> A tunnel device with a qdisc now counts like one without. So three gretap
> devices with their default qdisc can be nested, like three without a qdisc.
> So far, it was six.

[Severity: Low]
Should this paragraph also cover tunnels with other qdisc devices in between?

With the new check in iptunnel_xmit() and ip6tunnel_xmit(), setups with fewer
than four tunnels are affected too:

  - one VLAN with a qdisc between gretap devices with their default qdisc:
    the tunnel checks see 1, 4 and 7, so the third tunnel drops the packet

  - three VLANs with a qdisc between two gretap devices: the second tunnel
    sees 6 and drops the packet

Before this patch the qdisc devices were not counted, so these packets passed.

This is described only below the '---' line ("or fewer with other devices with
a qdisc in between, worked so far and are dropped now"), as is the added
per-CPU increment and decrement on each qdisc transmit. That text is discarded
when the patch is applied, and the patch is tagged for stable.

Could both notes be moved into the commit message?

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415edb..087eb14a5c770 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -5069,7 +5069,12 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
>  
>  	trace_net_dev_queue(skb);
>  	if (q->enqueue) {
> +		/* The qdisc may call the driver directly. Count this level, so
> +		 * that tunnels stacked below see how deep they really are.
> +		 */
> +		dev_xmit_qdisc_nest_inc();
>  		rc = __dev_xmit_skb(skb, q, dev, txq);
> +		dev_xmit_qdisc_nest_dec();
>  		goto out;
>  	}

[Severity: Medium]
Can this drop packets from an unrelated, shallow sender that shares the qdisc?

The nest level belongs to the CPU (or the task on PREEMPT_RT) that runs the
qdisc, not to the packet. __dev_xmit_skb() can reach __qdisc_run() in
net/sched/sch_generic.c, which also transmits packets queued by other CPUs:

	while (qdisc_restart(q, &packets, quota)) {
		quota -= packets;

iptunnel_xmit() and ip6tunnel_xmit() then check those packets against the
depth of the CPU that owns the qdisc.

For example, with gretap1 to gretap4 nested and using their default qdiscs:

CPU A
  sends through gretap1 and reaches the gretap4 qdisc at level 7

CPU B
  sends directly to gretap4, where its own level would be 1
  finds the qdisc already running, so it only enqueues the packet

CPU A
  __qdisc_run() dequeues the packet from CPU B
    iptunnel_xmit()
      dev_xmit_nest_level() is 7, so the packet is dropped with
      SKB_DROP_REASON_RECURSION_LIMIT

Before this patch the level at that point was 3, and the packet passed.

It also looks possible when both flows are valid on their own. Suppose CPU A
passes two gretap devices and then a bridge with a qdisc, at level 5, and
leaves through a physical port. CPU B sends through the same bridge to a
gretap port, where its own level would be 2.

If CPU A dequeues the packet from CPU B, the check sees 6 and drops it. Before
this patch it saw 2.

The recursion counter was already attributed to the CPU running the qdisc, but
does adding qdisc_nest make the limit reachable this way at ordinary nesting
depths? This comes from reading the code and was not reproduced.

[ ... ]

> diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
> index 6c2855adff289..1c9d0889a8672 100644
> --- a/net/ipv4/ip_tunnel_core.c
> +++ b/net/ipv4/ip_tunnel_core.c
> @@ -58,7 +58,7 @@ void iptunnel_xmit(struct sock *sk, struct rtable *rt, struct sk_buff *skb,
>  	struct iphdr *iph;
>  	int err;
>  
> -	if (unlikely(dev_recursion_level() > IP_TUNNEL_RECURSION_LIMIT)) {
> +	if (unlikely(dev_xmit_nest_level() > IP_TUNNEL_RECURSION_LIMIT)) {
>  		if (dev) {
>  			net_crit_ratelimited("Dead loop on virtual device %s (net %llu), fix it urgently!\n",
>  					     dev->name, dev_net(dev)->net_cookie);

[Severity: Low]
Do the comments and messages around this check still match what it measures?

dev_xmit_nest_level() also counts every device whose qdisc runs through
__dev_queue_xmit() or net_tx_action(), so the check in iptunnel_xmit() and
ip6tunnel_xmit() can now fire for a short stack of devices without any loop.

One gretap, three VLANs with pfifo and a second gretap give level 6 at the
second tunnel. The packet is then dropped with the "Dead loop on virtual
device" message, although no loop exists.

The comment above IP_TUNNEL_RECURSION_LIMIT in include/net/ip_tunnels.h still
describes a tunnel-only limit for routing loops:

/* Recursion limit for tunnel xmit to detect routing loops.
 * Unlike XMIT_RECURSION_LIMIT (8) used in the no-qdisc path, tunnel
 * recursion involves route lookups and full IP output, consuming much
 * more stack per level, so a lower limit is needed.
 */

The kernel-doc of SKB_DROP_REASON_RECURSION_LIMIT in
include/net/dropreason-core.h also describes only a dead loop.

The wording was already loose for noqueue devices, but could it be updated to
describe a combined transmit nesting limit?

[Severity: Low]
This is a pre-existing issue, but is the same comment above
IP_TUNNEL_RECURSION_LIMIT in include/net/ip_tunnels.h also inaccurate for
CONFIG_KASAN builds?

It gives XMIT_RECURSION_LIMIT as 8 and says that the tunnel limit is lower.
include/linux/netdevice.h has:

#ifdef CONFIG_KASAN
#define XMIT_RECURSION_LIMIT	4
#else
#define XMIT_RECURSION_LIMIT	8
#endif

IP_TUNNEL_RECURSION_LIMIT is 5 in all configurations, so with CONFIG_KASAN
enabled the tunnel limit is the higher of the two.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229140131.731-1-sbfmt06%40gmail.com
