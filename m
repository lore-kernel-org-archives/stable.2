Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798070959;
	b=QKNEAVFPhNTAwHREEHrnZnk8nRsefVosGAZqlM0H2TDDunzYKOPKRWiYsmgRWjkKN1mv
	 6AxD4ZZ0s+5NPOST+g1z7w8F58yyUabwkyl3bWEa718bubbUb5YijdNUokURyBG+CyPAH
	 dMe9e9KOAVF7O44uOtB4p65cnkh/kGSjEw99TUUUsVFqXMmXpxOetFMFdiOJNKtelcqIa
	 Gitv4ZfSNkszjgapS6RfjezbkDwi7kZvhL7ZvWJeKG4TOeynDX24rnUw4042lpO8cQ5QZ
	 yniNVNfwhHYjHLgY7i90Axy2AzYfBSyElcGtCOeesS0URiOkLRVW7rSnudZAypHKndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798070959;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PvHCG0LYd1+i9N1VzoCItGg+1BCUTgpKbG50i1qpmw4=;
	b=1B8oYpR9gt6ipAYOHtjTzAKCn9sqQcXq+P2Cd8vHEueQXCRIjVPq78JGX8LHl4KgenM0
	 op4HgVXPRIhltrjj0eaKcjhHlrcr6HLdbAAjFjU4LT/m+RuTBXcJsFxoMHBzwizS/Hg+I
	 Jb7QtvcxwhQDrItJP1Oic/rLKZEl4JfR9/47SYtsVnECmIz97247EDBG7i5oxsB6VEy1r
	 px7uKW/7qHFvpCibY3qicvm3PG8gZCtDZfreBauvhWp553dWocx04BEyU7B5iya2hPuWS
	 zAHnQeCngvUwvjhZpawBp7oEo/b4fGMfXY5BX/WPKGRdAPbmflA4EazHmG1HF44Gzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHVtU0hD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE354606A31A;
	Thu, 24 Dec 2026 00:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHVtU0hD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431721F000D9;
	Thu, 24 Dec 2026 00:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798070958;
	bh=PvHCG0LYd1+i9N1VzoCItGg+1BCUTgpKbG50i1qpmw4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MHVtU0hDUp59X2JCSbD93V9tzGfr3Kj62jbNAJe48or+LXJRvS22Nx/+xsRqRtNJM
	 qxVK4jctxXKgzje5vlAOKG7hl7XIAsWgcGP01eXHGOr50B11HJTpDiUGSMFQ/DEzzc
	 hx4AQQGoSOmf9QPrpkNQf7EQi7KlrcvzyGl+t1fR/aSTSMu8Z+UoUOkX4ctBb13Wjq
	 JDyGVvda3BGUEQe7x4FSnVtxAuY0jqrQfkjXCIMv0q4Rn8S6W4EcHeNW+Ij+aBgMl/
	 I1t2hCC8ZeR3G/VFbmQbPQAe2GKxQKUmhoHdxcxZ69HnpdpVMJh77vKo6JmPnqcuZm
	 yO8IR/EbLmaSg==
Subject: Re: [PATCH net] net: typhoon: validate the receive descriptors before
 using them
From: netdev-bot+sashiko@kernel.org
To: liuc63@xiaopeng.com
Cc: dave@thedillows.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, linqj@xiaopeng.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 24 Dec 2026 00:09:17 +0000
Message-ID: <179807095784.179043.17624265179855758425@kernel.org>
In-Reply-To: <20261220060905.1692872-1-liuc63@xiaopeng.com>
References: <20261220060905.1692872-1-liuc63@xiaopeng.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix only checks the range of the device-written index.
- [Medium] The new `idx >= RXENT_ENTRIES` branch in typhoon_rx() skips
  the descriptor without returning any buffer to the rxBuff free ring.
- [Low] The commit message says more than the code does and leaves out
  context stable needs.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  makes it worse.
- [High] This problem wasn't introduced by this patch, but typhoon_rx()
  has no read barrier between reading the device-written ready index and…

--

