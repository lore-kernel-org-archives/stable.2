Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234897;
	b=Clu3f41Jt5FMZkopyi/NREv+sIEbelJtpBAmBymoOvSJZTsCBGYTkubF/WSHbjzZQJ6H
	 pfzRTM1n6erghcd6PKiMUqfWd761bZSQZ2GL7PTgFpOQk+KCu5VqwZWe8NWJ6COlUWCEO
	 tVa7SIm8GKEN6dZoOCTB63qTNYYVN0lLtMdDnrwEI4kP/qlzegf2Rkn8nOcB5CfaoBZmj
	 fjiZYK0j3RfNzwpK9wWM7fzxz8ARYuFzWDnA3DJisiyx21zYtHD1F2YaSZjRDqBKbrGHf
	 HlfYporuqVyUNET8E7hJ4v5Lbo1Xq81y2e1YwKQ1VyDabu2ZNAxtH5ASGRemdSyCN8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234897;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NccJnu+CsliQ7jpPTynBl4upl1NqylvfDxNs7AtGP9Q=;
	b=P5XWGtm/i7WmOHRRaKJkDHGPfpF0zglaXM4Ce3BprR65bLnrX0SMnpy8oDOD82jebLMW
	 rENp1atgrzOUYPDOYMbM3mQDsdTPfnxcy9o70RZZtLACz3CQ8qtBgs57IFEI7FFfQDj7X
	 h8ebZdrJmuXrTn2l9xToqGuqodUzv2/tdayiX57kUuGemajaM4RSSWEcR1NCaa9tM44oQ
	 JBDFamKbtEciz5nOU0oU83jnRi82TIy+Tu5Z9Q9rhXxFg6kBoD+sp0POtBizuposQMFdd
	 EJQdi4+bPo3aO2RhMQxR6RVsAoCIEd0sIgjU9YEaTtZx93+FkfRnfjoVRzmYyibYOvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zhjwa9EM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28F1606A327;
	Mon, 14 Dec 2026 07:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zhjwa9EM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62471F0156C;
	Mon, 14 Dec 2026 07:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234896;
	bh=NccJnu+CsliQ7jpPTynBl4upl1NqylvfDxNs7AtGP9Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Zhjwa9EM4SVqlVpOSa5h+M6/y5EeWgyoVuJ4EdjLWb4K6mr6lfaAxdw6nBx3nZ+fd
	 T6ra0ORw+5EToFHolkV3XbnhfI4Pc0zkP9kUO+8LcNBr3bQf3oSeUGj0Tq2/x0hid6
	 5IgAmIzGo2AXtq6xFzz4Q6/ut29vsNAB5hesFaJXLRuk/x7LTqGpJZ6VM7572OdkPK
	 dhSFuCwe5yvUr0tnl33uULHVcuTF0o/wI5YeW5boY1kB0KUsb0ULUE907L4bacl1XL
	 sOldpg5vLENyQ0QxUm9pEU+heumoeEgpAJexwDbdhR5tAwuBILyAxizynFr7ECUeSP
	 lG7Mo3yX/+DWg==
Subject: Re: [PATCH net v2 1/2] net: introduce helper to resolve hardware
 timestamps from skb
From: netdev-bot+sashiko@kernel.org
To: khai.wen.tan@linux.intel.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, kuniyu@google.com,
 gerhard@engleder-embedded.com, richardcochran@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 vinicius.gomes@intel.com, yoong.siang.song@intel.com, hong.aun.looi@intel.com,
 khai.wen.tan@intel.com
Date: Mon, 14 Dec 2026 07:54:55 +0000
Message-ID: <179723489538.3136.13792339446721464993@kernel.org>
In-Reply-To: <20261210072314.3450417-2-khai.wen.tan@linux.intel.com>
References: <20261210072314.3450417-2-khai.wen.tan@linux.intel.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: TCP still exposes the netdev_data kernel
  pointer as a hardware timestamp.
