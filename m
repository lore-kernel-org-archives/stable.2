Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663107;
	b=FJ6T0iDA/vj7oNlD+A8aoT1IrU1mOqy4VApwTP8K57sQaD89IgFpcsMEXVy1UFPUjo1s
	 UqVIm09MwgTytvDLy3NBFgkr6WXWliZimgsO5T5zQKZzBg4lcl9omKWwwR/+ROY052vg+
	 rfouvUX9qlkjdZ0nQoevfki4FXmv6kTnAdUdV9yvieKoBn+xixhNB+Vb27BRQRi1Eo306
	 dTwSSXv1E1EVdUx+F/BlfZ5lfRIH3//EHlbIXPUrNVIkI68GWUeBfpYj1VFr7Ys4IGMe9
	 65DzgZ7Su8sLy6Hs7uvSX61yDQeWtE+jnwme0RejRhvfhownJY0jzcSRShdrdY5kloA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663107;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=llkLKVuuOjq0hxMcPrLgcR6Z+l/H2EUqadvpn4Pfduo=;
	b=MgPyALYM8QmtyvpBTs3dzMTzuVDoxWxM/8bQC3M9NQdpc96zWNobrmXkEStvVDSYqIrv
	 Fpcx+z/c6UPHQYrG8+/wjIkURq4movteTVmduayqt++l0gffD6AHfVez311FozhEx5QN2
	 B3YgInXjjW/s14+CupVPIxFlXOTCeQMLvJSuudfDZQiuKEtA9vFeGIcoM3SpTFFklhtbc
	 Ozcb18N3v6Oa4ahy5sGBmLbHxwBwHhN0Xr57BmeeIRa+9xfq+uGjLp0JFUj9rKCKc8QPR
	 0lICzvrU0rBd9fkobk/0NMwj7zxMtKoxvdzv13B5JVaQgF6c9CBfhGSvljavxV+grlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nz4GVS8/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3141606A31F;
	Wed, 30 Dec 2026 20:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nz4GVS8/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0EF01F000DA;
	Wed, 30 Dec 2026 20:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663107;
	bh=llkLKVuuOjq0hxMcPrLgcR6Z+l/H2EUqadvpn4Pfduo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Nz4GVS8/jarnCoyxjosB4D7hvPCwokKcRMJEe56dmqzer6iDQR75/R4hO8zDtxF5F
	 DnM4fdT8Jy6Pdfrlgy5T8FG2hk3gFmEzVxlBFytY+CD/08+DfGqKu9XrQgCafgZp5m
	 lMoGdq2tjrD8Gvq3ZCgSs7GuITDp/VK11TlVVIj0DnGrFRCIdp46DLK340S6hIEX8O
	 L0xIfkE8S9oisjJkoSY9m1u1BOksC00zNnvHjbyZBVgDxC5vRqxAqF6tvEBlShNEga
	 LHUeuOcdRjYRJ/xF0vWfgUbwiIAUyhdy7tnQsqoRvW3Gi2DUk7uR5ol+IZhyu5zmxo
	 +ZK4YalpBwrpQ==
Subject:
 Re: [PATCH net] net: count qdisc transmits in the tunnel recursion level
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, dsahern@kernel.org,
 idosch@nvidia.com, andrew+netdev@lunn.ch, bigeasy@linutronix.de,
 linux-rt-devel@lists.linux.dev, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 30 Dec 2026 20:38:26 +0000
Message-ID: <179866310634.2435140.10412820720643406728@kernel.org>
In-Reply-To: <20261228083536.578-1-sbfmt06@gmail.com>
References: <20261228083536.578-1-sbfmt06@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 7 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The qdisc branch of __dev_queue_xmit()
  (net/core/dev.c:5071-5079) increments qdisc_nest but never compares it…
- [Medium] Raising IP_TUNNEL_RECURSION_LIMIT from 5 to 8 on non-KASAN
  builds also raises the software GSO recursion limit in…
- [Medium] The patch changes the return value of the general helper
  dev_recursion_level(), not only what the two tunnel functions check.
- [Medium] The patch reduces how deep working tunnel configurations can
  nest, but the commit message does not say so.
- [Medium] LAPB saves dev_recursion_level() when it defers a frame to BH
  work (lapb_data_transmit()) and replays that number using only…
- [Medium] The patch breaks the existing selftest
  tools/testing/selftests/net/nsh_gso.sh on non-KASAN kernels.
- [Medium] The stack budget behind the new limit assumes that at most
  MAX_NEST_DEV devices can follow the last tunnel and that only tunnels…
