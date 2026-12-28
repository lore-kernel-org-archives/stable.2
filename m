Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448981;
	b=5knJWmhc9UXK/Jc61Czoa2lPQhJEFNLhX0Qu8ISVcknJ1f9yTRjbFXYj3nYXkzjIQb6S
	 Wo09+AuINz+Oxq5BW+BOIBIlcf01lmduT45uWBWQyN5JNc92pDGchU3+Gs1g/u+soE+pN
	 w53jnZNdnOi5TsXXuf6iRPUa7cXg6FU0Hmyy2gn9lKfkcyX9VR/gi34ZpMwjcLzVmWXUn
	 fgjoBy50LTZuiIhUueCcsq6kr6+FmQdFq6kwkGIrcE1hqsKm9wgjTo8v9ABDk1JVuPRK6
	 Tq64OOEFvFSjDsspJwBySf3WerSAGU8xkHq1rCumeEZMbMJVIHFS74VM+ZYZRIBjZcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448981;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Y7zfALesau5NTWQhzAVjI/1UYekCyjDmVC1MTfcEp9M=;
	b=P1yG3jiPJQkWGBzGA2+PATCh9Xqhg6AUBCQlcOkgGXYjr3iGJo2gm6BgqiRo+uVKg5r4
	 mQTilmxBoev0o+SPQRSNkfq+4Am+Pdn6tORAfzEo5Z4kdSlW59LJnI6fVDhQmzXuNR/E6
	 R8X2/hrqffvYTDV7i+SEdcLtEqBNMcdss6d+DoOUWGQo+Z4uQsOfBuitRxLGPmT6Qihu1
	 bHzpV4Fc2AhzfDKtrxXBV1dQvyRvMhrJoKGx0IFLAi6qdLQ30PmfmG6MEDR1FlyrwFP7L
	 p7M97+0wBlV0vGr6Sqr6b64t19lsGrdMQsD+zaTp+51pXCAlD2cCJi5D+o5+awQhfgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaEJmoJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8D6606A697;
	Mon, 28 Dec 2026 09:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaEJmoJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC60D1F000DA;
	Mon, 28 Dec 2026 09:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798448980;
	bh=Y7zfALesau5NTWQhzAVjI/1UYekCyjDmVC1MTfcEp9M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iaEJmoJLg3F1LYpUceJ9l5tDA8gjIICDZAwDwFCJTqCKVp+oHuyp6RBabUOXm1PLf
	 +ZvoKra75gKG5GJ0003VYeSlllD6sv3wPuhsjjOt0shLuk06Cqz79vt2Yvg9D1SBae
	 RJIlBqnJXEN4FWvFjKTa+46D8PB4NngrNY8wk/IVHhvUva/RnjWx8V1XcYV2KGW2mN
	 HXC1kkGHzPV8eTZTqQ066cAzv+zl7m/x1C7bEtEnSYZnpX2F4/VdLFVStixygdMkxX
	 SktTP3SdIHAHGIMgFnJ/DD3/T7oQptVbGewiejGa2uV3x+NRMEU/2ty06f/kJFXm5D
	 whjAsK5rNV+IA==
Subject: Re: [PATCH net v3] net: slicoss: reject transmit completions that
 name an invalid buffer
From: netdev-bot+sashiko@kernel.org
To: guozh23@xiaopeng.com
Cc: LinoSanfilippo@gmx.de, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 09:09:39 +0000
Message-ID: <179844897946.179043.15391016483133311232@kernel.org>
In-Reply-To: <20261224083823.2951452-1-guozh23@xiaopeng.com>
References: <20261224083823.2951452-1-guozh23@xiaopeng.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 2 (2) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new SLIC_SKIP_STAT_DESC_IDX path in slic_xmit_complete()
  consumes a completion with an unusable handle but does nothing about…
- [Medium] slic_next_compl_idx() tests stat->status and then reads
  stat->hnd from the same coherent DMA descriptor with no dma_rmb() in…