- [High] skb_get_hwtstamp() (net/core/skbuff.c:5929-5934) zeroes the
  result only when dev_get_by_napi_id() returns NULL.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the late-
  timestamp resolution path that this patch exports as a general helper…

--

net: introduce helper to resolve hardware timestamps from skb

This moves hardware timestamp resolution, including late resolution via
netdev_get_tstamp(), out of net/socket.c and into a new exported helper,
skb_get_hwtstamp(). It also changes the lookup failure case. When late
resolution is requested and the device lookup fails, the helper now
returns 0 instead of the stored netdev_data pointer.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 8ac7ad1378a12..74cf3f771bb04 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -5916,6 +5916,35 @@ void skb_tstamp_tx(struct sk_buff *orig_skb,
>  }
>  EXPORT_SYMBOL_GPL(skb_tstamp_tx);
>  
> +ktime_t skb_get_hwtstamp(struct sk_buff *skb, u32 sk_tsflags, int *if_index)
> +{
> +	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
> +	bool cycles = sk_tsflags & SOF_TIMESTAMPING_BIND_PHC;
> +	struct net_device *orig_dev;
> +	ktime_t hwtstamp;
> +
> +	if (!(skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
> +		return shhwtstamps->hwtstamp;

[Severity: High]
Is this fix complete for TCP and MPTCP? The commit message says the stored
value "may be driver data rather than a timestamp, so returning it could
expose a kernel pointer". TCP receive timestamps, however, never pass
through __sock_recv_timestamp() or this helper:

include/net/tcp.h:tcp_update_recv_tstamps() {
	tss->ts[0] = skb->tstamp;
	tss->ts[2] = skb_hwtstamps(skb)->hwtstamp;
}

This reads the hwtstamp/netdev_data union without checking
SKBTX_HW_TSTAMP_NETDEV. tcp_recv_timestamp() then passes tss->ts[2] to
userspace via put_cmsg_scm_timestamping{,64}(). __mptcp_recvmsg_mskq() in
net/mptcp/protocol.c calls the same tcp_update_recv_tstamps().

On igc, igc_construct_skb() sets both the flag and the pointer for every
timestamped RX frame:

	if (ctx->rx_ts) {
		skb_shinfo(skb)->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
		skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
	}

igc maps any RX filter other than NONE to HWTSTAMP_FILTER_ALL. tsnep does
the same thing with rx_inline. On these NICs, every TCP segment therefore
carries the pointer.

Would an unprivileged TCP or MPTCP socket using SO_TIMESTAMPING with
RAW_HARDWARE then receive a direct-map address encoded as tv_sec/tv_nsec,
and never a real timestamp? This needs RX_HARDWARE as well, or no
OPT_RX_FILTER.

Later in the series, "af_packet: Fix wrong timestamps in tcpdump" converts
the af_packet consumer, tpacket_get_timestamp(). The TCP path is still not
converted by the end of the series.

Since this is tagged for stable, should tcp_update_recv_tstamps() also use
skb_get_hwtstamp() or an equivalent check?

> +
> +	rcu_read_lock();
> +	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
> +	if (orig_dev) {
> +		if (if_index)
> +			*if_index = orig_dev->ifindex;
> +		hwtstamp = netdev_get_tstamp(orig_dev, shhwtstamps, cycles);

[Severity: High]
Can this still return the netdev_data pointer when the lookup finds a
device without ndo_get_tstamp? Only igc and tsnep implement it, and
netdev_get_tstamp() otherwise falls back to the raw union:

include/linux/netdevice.h:netdev_get_tstamp() {
	...
	if (ops->ndo_get_tstamp)
		return ops->ndo_get_tstamp(dev, hwtstamps, cycles);

	return hwtstamps->hwtstamp;
}

Here is one way this can happen. An igc or tsnep RX skb, carrying the flag
and the pointer, is bridged or routed to a veth. With CONFIG_XPS,
netdev_core_pick_tx() overwrites the shared napi_id/sender_cpu field:

	if (sender_cpu >= (u32)NR_CPUS)
		skb->sender_cpu = raw_smp_processor_id() + 1;

veth_forward_skb() and skb_scrub_packet() keep skb_shinfo()->tx_flags and
the hwtstamps. If the receiving veth uses NAPI (GRO, XDP or threaded
mode), the skb goes through veth_poll()->veth_xdp_rcv()->napi_gro_receive().
Then __skb_mark_napi_id() replaces the now-invalid id with the veth NAPI
id:

	if (!napi_id_valid(skb->napi_id))
		skb->napi_id = gro->cached_napi_id;

Next, a UDP, raw or AF_PACKET socket in the container that uses
SO_TIMESTAMPING with RAW_HARDWARE reaches
__sock_recv_timestamp()->skb_get_hwtstamp(). dev_get_by_napi_id() returns
the veth, and netdev_get_tstamp() returns the raw igc pointer. Because
"if (hwtstamp)" is true, the pointer ends up in tss.ts[2].

After "af_packet: Fix wrong timestamps in tcpdump", tpacket_get_timestamp()
also uses this helper, so tcpdump on the veth would see the pointer too.

Should the helper return 0 whenever SKBTX_HW_TSTAMP_NETDEV is set and the
resolved device has no ndo_get_tstamp, rather than relying on the raw
fallback in netdev_get_tstamp()?

> +	} else {
> +		/* hwtstamps holds netdev_data, a kernel pointer; return
> +		 * nothing to prevent leak when device lookup failed in
> +		 * dev_get_by_napi_id().
> +		 */
> +		hwtstamp = 0;
> +	}
> +	rcu_read_unlock();
> +
> +	return hwtstamp;
> +}
> +EXPORT_SYMBOL_GPL(skb_get_hwtstamp);

[Severity: High]
This is a pre-existing issue, not one introduced by this patch. Still, the
late resolution path exported here dereferences a pointer whose lifetime
the skb does not guarantee.

In igc_clean_rx_irq(), "ctx.rx_ts = pktbuf" points into the RX ring page.
igc_construct_skb() stores that pointer in netdev_data. Some frames fit
entirely in the copied header, for example PTP event messages and TCP
ACKs. For those, no frag is attached:

drivers/net/ethernet/intel/igc/igc_main.c:igc_construct_skb() {
	...
	size -= headlen;
	if (size) {
		skb_add_rx_frag(skb, 0, rx_buffer->page,
				(va + headlen) - page_address(rx_buffer->page),
				size, truesize);
		igc_rx_buffer_flip(rx_buffer, truesize);
	} else {
		rx_buffer->pagecnt_bias++;
	}
	...
}

In that case the skb holds no reference to the page, and the page half
goes back into the ring without a flip. A later refill DMAs another
frame's inline timestamp over it, and an ifdown or reconfiguration frees
the page.

At recvmsg() or error-queue read time, the path is
skb_get_hwtstamp()->netdev_get_tstamp()->igc_get_tstamp(), which does:

	tstamp = hwtstamps->netdev_data;

	if (cycles)
		timestamp = igc_ptp_rx_pktstamp(adapter, tstamp->timer1);
	else
		timestamp = igc_ptp_rx_pktstamp(adapter, tstamp->timer0);

Could this return another packet's timestamp? Could it read a freed page
that may have been reallocated, and pass the converted result to
userspace? With DEBUG_PAGEALLOC, the read might also fault.

This patch exports the dereferencing path, and "af_packet: Fix wrong
timestamps in tcpdump" adds another caller. More consumers now depend on
this lifetime assumption.

tsnep does not seem to be affected, because its rx_inline lives in the
skb's own build_skb head.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210072314.3450417-1-khai.wen.tan%40linux.intel.com