net: typhoon: validate the receive descriptors before using them

This commit adds two checks to typhoon_rx(). Descriptors whose buffer
index is RXENT_ENTRIES or more are dropped. Descriptors whose frame length
is larger than PKT_BUF_SZ are dropped too. The goal is to stop a
misbehaving device from making the driver index past tp->rxbuffers[] or
call skb_put() past the end of the receive buffer.

> Drop descriptors that do not describe a ring entry or a buffer, in the
> same way as the error descriptors handled above them.

[Severity: Low]
Is this accurate for the idx check? The new pkt_len > PKT_BUF_SZ branch
calls typhoon_recycle_rx_skb(), like the TYPHOON_RX_ERROR path does. The
new idx >= RXENT_ENTRIES branch only advances rxaddr and continues. It
does not recycle a buffer, and nothing is logged or counted.

This patch carries Fixes: and Cc: stable. Could the message also say that
a working device can't hit either condition? The driver only ever posts
r->virtAddr = idx with idx < RXENT_ENTRIES. typhoon_start_runtime() also
caps the firmware frame size:

typhoon_start_runtime() {
    ...
	INIT_COMMAND_NO_RESPONSE(&xp_cmd, TYPHOON_CMD_SET_MAX_PKT_SIZE);
	xp_cmd.parm1 = cpu_to_le16(PKT_BUF_SZ);
    ...
}

So the change looks like hardening against a broken or malicious device.

