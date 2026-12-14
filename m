Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265683;
	b=ihXnLIcYGE4zbQHA0mcQWkfh+1ZycyOONYGRBA73ykKAdwsge4kOLd/aHBsV8L+kPlHQ
	 EuBXJmGHXs7Q2EqvMv35TWIDjakL1IQ8XlsC5+WtXz7kJrht0uQV0++iTj6vsUbKTuxtz
	 Gi0txap72s7cHUEngcYYQIOu+gRAS9Y3+8NHz8euRHKnSL6D06RSPTND+zYAvSkypd9+y
	 rBX1KkDm697ImaDVI65oEzh7r1m8GsPetgtpMoqnIn2QqyfzRuNCLEZAUTcLPDy69hwaY
	 z8sn0mf79a3ZCA3K2eMfRnjkfTVEw+kgBkZrX6kpdllPJL4/Tp9u1y1dwp/1p/R2DxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265683;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PsgamPUDLdOUg4fSHcbp5f7IfeDWzVduB68DSfYltXk=;
	b=s8l51jAIunhBUH+bbTz3q09ZtzdHbBOMXLYz+oQrBB64BZyoiVrDDNKopceZex9fQHvI
	 fT7qTSE/q5FWE5AH1MQ/kwdZ6MHa33bERmwXeQfLQT0BMs0IaRlhZtcae57KbzEgK9Ufc
	 /2VQhAj4XOE15h3NH7LzpJK8UoluVbx/on7QAIWZu4n35XbYZm3J24Z02gDwohYwOwSNO
	 05YseGCmy+y/XCgQxmCX7vYWQc50jWJ6gmK5Jd4yy427Yl+gGcabDF4hibIIthKRsDBST
	 bcCWENQlJEC32xrLklP/m93afQx8P8t3JNtIiGu1WV8ov3Xr40WiZ17Sl2RolbPmivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWPjcpyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54246606A33E;
	Mon, 14 Dec 2026 16:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWPjcpyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C60D1F01564;
	Mon, 14 Dec 2026 16:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265683;
	bh=PsgamPUDLdOUg4fSHcbp5f7IfeDWzVduB68DSfYltXk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cWPjcpyqOT+8C/UR1orBam/8Zxx+rS8ybcC/YCe8xKvtsly/DyuVNCVrN4+/4XcJl
	 Oj9twwB0f91Ncjex3MqrI9M/Yof07TVxkFJksxtrOzcZArzOZ0OCcBsJWEuQGYs4xg
	 k67OJObnNz8jLgPjbQdJFN68qLFOFKTOyJTr3xjLSNe3OlJgpq2vdABXRs5ohQ6I2s
	 l/DiomQscvXdqG0T5ZwtkGnWy5oA0RSNRGlsZ9IOgGDWhaPrrtK0P1zhXUW92UBT/w
	 E/BxdAfYqZwJLsy/fYzhKG+oIQn7AnOF/nAwdfGuMJTWLmV54v0+yXZj/2ALPeoWO+
	 G4RwrfnBqEH5Q==
Subject: Re: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in
 the CN9K refill
From: netdev-bot+sashiko@kernel.org
To: pierpaoloiannelli18@gmail.com
Cc: sgoutham@marvell.com, gakula@marvell.com, rkannoth@marvell.com,
 sbhatta@marvell.com, bbhushan2@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, sumang@marvell.com, stable@vger.kernel.org
Date: Mon, 14 Dec 2026 16:28:02 +0000
Message-ID: <179726568202.3136.2282152950229257696@kernel.org>
In-Reply-To: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
References: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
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

Critical: 0 (1) · High: 1 (2) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix assumes the xdp_buff popped from the software stack
  (`pool->xdp[--xdp_top]`, otx2_txrx.c:1518) is the buffer the NIX…
- [Low] The commit message understates what the CN9K bug did.

Pre-existing issues:
- [Critical] In otx2_xdp_rcv_pkt_handler() (otx2_txrx.c), `struct
  xdp_buff xdp` is declared with no initializer (line 1505).
- [High] Teardown frees stale XSK buffer slots.
- [High] The NIX write window is not limited to the AF_XDP frame.

--

octeontx2-pf: Do not add headroom to XSK buffers in the CN9K refill