- [Medium] net: net_tx_action() omits qdisc_nest accounting around
  qdisc_run()

--

net: count qdisc transmits in the tunnel recursion level

This commit adds a qdisc_nest counter around __dev_xmit_skb() and includes it
in dev_recursion_level(), so that iptunnel_xmit() and ip6tunnel_xmit() also
see devices that transmit through a bypassed qdisc. It raises
IP_TUNNEL_RECURSION_LIMIT from 5 to 8 on builds without KASAN. The goal is to
prevent a stack overflow when devices with a qdisc are stacked between
tunnels.

> Since tunnel devices with a qdisc, such as gretap, now add two levels
> instead of one, raise the tunnel limit to 8. The deepest stacks tried on
> x86-64 then leave more than 6K of the 16K stack. Keep 5 with KASAN, where
> frames are much larger.

[Severity: Medium]
Should this paragraph also say that some working tunnel configurations can
now nest less deeply than before?

As written, raising the limit to 8 reads as if nesting becomes more
permissive. For gretap devices with the default qdisc, the levels seen by the
check in iptunnel_xmit() (net/ipv4/ip_tunnel_core.c) are:

  before:            0, 1, 2, 3, 4, 5 pass    six devices
  after, no KASAN:   1, 3, 5, 7 pass          four devices
  after, KASAN:      1, 3, 5 pass             three devices

With three pfifo VLANs on each gretap, the first tunnel is entered at level 4
and the second at level 9, so the second tunnel already drops the packet with
the "Dead loop on virtual device" message.

The reduction from six to four is only mentioned below the --- separator, so
it will not be in the git history, and the KASAN case is not mentioned at all.

Commit 77facb35227c ("net: increase IP_TUNNEL_RECURSION_LIMIT to 5") raised
this limit because packets were dropped with the same message when no routing
loop existed. Could the reduced depth be described in the changelog itself,
given the stable tag?

> diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
> index e7a91d3febc04..3f1dba67ec282 100644
> --- a/include/linux/netdevice.h
> +++ b/include/linux/netdevice.h
> @@ -3716,10 +3716,25 @@ DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
>  #define XMIT_RECURSION_LIMIT	8
>  #endif
>  
> +/* dev_recursion_level() also counts the devices with a qdisc that the packet is
> + * nested in. They use the same stack, but are not subject to
> + * XMIT_RECURSION_LIMIT: MAX_NEST_DEV limits how many of them can be stacked.
> + */
>  #ifndef CONFIG_PREEMPT_RT
>  static inline int dev_recursion_level(void)
>  {
> -	return this_cpu_read(softnet_data.xmit.recursion);
> +	return this_cpu_read(softnet_data.xmit.recursion) +
> +	       this_cpu_read(softnet_data.xmit.qdisc_nest);
> +}

[Severity: Medium]
What happens to the other callers of dev_recursion_level() that use it as a
boolean for "not in a nested transmit"?

sk_mc_loop() in net/core/sock.c does:

	if (dev_recursion_level())
		return false;

and ip6_skb_dst_mtu() in include/net/ip6_route.h and ip6_fragment() in
net/ipv6/ip6_output.c do:

	... np = skb->sk && !dev_recursion_level() ?
				inet6_sk(skb->sk) : NULL;

These now see a nonzero value below any device whose qdisc transmits
synchronously, where the level could be 0 before.

For example, with a non-default qdisc on a VRF device:

vrf_xmit()
  vrf_process_v6_outbound()
    vrf_ip6_local_out(net, skb->sk, skb)
      ...
      ip6_skb_dst_mtu()      np is NULL, dst_mtu() is used
      ip6_fragment()         takes fail_toobig

Can this drop an IPV6_PMTUDISC_PROBE packet that is larger than the route MTU,
where it was sent before this patch?

Similarly, l2tpeth has a default qdisc and calls ip_queue_xmit() or
inet6_csk_xmit() with the tunnel socket from l2tp_xmit_queue(). Does
sk_mc_loop() now return false there regardless of the MC_LOOP setting of the
tunnel socket, so that outer multicast packets are no longer looped back?

The socket's frag_size is also ignored in ip6_fragment() on these paths.

The changelog doesn't mention these changes. Would a separate helper for the
tunnel check avoid them?

[Severity: Medium]
Does the LAPB code still restore the right level now that this returns the sum
of two counters?

lapb_data_transmit() in net/lapb/lapb_iface.c saves the value when it defers a
frame to BH work:

	LAPB_TX_DEPTH(skb) = dev_recursion_level();

