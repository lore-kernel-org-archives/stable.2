Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770082;
	b=T7nq/qtXdNVhd2FSABa/KXdL0aei1b75und5tt1VIOrCsT5pjiaimiTOoBY4lY2aToP2
	 sA2qoM1ucTQ5H2PNuE4ZpQudz4TRxa5OjHzgTa7KOYv/shLF/1JrXhDKpncxyGMHx1liz
	 7jj1MLOrWYAnKlSqCJ0TNV9h+YolUkdFhbO/pGq76DwfQmk6zGQibCg4Q5qO+Ry6PV6yK
	 oGVoHtoB0kE4cGjGMy+J1ynPwy+Hz0D4DWexpPafS93zlyqtoIYjuWBaqeq8WT7Z2J64h
	 SHjYTgwi19p/H7eiU6eztAzHsbhdqvPrk3/dAoYtYNQbS3PJN0+wkmBUkLEt5a3pKWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770082;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lu3zlwAg68H8s5YmmosbretsKcFCqNqkfzzF96Q+XEw=;
	b=mfDZ6bC0hOGZvzEsAKJrdi2CEzNJnqr3Jj62fXgSNyA7PcrM6b/+MwS2xp+dYj+K1dWV
	 l76gNFOrTw3Ch2bzNz2kewIfySn4LOuf91MMitdvXPPRNQV1YI1U+KwL4HEcofUGwYlZS
	 NRNdInf5kojRsyoiBt6Fgs3232aO0dxvEk+WVvS1W+1FzSs9ewJkpvg1QY62ENPSc3UZK
	 9SN+c8f03JzvkaTM6cGIvuUysnFuVZ454XnWt/q2kFuwj8jOhMqS7VbxXpvckIWZGtSHe
	 Li1GBV0F92aIRTjPAXpYPZQNyhaDxarqmEz/tH91u32XZeUYddzlCDIQ9zEPvi6e5Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0fSw5vK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F7C606A688;
	Fri,  1 Jan 2027 02:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0fSw5vK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4A71F000C4;
	Fri,  1 Jan 2027 02:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798770081;
	bh=lu3zlwAg68H8s5YmmosbretsKcFCqNqkfzzF96Q+XEw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H0fSw5vKGwDOI28a7KVpVAHzNPTi5N9h0akKMs46wEUkmzhxLiwvJXHZWQALt3BiV
	 EFG//lCykHeJbO1pF5xRX6FINqGN6agkaZuX2KjwnyuaxjS4EJqaCARePbDyW/seh2
	 rrnUzZLdQhTJE04WnKN7tIqghf+wpsDJgyrF7YmARaYEdTKh8eaYw+72TUlPbrJmZB
	 uywISWi2YpAygLhMtKY3oM2FltsaE76KXaWkrQo3Q6jXQzGMPIQ965NRR1MvndfQKc
	 6fXvuHvkIlcUkanOmNj+vCDf+EsvjKZ/x9F94lFU/tJZhl5NBf7kgLDS4RyIqA6ABC
	 MLflY/CU0REhQ==
Subject:
 Re: [PATCH ipsec 5/5] xfrm: hold the VTI device during async crypto on input
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, chopps@labn.net, ipsec@lists.linux.dev,
 netdev@vger.kernel.org, kipreyyy@gmail.com, stable@vger.kernel.org
Date: Fri, 01 Jan 2027 02:21:20 +0000
Message-ID: <179877008085.2435140.16952684900883881225@kernel.org>
In-Reply-To: <20261229072014.142-6-sbfmt06@gmail.com>
References: <20261229072014.142-6-sbfmt06@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Use-after-free of the VTI net_device remains on the successful
  async decapsulation path.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the IPTFS
  reorder window keeps received skbs with a raw `skb->dev` pointer and…
- [Medium] This problem wasn't introduced by this patch, but when an
  async packet resumes in xfrm_input() (net/xfrm/xfrm_input.c) and its…

--

xfrm: hold the VTI device during async crypto on input

This commit makes xfrm_input() take a reference on the VTI device that
skb->cb points to before calling x->type->input(), alongside the existing
reference on skb->dev. Both references are dropped at the same points, and
in the drop path they are now dropped only after xfrm_rcv_cb() has run. The
aim is to stop vti_rcv_cb() from using a freed tunnel when crypto completes
asynchronously.

Closes: https://ratatoskr.run/netdev/2026/05/17030428/t

> diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
> index 9343491f54008..3a5ebe7b29e94 100644
> --- a/net/xfrm/xfrm_input.c
> +++ b/net/xfrm/xfrm_input.c

[ ... ]

> @@ -495,8 +515,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
>  				XFRM_INC_STATS(net,
>  					       LINUX_MIB_XFRMINSTATEINVALID);
>  
> -			if (encap_type == -1)
> +			if (encap_type == -1) {
> +				dev_put(tdev);
>  				dev_put(dev);
> +			}
>  			goto drop;

