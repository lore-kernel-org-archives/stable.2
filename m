Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234898;
	b=BicUcu5U2Lq1Ft4JtV7ja3j/YtMP8Ntoc6qQJThCWnELAS5drvJQn87m0mTxKhU5UcIR
	 UBtjdVSpAGesZb2n7Nj8byYuOQV5X2Wy7z4t9VJ5zBK1RnTtBhSu8tKN95z4rM0BFeAA2
	 4mCd5yw5/3BHmt9tHQ80ba/QSY8wW+dt/xFjALQ0/EhiOzbxL4iKNMDYRdMXd4zK5W+va
	 2qpZYsr06TNg7J8wHbAF5F/tOhv1mCaMQH/g9PBDZoLcIAE8RmuMX7HEEaaDVuhtfcrvf
	 VVdDbo4F7I6t/DBitmKhKu1QCxGy/44L+4qirzlxv1igsQx19KUBpgLTT1fZKBY0ASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234898;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LieLIWZ0vIIHdFOQc+UTInogGSQfoFXqtpu5vfRGvq4=;
	b=SS3+gCJOjvNx+HUOxKoVntyN3tuNdXtQ+G/gulFi/1IgM6zDnraGlhmcre660NGpawD0
	 W9dL+r6ij+sASdKbSYOVKrd+LLQz3mUQjXC49TcDtG3BW+3M28uWj0gf5JK1t5GlxG1k9
	 2oTWiNj/zWNPzJGGg9V/NwrycGOBAhlHnuqUW1PwR+2O49sBnmeRXu4waJDCveXhmdwSp
	 2akITg5JsMqCmosNdbn5q0Sd+eqGovrNgMPFdLgCnfDZa0TyN96hQgZjTDU+y5FAoDWOO
	 3E9i63UjiqZQGAQR9Y24WpmH3BhWshtp94SqNGWGB4clR+5c8jAv25z7q3mwRpAgdVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXoJnEq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ADA606A32F;
	Mon, 14 Dec 2026 07:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXoJnEq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A4641F01572;
	Mon, 14 Dec 2026 07:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234898;
	bh=LieLIWZ0vIIHdFOQc+UTInogGSQfoFXqtpu5vfRGvq4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hXoJnEq4KkjuIeqxJfoQ+tK87ikreLfnJHQxkEM629VrScss7lbCjb9KPsvamSfLy
	 M8AKDg2aoO2l34Dt2R7Ll/PChXovCpNrKIeJ40nwOzXo4KRQdvGnrGz7pmhi6+vXg4
	 3/9P/ORpaIZT+AipNLgVV8Jz2YkwCgKZis13Ak1Vn0v5UE+kkpOCT4iU1G/9jBM/B8
	 rr3iwMz9B15DW3VJIJSkbCPF+SQ42FWIJNtxe4OXolQhqq5/SJHm5nPuTmp7P9/GvU
	 GFusjrBzrPaD97Z71MC2GhPxy6uE137hn+e4Z8GsSa+7vQVBY9bYv914e2CK7Jo8Yu
	 ZI2MoL6W0oH1g==
Subject: Re: [PATCH net v2 2/2] af_packet: Fix wrong timestamps in tcpdump
From: netdev-bot+sashiko@kernel.org
To: khai.wen.tan@linux.intel.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, kuniyu@google.com,
 gerhard@engleder-embedded.com, richardcochran@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 vinicius.gomes@intel.com, yoong.siang.song@intel.com, hong.aun.looi@intel.com,
 khai.wen.tan@intel.com
Date: Mon, 14 Dec 2026 07:54:56 +0000
Message-ID: <179723489695.3136.2814158415167313369@kernel.org>
In-Reply-To: <20261210072314.3450417-3-khai.wen.tan@linux.intel.com>
References: <20261210072314.3450417-3-khai.wen.tan@linux.intel.com>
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

Critical: 0 · High: 1 (2) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The kernel pointer leak can still reach userspace after this
  patch.
- [Low] The commit message describes the bug as "wrong receive
  timestamps" in tcpdump.

Pre-existing issues:
- [High] The patch dereferences igc's netdev_data in a new place, and in
  two igc RX modes that pointer refers to memory the skb does not own.
- [High] pskb_expand_head() (net/core/skbuff.c, the shinfo memcpy up to
  frags[nr_frags]) copies tx_flags, including SKBTX_HW_TSTAMP_NETDEV,…