- [Low] The commit message does not mention that the patch changes how
  the slic_xmit_complete() loop in…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  slic_xmit_complete() still trusts any in-range completion index…
- [High] This problem wasn't introduced by this patch, but
  slic_handle_receive() passes a device-written 16-bit length to…
- [Medium] This problem wasn't introduced by this patch, but slic_poll()
  is not told when slic_xmit_complete() stops at SLIC_MAX_TX_COMPLETIONS…
- [Medium] This problem wasn't introduced by this patch, but
  slic_xmit_complete() publishes txq->done_idx to the lockless reader in…
- [Low] This problem wasn't introduced by this patch, but the 'no skb
  found for desc idx' warning in slic_xmit_complete() is a plain…

--

net: slicoss: reject transmit completions that name an invalid buffer

This commit bounds the TX buffer index that slic_next_compl_idx() derives
from the device-written status descriptor. Out of range values are returned
as SLIC_SKIP_STAT_DESC_IDX, which slic_xmit_complete() warns about and skips.
The completion loop is also changed to a fixed number of iterations.

> Return SLIC_SKIP_STAT_DESC_IDX for such an index and have
> slic_xmit_complete() warn about it and continue draining the status ring,
> in the same way as it already does for a completion that has no skb.  A
> low field of zero, whose computed index is 0xffffffff, now takes this path
> too instead of ending the loop.

[Severity: Low]
This isn't a bug, but could the commit message also mention the new loop
bound in slic_xmit_complete() in drivers/net/ethernet/alacritech/slicoss.c?

The old loop counted only completions with a valid skb:

	} while (frames < SLIC_MAX_TX_COMPLETIONS);

