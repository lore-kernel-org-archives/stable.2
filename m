Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842899;
	b=AyNjKMmNVHecfIhZNjlEAWRTpryi8U5r/bSqeS3rJ1V4SF2tEbpopnYsP8JBFDayUiWg
	 2AsO0aHxY6pSPlCbXW4wkHS5bnJCWuQSwBYUukM+tVo3qSYadoGuv6uz5g4DzniJWcV+b
	 sgGCKnXcfefyqhH47vxQELdklSTT5hzICrEX0v/gjK+BXHlJd6ZqUQG9um6ZONH2VW4op
	 kJwfam/Gp42E/z/fD2yDVLTugVsEj78m2PG7Q8yKuR0G1mplCHPBPGJAPC2ORTM49NT+P
	 WSJxfHVexhwG+EK2nbksk1XtJHZFLya4kUKRNzkWR2CfbW/9PZp3BZlpLeXiKSYPI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842899;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=vxc3FeVi3kvNpxqMPU0J3jB8PtUm1pjWc8ggPbKsRLk=;
	b=MS7ioTsrxyKhs7hIivGKrnqD80PtzG7ZwoaD9xwqz8rfnyJ6Wy4Hw8KAzyaUhwcQKA3p
	 VzA1VYyvtiUljiM1M9CzZ949xlt89ZSD1UycQgoWQMMTaTk6Q2DY3FbzNNoUytalroZb9
	 jksio1Znanb3m1LnXw3CSrK9gEHcg49JKzjlTIrgxn6DlCks5/7aW1XCxeSKy9/ikctjx
	 pYhEM8xfeFANlUtDl2ML93O6zBssDd3VGzDfZbQuIGyp78NsI8CRgtQH+YMa64HwALGP6
	 IqdYaqbhBFWg36z0LQXu8qP4Em0j99+Q2I4pbrVFgPLn1npA/AunaOZlxtmdVZZMTjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/sZ010R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05EFF606A31A;
	Mon, 21 Dec 2026 08:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/sZ010R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518ED1F000D9;
	Mon, 21 Dec 2026 08:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842898;
	bh=vxc3FeVi3kvNpxqMPU0J3jB8PtUm1pjWc8ggPbKsRLk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X/sZ010REWiSEcFnhXoThp+SkQCrkEeWul0lqufaFaA9oDmP0K3V26YszRggWNY+J
	 TFhssDuquPhxLQ6N+c3GUDwp3d/FT5k4Qc/Sz+/LM0NiwDp+gx4QgDeSUt0EsUCo86
	 cxnUeFvGOrLh1u9SX6DEf3VOBHF/eJmruD9a4kX8LrgBkrEiom3NFPlSxfK8rg8i+r
	 aqdjPAPSGxtWie0GD8nSLkLVB2YRyTojywECOHjTHrt0p/oLDIHwyrBHNJur4ufz1K
	 yZqhtzRxEVp9CiM5OC4zVOpc8JP0dCzTh9scVA//mEgtk0qntlDrB5LV2R5gmPSrtM
	 nr0NjMSGNDdmg==
Subject: Re: [PATCH net] net: xgene-v2: drop RX descriptors whose length
 exceeds the buffer
From: netdev-bot+sashiko@kernel.org
To: guozh23@xiaopeng.com
Cc: iyappan@os.amperecomputing.com, keyur@os.amperecomputing.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 08:48:17 +0000
Message-ID: <179784289786.3147.15369690611018711624@kernel.org>
In-Reply-To: <20261217072121.2322695-1-guozh23@xiaopeng.com>
References: <20261217072121.2322695-1-guozh23@xiaopeng.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new check in xge_rx_poll() runs only after the device has
  finished DMA into the buffer, and the driver never tells the hardware…
- [Low] The commit message gets the failure mode wrong.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is on the
  same `out:` path the new drop branch uses.

--

net: xgene-v2: drop RX descriptors whose length exceeds the buffer

This patch adds a check in xge_rx_poll(). Any RX descriptor whose PKT_SIZE
is larger than XGENE_ENET_STD_MTU is now dropped before skb_put() is
called. The frame is counted in rx_errors and the slot is refilled through
the existing out: path.

> (1536) bytes and the DMA mapping is set up for the same length. A frame
> longer than that makes skb_put() extend the skb past the end of its
> linear data and corrupt neighbouring heap objects -- and it is already
> beyond the buffer the device was told it may write into.

[Severity: Low]
Is this description of the failure mode accurate? skb_put() moves
skb->tail forward and checks it against skb->end before anything is
written:

net/core/skbuff.c:skb_put() {
    ...
	if (unlikely(skb->tail > skb->end))
		skb_over_panic(skb, len, __builtin_return_address(0));
    ...
}

So an oversized len ends in skb_over_panic() -> BUG() in NAPI softirq
context, not in silent heap corruption. The reproducer output in the
commit message shows the same thing:

>   skb_over_panic: skb_put len:2000 tail:2000 end:1728