--

af_packet: Fix wrong timestamps in tcpdump

This patch changes tpacket_get_timestamp() to resolve raw hardware
timestamps through skb_get_hwtstamp(). Drivers that use .ndo_get_tstamp(),
such as igc, then report correct receive timestamps on mmap'ed AF_PACKET
sockets. SOF_TIMESTAMPING_BIND_PHC is still unsupported on that path.

> The problem was noticed with the igc driver, which uses
> .ndo_get_tstamp() since commit 069b142f5819 ("igc: Add support for PTP
> .getcyclesx64()"): tcpdump showed wrong receive timestamps.

[Severity: Low]
Does "wrong receive timestamps" fully describe the old behavior? When igc
sets SKBTX_HW_TSTAMP_NETDEV, it stores ctx->rx_ts in the
skb_shared_hwtstamps union. That value is a pointer into the RX page:

drivers/net/ethernet/intel/igc/igc_main.c:igc_construct_skb() {
    ...
	skb_shinfo(skb)->tx_flags |= SKBTX_HW_TSTAMP_NETDEV;
	skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
    ...
}

The old tpacket_get_timestamp() passed shhwtstamps->hwtstamp (that pointer)
to ktime_to_timespec64_cond(). __packet_set_timestamp() then wrote it into
tp_sec/tp_nsec of the mmap ring, tagged TP_STATUS_TS_RAW_HARDWARE.

Any CAP_NET_RAW process that set PACKET_TIMESTAMP with
SOF_TIMESTAMPING_RAW_HARDWARE could rebuild the kernel address from
tp_sec and tp_nsec. The preceding helper commit only mentions the
pointer leak for failed device lookups.

Since this is Cc: stable, could the commit message say that it also closes
a kernel address disclosure?

> diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
> index c93a7ff7bd89b..75ef31e11bcf7 100644
> --- a/net/packet/af_packet.c
> +++ b/net/packet/af_packet.c
> @@ -461,10 +461,13 @@ static __u32 tpacket_get_timestamp(struct sk_buff *skb, struct timespec64 *ts,
>  {
>  	struct skb_shared_hwtstamps *shhwtstamps = skb_hwtstamps(skb);
>  
> -	if (shhwtstamps &&
> -	    (flags & SOF_TIMESTAMPING_RAW_HARDWARE) &&
> -	    ktime_to_timespec64_cond(shhwtstamps->hwtstamp, ts))
> -		return TP_STATUS_TS_RAW_HARDWARE;
> +	if (shhwtstamps && shhwtstamps->hwtstamp &&
> +	    (flags & SOF_TIMESTAMPING_RAW_HARDWARE)) {
> +		ktime_t tstamp = skb_get_hwtstamp(skb, 0, NULL);
> +
> +		if (ktime_to_timespec64_cond(tstamp, ts))
> +			return TP_STATUS_TS_RAW_HARDWARE;

[Severity: High]
Can a kernel pointer still reach the mmap ring through this branch?

skb_get_hwtstamp() assumes that the device returned by dev_get_by_napi_id()
is the driver that stored netdev_data:

net/core/skbuff.c:skb_get_hwtstamp() {
    ...
	orig_dev = dev_get_by_napi_id(skb_napi_id(skb));
	if (orig_dev) {
		...
		hwtstamp = netdev_get_tstamp(orig_dev, shhwtstamps, cycles);
    ...
}

If that device has no .ndo_get_tstamp, netdev_get_tstamp() returns the raw
union value:

include/linux/netdevice.h:netdev_get_tstamp() {
    ...
	if (ops->ndo_get_tstamp)
		return ops->ndo_get_tstamp(dev, hwtstamps, cycles);

	return hwtstamps->hwtstamp;
}

This looks reachable when an igc skb with SKBTX_HW_TSTAMP_NETDEV is
bridged or routed to a veth. skb_scrub_packet() and ____dev_forward_skb()
leave tx_flags and hwtstamps alone. On transmit, netdev_core_pick_tx()
overwrites the igc napi_id through the sender_cpu union:

net/core/dev.c:netdev_core_pick_tx() {
    ...
	u32 sender_cpu = skb->sender_cpu - 1;

	if (sender_cpu >= (u32)NR_CPUS)
		skb->sender_cpu = raw_smp_processor_id() + 1;
    ...
}

On the receiving veth with GRO enabled, the path is
veth_xdp_rcv()->napi_gro_receive()->__skb_mark_napi_id(). It stores the
veth NAPI ID, because the current value is not a valid NAPI ID.

dev_get_by_napi_id() then returns the veth. The veth has no
.ndo_get_tstamp, so the igc netdev_data pointer comes back as the
timestamp. The pointer is non-zero, so ktime_to_timespec64_cond() accepts
it, and tpacket_rcv() writes it into tp_sec/tp_nsec.

A container with CAP_NET_ADMIN and CAP_NET_RAW in its own netns could
enable GRO on its veth and read this. The recvmsg path through
__sock_recv_timestamp() uses the same helper and looks affected in the
same way.

Would it be better to fix this in skb_get_hwtstamp()? It could return 0
unless the resolved device really provides .ndo_get_tstamp. Another option
is to clear SKBTX_HW_TSTAMP_NETDEV when the skb is scrubbed or forwarded.

[Severity: High]
This is a pre-existing issue, but this call adds a new consumer of igc's
netdev_data. In two igc RX modes, that pointer refers to memory the skb
does not own. The recvmsg path through __sock_recv_timestamp() has hit
the same problem since 97dc7cd92ac6.

In legacy-rx mode, igc_construct_skb() points netdev_data into the RX
page. For frames up to IGC_RX_HDR_LEN, the data is copied into the skb and
the page is not attached:

drivers/net/ethernet/intel/igc/igc_main.c:igc_construct_skb() {
    ...
	skb_hwtstamps(skb)->netdev_data = ctx->rx_ts;
    ...
	} else {
		rx_buffer->pagecnt_bias++;
	}
    ...
}

igc_clean_rx_irq() calls igc_put_rx_buffer() before napi_gro_receive().
If dev_page_is_reusable() is false (a pfmemalloc or remote-node page), the
page is freed there:

drivers/net/ethernet/intel/igc/igc_main.c:igc_put_rx_buffer() {
    ...
	dma_unmap_page_attrs(...);
	__page_frag_cache_drain(rx_buffer->page,
				rx_buffer->pagecnt_bias);
    ...
}

Later, tpacket_rcv()->tpacket_get_timestamp()->skb_get_hwtstamp()->
igc_get_tstamp() reads tstamp->timer0 from the freed page and puts the
result in the mmap ring. If the page is reused instead, it goes back to
the NIC, and the read can return another frame's timestamp.

In AF_XDP zero-copy XDP_PASS mode, igc_clean_rx_irq_zc() sets
ctx->rx_ts = bi->xdp->data, which points into the UMEM frame. It then calls
xsk_buff_free(bi->xdp) right after igc_dispatch_skb_zc().

The comment there says the hardware timestamp was copied into a local
variable, but nothing seems to copy it. Hardware or userspace can rewrite
that frame before the skb reaches tpacket_rcv().

Should igc copy timer0/timer1 into storage the skb owns, instead of
keeping a pointer into the RX buffer?

[Severity: High]
This is a pre-existing issue, but can netdev_data also be left dangling
after pskb_expand_head()? The recvmsg path has used the same stale
pointer since 97dc7cd92ac6, and this patch adds the mmap ring as another
consumer.

pskb_expand_head() copies shinfo into the new head, including tx_flags
and the hwtstamps/netdev_data union, and then releases the old head:

	memcpy((struct skb_shared_info *)(data + size),
	       skb_shinfo(skb),
	       offsetof(struct skb_shared_info, frags[skb_shinfo(skb)->nr_frags]));

In igc's default build_skb mode, and in tsnep, netdev_data points into the
old head.

Suppose a generic XDP program without xdp.frags is attached to igc.
netif_receive_generic_xdp() sees headroom < XDP_PACKET_HEADROOM and calls
netif_skb_check_for_xdp(). For such programs, skb_cow_data_for_xdp()
always fails:

	if (!prog->aux->xdp_has_frags)
		return -EINVAL;

The code then falls back to pskb_expand_head() before the ptype_all taps
run. napi_id still resolves to igc, so
tpacket_rcv()->skb_get_hwtstamp()->igc_get_tstamp() reads timer0 from the
released buffer.

Usually igc has already recycled that half page to the NIC, so the
timestamp is stale. If the page was not reusable, skb_free_head() returns
it to the allocator. The read is then a use-after-free, and its result
reaches userspace.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210072314.3450417-1-khai.wen.tan%40linux.intel.com