and lapb_xmit_queued() replays it only into the ordinary recursion counter:

	for (i = 0; i < depth; i++)
		dev_xmit_recursion_inc();
	lapb->callbacks->data_transmit(lapb->dev, skb);

Every qdisc level present at queueing time then becomes a level that is
checked against XMIT_RECURSION_LIMIT when lapbeth_data_transmit() calls
dev_queue_xmit() and a noqueue device is reached.

As an example, four gretap devices with a qdisc followed by a redirect to the
noqueue lapb0 device give recursion 5 and qdisc_nest 4. The old code replayed
5, while the new code replays 9.

Can a noqueue device below lapbether then drop a valid frame in
__dev_queue_xmit() with a false "Dead loop on virtual device" message? With
KASAN, where XMIT_RECURSION_LIMIT is 4, two gretap devices appear to be
enough.

This also seems to differ from the comment above, which says that qdisc
devices are not subject to XMIT_RECURSION_LIMIT, and from the changelog, which
says that nothing changes for devices without a qdisc.

[ ... ]

> diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
> index 87046ba50d45b..9489b60d895d1 100644
> --- a/include/net/ip_tunnels.h
> +++ b/include/net/ip_tunnels.h
> @@ -28,11 +28,16 @@
>  #endif
>  
>  /* Recursion limit for tunnel xmit to detect routing loops.
> - * Unlike XMIT_RECURSION_LIMIT (8) used in the no-qdisc path, tunnel
> - * recursion involves route lookups and full IP output, consuming much
> - * more stack per level, so a lower limit is needed.
> + * It is compared with the number of devices and tunnels the packet is already
> + * nested in. Up to MAX_NEST_DEV more devices can follow the last tunnel, and
> + * tunnel recursion involves route lookups and full IP output, so leave enough
> + * stack for that.
>   */

[Severity: Medium]
Is MAX_NEST_DEV really the bound on what can follow the last tunnel when
act_mirred is in use?

An egress redirect or mirror enters an unrelated device stack synchronously on
the same kernel stack:

__dev_queue_xmit()
  sch_handle_egress()
    tcf_mirred_act()
      tcf_mirred_to_dev()
        tcf_mirred_forward()
          dev_queue_xmit()

