Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843267;
	b=EFPPgRDWmaZTLSOwy5e7rKGB69Ltpr9Bf8zRJQI2n4rEYgFM1M6IoARc46cWhac1zKw/
	 DdpfEKo5w0+raCUzz44ioRhtLNHnqs+Q3yC8gkfM7qu5wTAylGuTyKZUtnQneApNlIwtC
	 0b92FOIVidrzanls9ko2S06IL4iqqTLHNZA5EJAHXOLsB29fvG6wHzAt10aMau8F6F2hA
	 98W81uWf4qEyYPxE2yb49jgr2xzxh+91545lnNblbqvQdNF9SMtdomz+NhqKtTOqKliNS
	 Yz0849+moMpG+afhGk0PKDPbigQ+GryfiZLq9SFtBcE7gn0OPVX0y1TyfLSa2yHzEQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843267;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=C+ebPVrCqEUqKE3w2y8Q9RASJ2CKKgxmIfDKMPiq2n8=;
	b=GhIqahJPt9GCHit8YrPW+wAlU6s8+fcYD57VkmW1D//9pE2qAIbcnhpAEvWuIZETMGlr
	 tZjrQ+6UY+FJ70KFrzhHRcP64HIv+c6Z5HGyA1Twwi7SFM7I+eZW3fDFg6sUbdTgrlW4X
	 gma12XwOb/upC9kK9/iYCPF+vtDKFUxsx2wPumRW5Nhkzwfie/MViP7bP9bVhwicuBJ+T
	 qi3H02Nh4xrIZAfJIO/TF30LVXgz8G3VhTfDb5LhXhYiRr2h4wljMETyI4gPfXVwoOjLW
	 teWkR5wiLBFFWjzFZ1cKGyR6YgNIV/qM7rnNlHe0zJdpwnmrVGd7jZqL7lLwkwaWNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="g75FmYm/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B41606A31A;
	Mon, 21 Dec 2026 08:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g75FmYm/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6991F000D9;
	Mon, 21 Dec 2026 08:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843267;
	bh=C+ebPVrCqEUqKE3w2y8Q9RASJ2CKKgxmIfDKMPiq2n8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g75FmYm/E1sN/FXAWl509M+hCm8wvcfl3D2sc1FPsgxtkpsxFysQD9ysksMfnDkqT
	 zMwfZ+9tIUe7gZZyGhl1eS8jGSLNKsqtjm8HCBZ16gu660eDYmy5G/VlrYhNEmXJ1B
	 xK24nHqKTBK3zuEL6OyQDxY2Up/THPHR7V7TUCveI2jLcfOyaIXgBiw/4F/jNst1Zb
	 5W8es8JoUxVqIiYeFI3bKydRFT2StpK0XgyQnAC+IF4Me8vOp8a+DGKDptF7l2TdF0
	 7jlrKcdpArcgYLj8CRmaDn/bs11vC4CxfJdqvdcZKmUxSU/Vjlhj3gGX9YGsBwtYpw
	 H6ommyvcnoMHg==
Subject: Re: [PATCH net] net: ena: reject RX buffer lengths that do not fit
 the RX buffer
From: netdev-bot+sashiko@kernel.org
To: guozh23@xiaopeng.com
Cc: akiyano@amazon.com, darinzon@amazon.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 08:54:25 +0000
Message-ID: <179784326595.3147.5052143022864246274@kernel.org>
In-Reply-To: <20261217072119.2322363-1-guozh23@xiaopeng.com>
References: <20261217072119.2322363-1-guozh23@xiaopeng.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new length check runs too late and does not cover the XDP
  path.
- [High] The new check in ena_rx_skb() compares only ena_bufs[i].len with
  rx_info->ena_buf.len.
- [High] Regression: the new check falsely rejects valid XDP_PASS packets
  and resets the device.
- [Medium] The up-front check loop in ena_rx_skb() reads
  rx_buffer_info[req_id].ena_buf.len for every descriptor before any is…
- [Low] The commit message leaves out two things a maintainer or stable
  backporter needs.
- [Low] net: ena: ena_rx_skb() length check precedes NULL page check for
  bad_req_id

--

net: ena: reject RX buffer lengths that do not fit the RX buffer

This patch adds a check to ena_rx_skb(). Before any fragment is consumed,
it compares the length the device reported for each RX completion
descriptor with the size of the RX buffer behind it. If a length is too
large, the patch bumps a new bad_length ethtool counter, resets the device
and drops the packet.