The end:1728 value also comes from a userspace model. On ARCH_XGENE
(arm64, NET_SKB_PAD = 64), __netdev_alloc_skb(ndev, 1536) leaves exactly
1536 bytes of tailroom after skb_reserve(NET_SKB_PAD). Before this patch,
any len above 1536 therefore hit skb_over_panic().

This patch is tagged for stable. Could the message describe the impact as
a BUG() in xge_rx_poll(), not as heap corruption caused by skb_put()?

> diff --git a/drivers/net/ethernet/apm/xgene-v2/main.c b/drivers/net/ethernet/apm/xgene-v2/main.c
> index b51f320149e57..491b928e1457b 100644
> --- a/drivers/net/ethernet/apm/xgene-v2/main.c
> +++ b/drivers/net/ethernet/apm/xgene-v2/main.c
> @@ -323,6 +323,12 @@ static int xge_rx_poll(struct net_device *ndev, unsigned int budget)
>  			goto out;
>  		}
>  
> +		if (unlikely(len > XGENE_ENET_STD_MTU)) {
> +			pdata->stats.rx_errors++;
> +			dev_kfree_skb_any(skb);
> +			goto out;
> +		}

[Severity: Medium]
This check runs only after the device has finished DMA into the buffer.
Is the hardware ever told how big the RX buffer is?

xge_refill_buffers() maps 1536 bytes, but the descriptor only gets the
buffer address and the E bit:

drivers/net/ethernet/apm/xgene-v2/main.c:xge_refill_buffers() {
    ...
	dma_addr = dma_map_single(dev, skb->data, len, DMA_FROM_DEVICE);
    ...
	raw_desc->m0 = cpu_to_le64(SET_BITS(PKT_ADDRL, dma_addr) |
				   SET_BITS(E, 1));
    ...
}

PKT_SIZE in m0 is only an output field. xge_mac_init() never programs a
maximum frame length either. It only calls xge_mac_reset(),
xge_mac_set_speed() and xge_mac_set_station_addr().

The v1 driver uses the same MAC register layout. It writes
MAX_FRAME_LEN_ADDR (+0x10) in xgene_enet_set_frame_size(), but
xgene-v2/mac.h has no such register.

Suppose the MAC accepts a frame with PKT_SIZE above 1536 and DMAs all of
it. By the time xge_rx_poll() reads PKT_SIZE, the device has already
written past the mapping. On coherent X-Gene without an IOMMU or swiotlb,
would that write land in this skb's own skb_shared_info at data + 1536?

The new branch then calls dev_kfree_skb_any() on that skb. Freeing it
reads nr_frags, frag_list and destructor_arg from a shinfo that may have
been overwritten. Wouldn't the heap corruption described in the commit
message then still be reachable, through device DMA instead of skb_put()?

Would the device-side fix be to program the MAC max frame length register
(0xa010) to at most XGENE_ENET_STD_MTU? A descriptor buffer size would
also work, if the DMA engine supports one. If the reset default of that
register is already 1536 or less, the new check is only defensive. Nothing
in the driver shows which case applies.

Also, the DMA engine may split a long frame across several 1536-byte
descriptors. In that case, would dropping only the first descriptor pass
the continuation descriptors up the stack as bogus frames?

> +
>  		skb_put(skb, len);
>  		skb->protocol = eth_type_trans(skb, ndev);
>  

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. I'm
raising it here because the new branch uses the same out: path.

xge_rx_poll() releases the slot before any of the checks run:

	skb = rx_ring->pkt_info[head].skb;
	rx_ring->pkt_info[head].skb = NULL;
	dma_addr = rx_ring->pkt_info[head].dma_addr;
	...
	dma_unmap_single(dev, dma_addr, XGENE_ENET_STD_MTU,
			 DMA_FROM_DEVICE);

At out:, xge_refill_buffers(ndev, 1) can fail in two ways. It returns
-ENOMEM if netdev_alloc_skb() fails in softirq context, and -EINVAL on
dma_mapping_error(). In both cases it neither re-arms the descriptor nor
advances ring->tail. The loop then does:

		if (ret)
			break;

		head = (head + 1) & (XGENE_ENET_NUM_DESC - 1);

So head is not advanced, and rx_ring->head = head stores the slot that
was just consumed. That descriptor still has E=0 from the hardware
completion.

xge_napi() then sees processed < budget, calls napi_complete_done() and
re-enables interrupts. On the next poll with RXPKTCOUNT != 0, can
xge_rx_poll() treat the stale slot as a newly completed frame?

If so, it would read skb = NULL and the old dma_addr. It would then call
dma_unmap_single() a second time on an address that is no longer mapped.
The old descriptor has D=0 and a valid PKT_SIZE, so it would then reach:

		skb_put(skb, len);

with a NULL skb in softirq context. The new oversize branch only escapes
this because dev_kfree_skb_any(NULL) does nothing.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217072121.2322695-1-guozh23%40xiaopeng.com