> diff --git a/drivers/net/ethernet/3com/typhoon.c b/drivers/net/ethernet/3com/typhoon.c
> index fadc86907ec2c..4cbedf86f9136 100644
> --- a/drivers/net/ethernet/3com/typhoon.c
> +++ b/drivers/net/ethernet/3com/typhoon.c
> @@ -1666,6 +1666,10 @@ typhoon_rx(struct typhoon *tp, struct basic_ring *rxRing, volatile __le32 * read
>  	while (rxaddr != local_ready && budget > 0) {
>  		rx = (struct rx_desc *) (rxRing->ringBase + rxaddr);
>  		idx = rx->addr;

[Severity: High]
This isn't a bug introduced by this patch, but is a read barrier missing
between the read of the ready index and the reads of the descriptor?

The only barrier on this path is the rmb() at the top of typhoon_poll(),
and it runs before the index is read. typhoon_rx() then does:

	local_ready = le32_to_cpu(*ready);
	rxaddr = le32_to_cpu(*cleared);
	while (rxaddr != local_ready && budget > 0) {
		rx = (struct rx_desc *) (rxRing->ringBase + rxaddr);
		idx = rx->addr;

There is no dma_rmb() between the *ready load and the loads of rx->addr,
rx->flags, rx->frameLen, rx->rxStatus and rx->vlanTag.

On weakly ordered CPUs such as arm64 or powerpc, can the descriptor loads
complete before the index load? The driver would then see the new ready
index together with the descriptor left from the previous pass around the
ring.

A stale descriptor like that has rx->addr < RXENT_ENTRIES and frameLen <=
PKT_BUF_SZ, so it passes both new checks. Slot k may already have been
posted again and still belong to the card. The driver would then unmap
tp->rxbuffers[k] and pass it up the stack, or recycle it again. If the
earlier refill failed, it would dereference a NULL skb instead. Either
way, the real completion at that ring position is lost.

> +		if (idx >= RXENT_ENTRIES) {
> +			typhoon_inc_rx_index(&rxaddr, 1);
> +			continue;
> +		}

[Severity: Medium]
Can this skip path leak receive buffers? It returns nothing to the rxBuff
free ring. Suppose the card used up a posted buffer and then reported it
with a garbage rx->addr. The driver can't tell which tp->rxbuffers[k] that
was.

That slot keeps skb != NULL and its DMA mapping stays live.
typhoon_fill_free_ring() then skips it:

typhoon_fill_free_ring() {
    ...
		if (rxb->skb)
			continue;
		if (typhoon_alloc_rx_skb(tp, i) < 0)
			break;
    ...
}

So slot k is never posted again. Whether every bad descriptor matches a
used-up buffer depends on the firmware. If it does, the card runs out of
rx buffers after at most RXENT_ENTRIES such descriptors. Receive then
stalls until the interface is brought down and up. Nothing is logged or
counted on this path, so the stall would be hard to diagnose.

>  		rxb = &tp->rxbuffers[idx];
>  		skb = rxb->skb;
>  		dma_addr = rxb->dma_addr;

[Severity: High]
Can a descriptor still use a slot that holds no buffer? The new check only
bounds idx. Any index below RXENT_ENTRIES passes, but rxb->skb can
legitimately be NULL for an in-range slot.

typhoon_alloc_rx_skb() clears the slot before it can fail:

typhoon_alloc_rx_skb() {
    ...
	rxb->skb = NULL;

	if ((ring->lastWrite + sizeof(*r)) % (RXFREE_ENTRIES * sizeof(*r)) ==
				le32_to_cpu(indexes->rxBuffCleared))
		return -ENOMEM;

	skb = netdev_alloc_skb(tp->dev, PKT_BUF_SZ);
	if (!skb)
		return -ENOMEM;
    ...
}

typhoon_recycle_rx_skb() also clears the slot when there is no room in the
ring. If the refill in typhoon_rx() fails, rxb->dma_addr still holds the
address that was just unmapped. Empty slots are refilled only when
typhoon_poll() finds the free ring completely empty.

Suppose the device then completes a descriptor whose rx->addr names one of
these slots. The copybreak path does:

	skb_copy_to_linear_data(new_skb, skb->data, pkt_len);

and the normal path does:

	new_skb = skb;
	skb_put(new_skb, pkt_len);

Both dereference a NULL skb in NAPI context.

The descriptor may instead have TYPHOON_RX_ERROR set, or go through the
new pkt_len > PKT_BUF_SZ branch. In that case typhoon_recycle_rx_skb()
posts the stale address back to the card:

	r->virtAddr = idx;
	r->physAddr = cpu_to_le32(rxb->dma_addr);

Does that give the device a DMA address that is already unmapped? That
memory may now belong to an skb in the stack.

The commit message says the patch drops descriptors that "do not describe
a ring entry or a buffer". Should it also drop descriptors whose
rxb->skb is NULL, like the rxb->skb check in typhoon_free_rx_rings()?
Should rxb->dma_addr also be cleared or invalidated once the buffer is
unmapped?

> @@ -1678,6 +1682,10 @@ typhoon_rx(struct typhoon *tp, struct basic_ring *rxRing, volatile __le32 * read
>  		}
>  
>  		pkt_len = le16_to_cpu(rx->frameLen);
> +		if (pkt_len > PKT_BUF_SZ) {
> +			typhoon_recycle_rx_skb(tp, idx);
> +			continue;
> +		}

[Severity: High]
This is a pre-existing issue, but this patch adds two more paths that hit
it. Can typhoon_rx() loop forever in NAPI softirq?

The loop ends only when rxaddr == local_ready or when budget reaches 0.
local_ready comes from *ready, which is indexes->rxHiReady or
indexes->rxLoReady. Both live in coherent memory that the device writes,
and neither is validated.

typhoon_inc_rx_index() keeps rxaddr a multiple of sizeof(struct rx_desc),
modulo RX_ENTRIES * sizeof(struct rx_desc). If local_ready is misaligned
or outside that range, rxaddr never matches it. The loop then ends only
through budget--, which runs only after netif_receive_skb().

Three paths continue without using any budget: the existing
TYPHOON_RX_ERROR path, the new idx >= RXENT_ENTRIES path, and this new
pkt_len > PKT_BUF_SZ path. Before this patch, out-of-range idx and
oversize descriptors went on to use budget, or crashed. Now a device that
writes a bad ready index and fills the ring with such descriptors can keep
the CPU looping with BH disabled.

rxaddr is also seeded unchecked from *cleared and used directly as an
offset into rxRing->ringBase.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220060905.1692872-1-liuc63%40xiaopeng.com