The new one counts every consumed status descriptor, including the existing
"no skb found" completions:

	for (i = 0; i < SLIC_MAX_TX_COMPLETIONS; i++) {

The reason is only given in the v3 changelog below the --- line, which is
dropped when the patch is applied.

> diff --git a/drivers/net/ethernet/alacritech/slicoss.c b/drivers/net/ethernet/alacritech/slicoss.c
> index 9456ffd5067e8..366bf5878154c 100644
> --- a/drivers/net/ethernet/alacritech/slicoss.c
> +++ b/drivers/net/ethernet/alacritech/slicoss.c
> @@ -91,6 +91,8 @@ static unsigned int slic_next_compl_idx(struct slic_device *sdev)
>  		return SLIC_INVALID_STAT_DESC_IDX;
>  
>  	idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;
> +	if (idx >= SLIC_NUM_TX_DESCS)
> +		idx = SLIC_SKIP_STAT_DESC_IDX;

[Severity: Medium]
Is a dma_rmb() needed in slic_next_compl_idx() between the stat->status test
and the stat->hnd read?

drivers/net/ethernet/alacritech/slicoss.c:slic_next_compl_idx() {
	...
	if (!stat->status)
		return SLIC_INVALID_STAT_DESC_IDX;

	idx = (le32_to_cpu(stat->hnd) & 0xffff) - 1;
	...
}

The descriptors come from dma_alloc_coherent() in slic_init_stat_queue(), and
nothing orders these two loads. On a weakly ordered CPU, can the driver see
the new status together with the 0 it stored in stat->hnd at the last reset?

In that case idx becomes 0xffffffff and the new check turns it into
SLIC_SKIP_STAT_DESC_IDX. The descriptor is then cleared, "invalid tx
completion idx" is logged, and a valid completion from working hardware is
lost along with its skb and DMA mapping.

The missing barrier predates this patch, and the same stale read used to end
the loop. The new check and this statement in the commit message do depend on
the read being ordered, though:

    An index that does not name a ring entry can only come from faulty or
    malicious hardware.

Would adding dma_rmb() after the status test close this?

>  	/* reset desc */
>  	stat->hnd = 0;
>  	stat->status = 0;
> @@ -348,15 +350,23 @@ static void slic_xmit_complete(struct slic_device *sdev)

[ ... ]

> -	do {
> +	for (i = 0; i < SLIC_MAX_TX_COMPLETIONS; i++) {
>  		idx = slic_next_compl_idx(sdev);
>  		if (idx == SLIC_INVALID_STAT_DESC_IDX)
>  			break;

[Severity: Medium]
This is a pre-existing issue, but what happens when slic_xmit_complete()
stops at SLIC_MAX_TX_COMPLETIONS with status descriptors still pending?

The limit is 100, while the TX ring has 256 entries. slic_xmit_complete()
returns void, so slic_poll() can't tell that work is left. It completes NAPI
and acknowledges the interrupt:

drivers/net/ethernet/alacritech/slicoss.c:slic_poll() {
	...
	if (done < todo) {
		napi_complete_done(napi, done);
		/* reenable irqs */
		sm_data->isr = 0;
		...
		slic_write(sdev, SLIC_REG_ISR, 0);
	...
}

slic_handle_receive() never writes to done, so this branch is taken for any
positive budget.

It isn't clear from the driver whether the device raises SLIC_ISR_CMD again
for descriptors it has already posted. If it doesn't, would the leftover
completions wait until a later transmit completes? And if all 100 iterations
were skipped entries with the queue stopped, could TX stall?

The patch slightly widens this case, because skipped and no-skb completions
now count towards the limit.

>  
> +		if (unlikely(idx == SLIC_SKIP_STAT_DESC_IDX)) {
> +			if (net_ratelimit())
> +				netdev_warn(dev, "invalid tx completion idx\n");
> +			continue;
> +		}

[Severity: Medium]
Can this skip path in slic_xmit_complete() leak the skb and DMA mapping of
the slot the device actually finished with?

Suppose the device completes slot N but writes an out of range handle:

slic_next_compl_idx()
    clears the descriptor, advances stq->done_idx, returns the skip value
slic_xmit_complete()
    continues, txbuffs[N] keeps its skb and mapping
    next valid completion for N+1 sets txq->done_idx = N+1

Slot N now looks free to slic_get_free_queue_descs(). When put_idx wraps
around to it, slic_xmit() overwrites the old record without a check:

drivers/net/ethernet/alacritech/slicoss.c:slic_xmit() {
	...
	buff = &txq->txbuffs[txq->put_idx];
	buff->skb = skb;
	dma_unmap_addr_set(buff, map_addr, paddr);
	dma_unmap_len_set(buff, map_len, maplen);
	...
}

There is also a stall case. If the queue is stopped and the remaining
completions are all skipped, txq->done_idx never moves and the queue is not
woken. slic_netdev_ops has no ndo_tx_timeout to recover from that.

Should the skip path trigger a recovery such as a card reset and ring
re-init, or should the driver reclaim the slots that done_idx passes over?

> +
>  		txq->done_idx = idx;
>  		buff = &txq->txbuffs[idx];
>  

[Severity: High]
This isn't a bug introduced by this patch, but should slic_xmit_complete()
also check that an in-range index names an outstanding slot?

A handle with a low field of 1..256 passes the new check, and txq->done_idx
is updated before the skb test:

drivers/net/ethernet/alacritech/slicoss.c:slic_xmit_complete() {
	...
	txq->done_idx = idx;
	buff = &txq->txbuffs[idx];

	if (unlikely(!buff->skb)) {
		netdev_warn(dev,
			    "no skb found for desc idx %i\n", idx);
		continue;
	}
	...
}

The no-skb path does not restore done_idx. For example, with all transmits
complete, put_idx = 10 and done_idx = 9, a bogus hnd of 12 gives:

    idx = 11, txq->done_idx = 11, txbuffs[11].skb is NULL, continue
    slic_get_free_queue_descs(10, 11, 256) returns 11 - 10 - 1 = 0

slic_xmit() then returns NETDEV_TX_BUSY on every attempt. Nothing is
outstanding to correct done_idx and there is no ndo_tx_timeout, so does TX
stay stalled until the interface is taken down and up?

Two other cases look possible with a duplicate or bogus in-range handle:

- With a full ring at put_idx = 10 and done_idx = 11, a repeated completion
  for slot 10 sets done_idx = 10 and the free count becomes 255. slic_xmit()
  can then overwrite in-flight slots and leak their skbs and DMA mappings.

- An index naming a different in-flight slot unmaps and frees an skb the
  device may still be reading.

Moving the done_idx assignment after the skb check would fix the empty-slot
cases. The in-flight case would need an outstanding-range or in-order check.

[Severity: Low]
This is a pre-existing issue, but could the "no skb found for desc idx"
netdev_warn() in slic_xmit_complete(), in
drivers/net/ethernet/alacritech/slicoss.c, be rate limited as well?

The new out of range branch just above it uses net_ratelimit(). A device that
keeps sending handles in 1..256 for slots with a NULL skb still reaches the
plain netdev_warn(), up to 100 times per call with the new loop bound.

> @@ -374,7 +384,7 @@ static void slic_xmit_complete(struct slic_device *sdev)
>  
>  		dev_kfree_skb_any(buff->skb);
>  		buff->skb = NULL;
> -	} while (frames < SLIC_MAX_TX_COMPLETIONS);
> +	}
>  	/* make sure xmit sees the new value for done_idx */
>  	smp_wmb();

[Severity: Medium]
This is a pre-existing issue, but is this smp_wmb() in slic_xmit_complete()
in drivers/net/ethernet/alacritech/slicoss.c in the right place?

txq->done_idx is written with a plain store in each iteration, and the only
write barrier comes after the loop. Nothing explicitly orders the
buff->skb = NULL store for slot N before the later done_idx store that lets
slic_xmit() reuse slot N.

With a nearly full ring and slot N next to be filled, can this happen on a
weakly ordered CPU?

CPU0 slic_xmit_complete()            CPU1 slic_xmit()
txbuffs[N].skb = NULL (delayed)
txq->done_idx = N+2 (visible)
                                     sees a free descriptor
                                     txbuffs[N].skb = new skb
NULL store becomes visible,
new skb pointer is lost

The completion for the new skb would then print "no skb found", and the skb
and its DMA mapping would leak. The completion loop runs outside
netif_tx_lock(), which is only taken afterwards.

The unmap and free calls between the two stores may provide ordering on some
configurations, but nothing here guarantees it.

Would smp_store_release() for done_idx, or an smp_wmb() before each store,
close the gap? The lockless accesses to done_idx also lack READ_ONCE() and
WRITE_ONCE() annotations.

[Severity: High]
This isn't a bug introduced by this patch, and it is in the RX path rather
than in the code quoted above, but can the device-written length in
slic_handle_receive() overrun the receive skb?

drivers/net/ethernet/alacritech/slicoss.c:slic_handle_receive() {
	...
	len = le32_to_cpu(desc->length) & SLIC_IRHDDR_FLEN_MSK;
	skb_put(skb, len);
	...
}

SLIC_IRHDDR_FLEN_MSK is 0x0000ffff, so len can be as large as 65535.
slic_refill_rx_queue() allocates only SLIC_RX_BUFF_SIZE + ALIGN_MASK (2303)
bytes and maps 2048 of them for DMA.

If the device sets SLIC_IRHDDR_SVALID without SLIC_IRHDDR_ERR and writes an
oversized length, skb_put() ends up in skb_over_panic().

If the length exceeds the mapped area but still fits the tailroom, does
napi_gro_receive() pass bytes the device never wrote up the stack?

Could len be checked against the usable buffer size before skb_put()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224083823.2951452-1-guozh23%40xiaopeng.com