When the RQ is backed by an xsk pool, this patch makes
otx2_refill_pool_ptrs() push the raw XSK buffer address into the aura
instead of bufptr + OTX2_HEAD_ROOM. This matches cn10k_refill_pool_ptrs()
and otx2_rq_aura_pool_init(). The aim is for the CN9K zero-copy receive
path to read packets from the address the hardware wrote to.

> The zero-copy receive path ignores cqe->sg.seg_addr and uses xdp->data as
> the start of the packet, so on CN9K every packet received after the first
> refill is read 128 bytes before the address the hardware wrote to: the
> program sees stale UMEM content at the front of the packet and data_end
> cuts off the tail.

[Severity: Low]
Does this description leave out part of the pre-fix impact?

Before this patch the NIX was handed xdp->data + 128. Separately,
otx2_rq_init() tells the hardware each buffer holds DMA_BUFFER_LEN(rbsize)
bytes, whatever the XSK frame size is:

otx2_rq_init() {
    ...
	aq->rq.lpb_sizem1 = (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;
    ...
}

Take a 2048-byte aligned chunk with any non-zero UMEM headroom. xdp->data
is then at chunk + 384 or later, so the pre-fix write started at
chunk + 512 or later.

A full-size XDP frame is around 1530 bytes: MAX_XDP_MTU plus
OTX2_ETH_HLEN, plus an 8-byte timestamp when enabled. So the device write
could run past the end of the chunk into the next one.

Jumbo MTUs don't trigger this, because otx2_xdp_setup() and
otx2_change_mtu() cap the MTU at MAX_XDP_MTU while XDP is attached. The
trigger is UMEM headroom.

Could the commit message mention that the bug also caused device writes
outside the UMEM chunk? It could also say that this patch reduces that
overrun by 128 bytes rather than removing it. That would help stable
triage.

> diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> index 90af9b9044aa0..e0eca3e9126dd 100644
> --- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> +++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
> @@ -442,7 +442,9 @@ int otx2_refill_pool_ptrs(void *dev, struct otx2_cq_queue *cq)
>  	while (cq->pool_ptrs) {
>  		if (otx2_alloc_buffer(pfvf, cq, &bufptr))
>  			break;
> -		otx2_aura_freeptr(pfvf, cq->cq_idx, bufptr + OTX2_HEAD_ROOM);
> +		otx2_aura_freeptr(pfvf, cq->cq_idx,
> +				  cq->rbpool->xsk_pool ? bufptr :
> +				  bufptr + OTX2_HEAD_ROOM);

[Severity: High]
Does this fully fix packets being read from the wrong address? The ZC
receive path still picks the buffer by popping the software stack, not
by looking at cqe->sg.seg_addr:

otx2_xdp_rcv_pkt_handler() {
    ...
	if (pool->xsk_pool) {
		xsk_buff = pool->xdp[--cq->rbpool->xdp_top];
    ...
}

otx2_xsk_pool_alloc_buf() tracks buffers only by their position on the
stack:

	pool->xdp[pool->xdp_top++] = xdp;

The two only stay in step if the hardware consumes aura pointers in
exactly the order software pops them.

otx2_napi_handler() handles the pend_cqe count that
otx2_nix_cq_op_status() snapshotted, and only then refills:

	if (rx_cq && rx_cq->pool_ptrs)
		filled_cnt = pfvf->hw_ops->refill_pool_ptrs(pfvf, rx_cq);

Suppose a packet arrives after the snapshot but before the refill. With
the same LIFO aura model the test harness uses:

  software stack [A,B,C], aura [A,B,C]
  pkt1: hardware takes C, NAPI pops C
  pkt2 arrives after the snapshot: hardware takes B, aura is [A]
  refill allocates D: software [A,B,D], aura [A,D]
  next poll: pkt2's CQE pops D, but pkt2 was written into B

D then delivers stale UMEM content to the socket. Its DMA address is
still posted in the aura, so the NIC can later write into a frame that
userspace owns. If userspace reposts D through the fill ring, can it end
up in the aura twice?

Would looking up the xdp_buff from cqe->sg.seg_addr be more robust here?
After this patch this applies to CN9K as well as CN10K.

[Severity: High]
This isn't a bug introduced by this patch. Now that CN9K also hands the
hardware xdp->data directly, is the NIX write window bounded by the XSK
frame size on either chip?

otx2_rq_init() programs:

	aq->rq.lpb_sizem1 = (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;

otx2_get_rbuf_size() returns either ALIGN(rbuf_size, 2048) or
rx-buf-len + 128. So the hardware assumes at least 1920 bytes per buffer,
and xsk_pool_get_rx_frame_size() is never consulted.

otx2_xsk_pool_alloc_buf() also rounds the start address up by as much as
127 bytes:

	*dma = OTX2_DATA_ALIGN(xsk_buff_xdp_get_dma(xdp));

xdp_umem_reg() allows UMEM headroom up to roughly 1344 bytes for
2048-byte chunks. With a headroom of 300, xdp->data lands at chunk + 640,
which leaves 1408 bytes. A full-size XDP frame is around 1530 bytes.

Can the NIC then DMA past the end of the chunk into the next chunk, or
past the end of the page or the UMEM? Without an IOMMU that would land in
an unrelated physical page.

The ZC path also doesn't clamp data_end to the frame:

	xsk_buff->data_end = xsk_buff->data + cqe->sg.seg_size;

Could a BPF program then access memory up to data_end beyond the frame,
possibly past the end of the UMEM vmap?

[Severity: Critical]
This is a pre-existing issue on the same ZC receive path. The XSK branch
of otx2_xdp_rcv_pkt_handler() never initializes the local xdp:

	struct xdp_buff xdp, *xsk_buff = NULL;
	...
	if (pool->xsk_pool) {
		xsk_buff = pool->xdp[--cq->rbpool->xdp_top];
		...
		act = bpf_prog_run_xdp(prog, xsk_buff);
		goto handle_xdp_verdict;
	}

The verdict code then uses xdp instead of xsk_buff:

	case XDP_PASS:
		*metasize = xdp.data - xdp.data_meta;
		break;
	case XDP_TX:
		...
		xdpf = xdp_convert_buff_to_frame(&xdp);

For XDP_TX, xdp_convert_buff_to_frame() dereferences xdp.rxq and writes
an xdp_frame at xdp.data_hard_start. Both are uninitialized stack. Can
this oops, or write to arbitrary kernel memory?

XDP_PASS returns false, and so does a failed xdp_do_redirect() on
xsk_buff. In both cases otx2_rcv_pkt_handler() goes on to build an skb
from the UMEM page:

  - otx2_skb_add_frag() calls skb_add_rx_frag() on that page without
    get_page().
  - The skb is marked for recycle.
  - skb_metadata_set() gets the garbage metasize.

The UMEM page isn't a page_pool page, so freeing the skb drops a page
reference the driver never took. Can repeated XDP_PASS packets underflow
the refcount of a pinned user page and free it while it is still mapped?

The popped xsk_buff is also never freed or returned, so the UMEM frame
appears to leak.

XDP_PASS is the usual fallback in AF_XDP programs, for example
bpf_redirect_map(&xsks_map, idx, XDP_PASS). So once a ZC socket is bound,
ordinary remote traffic looks able to reach this.

[Severity: High]
This is also a pre-existing issue. Can teardown free XSK buffers that the
driver no longer owns? The receive path pops a buffer without clearing
its slot:

	xsk_buff = pool->xdp[--cq->rbpool->xdp_top];

otx2_free_aura_ptr() then frees every non-NULL slot up to xdp_cnt:

	for (idx = 0 ; idx < pool->xdp_cnt; idx++) {
		if (!pool->xdp[idx])
			continue;

		xsk_buff_free(pool->xdp[idx]);
	}

Slots above xdp_top still point at buffers that were already redirected
to the AF_XDP socket, or already freed. For a redirected buffer,
xp_free() puts it back on pool->free_list.

The XSK pool stays bound across ifdown/ifup, ethtool -G/-L and MTU
changes. That gives this sequence:

  otx2_stop()->otx2_free_hw_resources()->otx2_free_aura_ptr()
  otx2_open()->otx2_rq_aura_pool_init()->xsk_buff_alloc()

which can hand a user-owned chunk back to the NIC. Could the NIC then DMA
into a frame that userspace is still reading? And if userspace also
reposts that frame through the fill ring, could it be posted twice?

In unaligned mode the same head might also be handed out twice. Releasing
it twice could then push free_heads_cnt past the end of free_heads.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210155502.270174-1-pierpaoloiannelli18%40gmail.com