The nesting check in tcf_mirred_act() (net/sched/act_mirred.c) is:

	if (unlikely(xmit->sched_mirred_nest >= MIRRED_NEST_LIMIT ||

which allows four nested redirects to distinct devices. A mirred target is not
an upper/lower link, so __netdev_upper_dev_link() doesn't count it against
MAX_NEST_DEV, and each redirect can start a new full stack of devices.

If all of those devices have a qdisc, nothing on this path looks at
dev_recursion_level(). That seems to allow roughly 35 to 40 nested qdisc
transmits, either without any tunnel or after the last permitted one.

Could this still overflow a 16K stack? The stack use at that depth was not
measured for this review.

> +#ifdef CONFIG_KASAN
>  #define IP_TUNNEL_RECURSION_LIMIT	5
> +#else
> +#define IP_TUNNEL_RECURSION_LIMIT	8
> +#endif

[Severity: Medium]
Is it intentional that this also raises the software GSO recursion limit?

inet_gso_segment() in net/ipv4/af_inet.c, ipv6_gso_segment() in
net/ipv6/ip6_offload.c and nsh_gso_segment() in net/nsh/nsh.c all pass the
same macro to gso_recursion_inc_test():

	if (unlikely(gso_recursion_inc_test(skb,
					   IP_TUNNEL_RECURSION_LIMIT)))
		goto out;

That counter tracks GSO handler entries for one packet and is not affected by
qdisc nesting, so the reason given for the raise doesn't seem to apply to it.
Without KASAN, a packet can now go through eight nested handler entries
instead of five.

Commit 006c8b834aed ("net: gso: limit recursive IP-in-IP segmentation") added
the guard because a deep chain can exhaust the kernel stack, and documents
that the first five entries pass and the sixth returns -EINVAL.

Were nested GSO packets part of the deepest stacks tried? If not, would a
separate constant for the GSO users keep their limit at 5?

[Severity: Medium]
Will tools/testing/selftests/net/nsh_gso.sh still pass on kernels without
KASAN after this change?

The script expects a GSO packet behind five NSH headers to be dropped:

	# The recursion limit is shared with the inner IPv4 header.
	check_nsh_gso 4 $NR_SEGS
	check_nsh_gso 5 0

Five NSH headers plus the inner IPv4 header bring the GSO recursion counter to
6. That was above the old limit of 5, but it is below 8, so nsh_gso_segment()
now accepts the packet, dummy0 transmits 4 segments and the test reports a
failure.

KASAN builds keep the old limit, so a single hard-coded boundary in the script
can't match both configurations.

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415edb..167bb29c2baa4 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -5069,7 +5069,12 @@ int __dev_queue_xmit(struct sk_buff *skb, struct net_device *sb_dev)
>  
>  	trace_net_dev_queue(skb);
>  	if (q->enqueue) {
> +		/* The qdisc may call the driver directly. Count this level so
> +		 * that tunnels stacked below see how deep we really are.
> +		 */
> +		dev_xmit_qdisc_nest_inc();
>  		rc = __dev_xmit_skb(skb, q, dev, txq);
> +		dev_xmit_qdisc_nest_dec();
>  		goto out;
>  	}

[Severity: Medium]
Does the deferred qdisc path need the same accounting?

qdisc_nest is only raised around __dev_xmit_skb() here. When the qdisc
is run from softirq instead, net_tx_action() calls qdisc_run()
directly:

net_tx_action()
  qdisc_run()
    __qdisc_run()
      qdisc_restart()
        sch_direct_xmit()
          dev_hard_start_xmit()

Nothing on that path calls dev_xmit_qdisc_nest_inc(), so the driver is
entered with dev_recursion_level() == 0, while the same device reached
through __dev_queue_xmit() is entered with 1. This happens whenever the
qdisc defers to NET_TX_SOFTIRQ, for example with tbf or netem, or with a
busy queue.

For nested gretap devices with a qdisc and the new limit of 8, the
levels seen by the check in iptunnel_xmit() are then:

  from __dev_queue_xmit():   1, 3, 5, 7 pass       four devices
  from net_tx_action():      0, 2, 4, 6, 8 pass    five devices

So the deferred case allows one more tunnel than the synchronous one,
plus whatever devices follow it. Was this case included in the deepest
stacks tried for the changelog?

It also makes the callers that test dev_recursion_level() as a boolean
depend on timing. Before this patch, an outermost device with a qdisc
was entered at level 0 on both paths. Now sk_mc_loop(),
ip6_skb_dst_mtu() and ip6_fragment() can give different answers for the
same socket and the same device, for example a VRF device with a
non-default qdisc, depending on whether the packet was sent directly or
from net_tx_action(). The value that lapb_data_transmit() saves in
LAPB_TX_DEPTH(skb) varies in the same way.

Should the qdisc_run() call in net_tx_action() be wrapped as well, or
would it be better to count in sch_direct_xmit(), around
dev_hard_start_xmit(), so that both paths are covered in one place?

[Severity: High]
Can encapsulating devices that don't use iptunnel_xmit() or ip6tunnel_xmit()
still recurse here without any depth limit?

The level is incremented in this branch of __dev_queue_xmit() but not compared
with anything. As a depth limit it is only checked in iptunnel_xmit() and
ip6tunnel_xmit().

l2tpeth gets a default qdisc, because l2tp_eth_dev_setup() in
net/l2tp/l2tp_eth.c calls ether_setup() and IFF_NO_QUEUE is not set. It then
re-enters IP output from l2tp_xmit_queue() in net/l2tp/l2tp_core.c:

__dev_queue_xmit()
  __dev_xmit_skb()
    sch_direct_xmit()
      l2tp_eth_dev_xmit()
        l2tp_xmit_skb()
          l2tp_xmit_core()
            l2tp_xmit_queue()
              ip_queue_xmit() or inet6_csk_xmit()
                ...
                __dev_queue_xmit()    next l2tpeth device

With a chain of L2TPv3 Ethernet tunnels, each with its peer routed over the
next l2tpeth device, every hop has its own qdisc and its own tunnel socket, so
neither qdisc_run_begin() nor the socket lock stops the recursion.

Does this leave the stack overflow from the changelog reachable? The L2TP
netlink commands use GENL_UNS_ADMIN_PERM, so this setup also appears possible
from a user and network namespace.

vti_xmit() in net/ipv4/ip_vti.c and xfrmi_xmit2() in
net/xfrm/xfrm_interface_core.c look similar once a root qdisc is attached.
They call dst_output() and only reject the case where tdev == dev.

The changelog says:

    stacks of devices are bounded by
    MAX_NEST_DEV, only tunnels can lead to another stack.

but __netdev_upper_dev_link() enforces MAX_NEST_DEV only for upper/lower
links, not for devices joined by a route from a tunnel socket. The new
comments in netdevice.h and ip_tunnels.h rely on the same bound.

Would a depth check in the qdisc path, or in these encapsulation paths, be
needed to cover them?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228083536.578-1-sbfmt06%40gmail.com