> diff --git a/drivers/net/ethernet/amazon/ena/ena_ethtool.c b/drivers/net/ethernet/amazon/ena/ena_ethtool.c
> index e441ed6a8d35a..cac1f42e3fe28 100644
> --- a/drivers/net/ethernet/amazon/ena/ena_ethtool.c
> +++ b/drivers/net/ethernet/amazon/ena/ena_ethtool.c
> @@ -128,6 +128,7 @@ static const struct ena_stats ena_stats_rx_strings[] = {
>  	ENA_STAT_RX_ENTRY(dma_mapping_err),
>  	ENA_STAT_RX_ENTRY(bad_desc_num),
>  	ENA_STAT_RX_ENTRY(bad_req_id),
> +	ENA_STAT_RX_ENTRY(bad_length),

[Severity: Low]
This adds a user-visible ethtool -S counter, plus a new u64 in struct
ena_stats_rx, in a patch tagged for stable. The commit message doesn't
mention it. Could it be called out there?

Also, these are packets dropped because of an invalid length. Would they
be better reported through the standard rx_length_errors / rx_errors
fields? ena_get_stats64() currently hardcodes:

    stats->rx_length_errors = 0;

The commit message also leaves out the threat model.
ena_com_add_single_rx_desc() already gives the device the buffer size:

    desc->length = ena_buf->len;

So a conforming device should never report more than that. The only
evidence offered is a userspace copy of ena_rx_skb() run under ASan.
Could the message say that this is hardening against a buggy or untrusted
device?

[ ... ]

> diff --git a/drivers/net/ethernet/amazon/ena/ena_netdev.c b/drivers/net/ethernet/amazon/ena/ena_netdev.c
> index 560b20a5861c8..863d420484bc2 100644
> --- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
> +++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
> @@ -962,6 +962,24 @@ static struct sk_buff *ena_rx_skb(struct ena_ring *rx_ring,
>  	void *buf_addr;
>  	int buf_offset;
>  	u16 buf_len;
> +	u32 i;
> +
> +	for (i = 0; i < descs; i++) {
> +		rx_info = &rx_ring->rx_buffer_info[ena_bufs[i].req_id];
> +
> +		if (likely(ena_bufs[i].len <= rx_info->ena_buf.len))
> +			continue;

[Severity: Low]
This loop now runs before the existing NULL page check further down
in ena_rx_skb(). It reads rx_info->ena_buf.len without knowing
whether the slot holds a buffer at all. A req_id that points at an
empty slot used to be caught and reported like this:

    if (unlikely(!rx_info->page)) {
        ...
        ena_increase_stat(&rx_ring->rx_stats.bad_req_id, 1,
                          &rx_ring->syncp);
        ena_reset_device(adapter, ENA_REGS_RESET_INV_RX_REQ_ID);

ena_setup_rx_resources() allocates rx_buffer_info with vzalloc(), so a
slot that was never filled has page == NULL and ena_buf.len == 0.

A slot that was already consumed has its page set to NULL by the
consume loop, but it keeps its old ena_buf.len. That value can be
small after partial page reuse.

In both cases a non-zero length from the device trips the new check
first. The completion is then counted as bad_length and logged as an
invalid RX buffer length. The reset reason becomes
ENA_REGS_RESET_RX_DESCRIPTOR_MALFORMED instead of
ENA_REGS_RESET_INV_RX_REQ_ID.

The packet is still dropped and the device is still reset, so this
only affects diagnostics. But bad_req_id and the reset reason are
what someone debugging a misbehaving device would look at.

Could the loop check rx_info->page first and keep reporting those
completions as bad_req_id with ENA_REGS_RESET_INV_RX_REQ_ID? That
would also avoid comparing against a zeroed or stale ena_buf.len.

[Severity: High]
Does this comparison account for the offset the device supplies for the
first descriptor? ena_com_rx_pkt() copies it from the completion without
validating it:

    ena_rx_ctx->pkt_offset = cdesc->offset;

ena_clean_rx_irq() then adds it before calling ena_rx_skb():

    rx_info->buf_offset += pkt_offset;

ena_alloc_rx_buffer() sets up the buffer like this:

    ena_buf->paddr = dma + headroom;
    ena_buf->len = ENA_PAGE_SIZE - headroom - tailroom;

So the real bound is pkt_offset + len <= ena_buf.len. A malformed
completion can overshoot by up to 255 bytes and still pass this check.

Here is an example on x86_64 without XDP: headroom 64, tailroom 320,
ena_buf.len 3712. A completion with len 3712 and offset 255 passes the
check. buf_offset becomes 319, and then:

    buf_len = SKB_DATA_ALIGN(len + buf_offset + tailroom);   /* 4352 */

Page reuse fails. napi_build_skb(buf_addr, 4352) then places
skb_shared_info at page offset 4032, ending 256 bytes past the end of the
page. Later writes to shinfo->frags from skb_add_rx_frag() or GRO would
land out of bounds.

Would a bound like this cover the offset, XDP head and tail adjustment,
and page reuse?

    rx_info->buf_offset + ena_bufs[i].len <= rx_ring->rx_headroom + rx_info->ena_buf.len

[Severity: High]
Can this check reject valid XDP_PASS packets and reset the device? On
ENA_XDP_PASS, ena_xdp_handle_buff() replaces the device values with the
XDP-adjusted ones:

    if (ret == ENA_XDP_PASS) {
        rx_info->buf_offset = xdp->data - xdp->data_hard_start;
        rx_ring->ena_bufs[0].len = xdp->data_end - xdp->data;
    }

If the program grows the head with bpf_xdp_adjust_head(ctx, -D), len can
be larger than ena_buf.len while the data still fits in the page.

With XDP attached, rx_headroom is XDP_PACKET_HEADROOM (256), so
ena_buf.len is 3520. A full frame at ENA_XDP_MAX_MTU is 3512 bytes.

Take a program that pushes a 20-byte header and returns XDP_PASS. That
gives buf_offset 236 and len 3532. This loop sees 3532 > 3520, bumps
bad_length, calls ena_reset_device(adapter,
ENA_REGS_RESET_RX_DESCRIPTOR_MALFORMED) and returns NULL.

Before this patch the packet was handled fine:
buf_len = SKB_DATA_ALIGN(3532 + 236 + 320) = 4096, which fits the page
exactly.

With such a program loaded, wouldn't every full-sized packet now reset the
device? Bounding buf_offset + len against rx_headroom + ena_buf.len, as
suggested above, seems to avoid this too.

> +
> +		adapter = rx_ring->adapter;
> +		netif_err(adapter, rx_err, rx_ring->netdev,
> +			  "Invalid RX buffer length %u > %u. qid %u req_id %u\n",
> +			  ena_bufs[i].len, rx_info->ena_buf.len,
> +			  rx_ring->qid, ena_bufs[i].req_id);
> +		ena_increase_stat(&rx_ring->rx_stats.bad_length, 1,
> +				  &rx_ring->syncp);
> +		ena_reset_device(adapter, ENA_REGS_RESET_RX_DESCRIPTOR_MALFORMED);
> +		return NULL;
> +	}

[Severity: High]
Does this check run early enough? By the time ena_rx_skb() runs,
ena_clean_rx_irq() has already used the unvalidated length:

ena_clean_rx_irq()
    dma_sync_single_for_cpu(rx_ring->dev,
                            dma_unmap_addr(&rx_info->ena_buf, paddr) + pkt_offset,
                            rx_ring->ena_bufs[0].len,
                            DMA_FROM_DEVICE);
    ...
    if (ena_xdp_present_ring(rx_ring))
        xdp_verdict = ena_xdp_handle_buff(rx_ring, &xdp, ena_rx_ctx.descs);

    if (xdp_verdict == ENA_XDP_PASS)
        skb = ena_rx_skb(rx_ring, ...

ena_xdp_handle_buff() also builds the xdp_buff from that length:

    xdp_prepare_buff(xdp, page_address(rx_info->page),
                     rx_info->buf_offset,
                     rx_ring->ena_bufs[0].len, false);

With XDP attached, the BPF program runs with data_end past the RX page.
Direct packet access, bpf_xdp_load_bytes() and bpf_xdp_store_bytes() can
then reach beyond the page.

For XDP_DROP, XDP_ABORTED, XDP_TX and XDP_REDIRECT, ena_rx_skb() is never
called. The check, the bad_length counter and the reset never run.

xdp_convert_buff_to_frame() catches data_end > hard_end for XDP_TX and
devmap redirect, but only after the program has run. AF_XDP copy mode uses
the xdp_buff directly.

On XDP_PASS, the rewrite in ena_xdp_handle_buff() quoted above causes
another gap. bpf_xdp_adjust_head(ctx, +D) shrinks len and grows
buf_offset. Take headroom 256, ena_buf.len 3520, a device length of 3900
and a head adjust of +400. len becomes 3500 and passes this check, but
buf_len = SKB_DATA_ALIGN(3500 + 656 + 320) = 4480. napi_build_skb() then
places skb_shared_info past the page.

The commit message says:

  "Validate the length reported for every fragment against the size of the
   buffer it refers to before any of the fragments is consumed"

Does that hold for these consumers? Would the check fit better in
ena_clean_rx_irq() right after ena_com_rx_pkt(), or inside
ena_com_rx_pkt(), before the DMA sync and the XDP dispatch?

[Severity: Medium]
Does validating everything first and consuming afterwards still hold when
one packet uses the same req_id twice? ena_com_rx_pkt() only checks the
range:

    if (unlikely(ena_buf[i].req_id >= q_depth))
        return -EIO;

The consume loop changes the same rx_info state after this check has run,
for example in ena_try_rx_buf_page_reuse():

    rx_info->page_offset += buf_len;
    ena_buf->paddr += buf_len;
    ena_buf->len -= buf_len;

So the second use of a repeated req_id is checked against the original
ena_buf.len but consumed with the advanced page_offset.

Here is an example on x86_64 without XDP. len1 = 1664 gives buf_len1 =
2048, reuse succeeds, and page_offset becomes 2048. len2 = 3712 passes the
stale check, and then:

    skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags, rx_info->page,
                    page_offset + buf_offset, len, buf_len);

describes data up to page offset 5824, which is 1728 bytes past the end of
the page.

Without reuse, the second use passes a NULL rx_info->page to
skb_add_rx_frag(), and the req_id is put into free_ids twice. That part
predates this patch, but the new length bound doesn't hold in this case
either. Should duplicate req_ids within a packet be rejected as well?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217072119.2322363-1-guozh23%40xiaopeng.com