[Severity: Medium]
This is a pre-existing issue, but is the VTI error callback skipped when an
async packet resumes here and its state is no longer XFRM_STATE_VALID, for
example because the SA was deleted while crypto was pending?

This goto in xfrm_input() (net/xfrm/xfrm_input.c) is taken before the later
assignment:

	family = x->props.family;

so family is still AF_UNSPEC when the drop label runs:

	xfrm_rcv_cb(skb, family, xfrm_proto, -1);

No callback table is registered for AF_UNSPEC, so xfrm_rcv_cb() returns
early:

	afinfo = xfrm_input_get_afinfo(family, is_ipip);
	if (!afinfo)
		return -EAFNOSUPPORT;

vti_rcv_cb() in net/ipv4/ip_vti.c and vti6_rcv_cb() in net/ipv6/ip6_vti.c
then never increment rx_errors and rx_dropped on the tunnel device for that
packet.

If this is fixed by assigning family earlier, the dev_put(tdev) added here
would also need to move after the callback. Otherwise the callback would use
the tunnel after its reference was dropped.

>  		}
>  

[ ... ]

> @@ -707,8 +734,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
>  
>  		err = xfrm_inner_mode_input(x, skb);
>  		if (err == -EINPROGRESS) {
> -			if (async)
> +			if (async) {
> +				dev_put(tdev);
>  				dev_put(dev);
> +			}
>  			return 0;

[Severity: High]
This isn't a bug introduced by this patch, but can the IPTFS reorder window
use a freed skb->dev after xfrm_input() returns here?

When a sequence gap is seen, iptfs_input() returns -EINPROGRESS and the
out-of-order skb stays queued in net/xfrm/xfrm_iptfs.c with skb->dev
unchanged:

__reorder_future_fits() {
	...
	xtfs->w_saved[index].skb = inskb;
	...
}

__reorder_future_shifts() {
	...
	xtfs->w_saved[xtfs->w_savedlen - 1].skb = inskb;
	...
}

No device reference is left for that skb. It was dropped either after
synchronous crypto or in the -EINPROGRESS branch above.

If the receiving device is unregistered before the missing packet arrives or
the drop timer fires, the saved skb is processed later through:

iptfs_drop_timer() or iptfs_input()
  iptfs_input_ordered()
    __input_process_payload()
      xfrm_input(skb, 0, 0, -2)
        struct net *net = dev_net(skb->dev);

Would that dev_net() call read the freed net_device?

Inner skbs allocated from the saved packet also inherit the stale pointer in
iptfs_alloc_skb():

	skb->dev = tpl->dev;

The reassembly path avoids this by setting skb->dev to NULL and using the
device of the completing packet. Could the reorder window do something
similar, or hold a reference while the skb is saved?

>  		} else if (err) {
>  			XFRM_INC_STATS(net, LINUX_MIB_XFRMINSTATEMODEERROR);
> @@ -750,8 +779,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
>  			sp->olen = 0;
>  		if (skb_valid_dst(skb))
>  			skb_dst_drop(skb);
> -		if (async)
> +		if (async) {
> +			dev_put(tdev);
>  			dev_put(dev);
> +		}
>  		gro_cells_receive(&gro_cells, skb);

[Severity: High]
Is the VTI device still protected when gro_cells_receive() runs here?

In the decaps branch of xfrm_input() (net/xfrm/xfrm_input.c), a successful
vti_rcv_cb() or vti6_rcv_cb() has already pointed the skb at the VTI device:

	skb->dev = dev;

That is the same device tdev was pinning. If it is being unregistered while
crypto is pending, this dev_put(tdev) can drop the last outstanding
reference just before gro_cells_receive() in net/core/gro_cells.c uses it:

	struct net_device *dev = skb->dev;
	...
	if (unlikely(!(dev->flags & IFF_UP)))
		goto drop;
	...
drop:
		dev_core_stats_rx_dropped_inc(dev);

The rcu_read_lock() held here doesn't seem to help, because
netdev_wait_allrefs_any() in net/core/dev.c returns as soon as the count
reaches one:

	if (netdev_refcnt_read(dev) == 1)
		return dev;

netdev_run_todo() then goes on to free the device, and netdev_release() in
net/core/net-sysfs.c does not wait for a grace period:

	/* no need to wait for rcu grace period:
	 * device is dead and about to be freed.
	 */
	kfree(rcu_access_pointer(dev->ifalias));
	kvfree(dev);

Can this sequence lead to a use-after-free of the VTI net_device?

CPU1 (async completion)              CPU2 (device removal)
xfrm_input(skb, ..., -1)             netdev_run_todo()
  rcu_read_lock()                      netdev_wait_allrefs_any()
  vti_rcv_cb()
    skb->dev = dev
  dev_put(tdev)
                                         refcnt == 1, return dev
                                       netdev_release()
                                         kvfree(dev)
  gro_cells_receive()
    reads dev->flags

Should both dev_put() calls move after gro_cells_receive(), as the transport
branch and the drop path already do?

>  		rcu_read_unlock();
>  		return 0;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229072014.142-1-sbfmt06%40gmail.com
