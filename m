Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735872;
	b=3TDkqbKf93mFem+wAsR7pRyPKeOF7PSJKnPaLPRR9kCZ/8NI0M9kFkRtXVkQ8vNomAoH
	 6hCqv1GYmEXmVLxy+MpX6TzJVSsmN3no13ApQcdCUBoHxoFqxx8K2d4180fJ7fmNcIT2y
	 X31ennuhz1S5whH8euFDqHZdkIHCpPMP1/s/EKnRGWrjevbP3L7Pr2r/628GduM4M1Yv2
	 RRaJ5uOLkd/1OCGjlVx+Tym6JLs7sRML4wiqW/QXbWITUk/pjcjjJgWRMeYCjapX4d7C6
	 lz40AWW1lWjQtk410SnNeq1o7rAGni2MwcNBfo0cf9Qytr02YFhRuBuRxm3H5G1xctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735872;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oKdtlG190uWrBuplZ3SmjE5suUcQblMoLiwAZ4TeL18=;
	b=xRANZ7BzAGw0Cq6ty/KE/99IrTPD3Y5bmY/h42l3OiccJabtIezbvor5eXMJdzCbWiFn
	 Ws6mc67ZzGoyTjfbDxt1R2016BpRmF7ihAGeb7gLqpsN9Sy1ZHmeieMjWIhNo5s1B1G4b
	 bdo3+a4jAPMOZ1jSN8Gu6u7FAeAv8kB9FvM07VxRF3rAGlSIReEacHhAykqyaG8vabTHa
	 3b5lu/fQjbBFpRM8yN49twdsb4SQ9repRssm+bS1CPcD7aKqKsmsfHiUvO91fIUtZaAne
	 M8SYqiqp5ANxjShY0NCypLrf/yWjkxxBxANbvmouKPXEy9OKBW+SvQ1kVzi8sM1L49g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDlJyP4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49013606A683;
	Thu, 31 Dec 2026 16:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDlJyP4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728331F000C4;
	Thu, 31 Dec 2026 16:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798735871;
	bh=oKdtlG190uWrBuplZ3SmjE5suUcQblMoLiwAZ4TeL18=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LDlJyP4C5OBdDJf9TfRwFqsfMx8GPus2J1l9IB22sJLHk8Tb0S9htNsO7lWSrpzCW
	 HS/24c8zB1ZN5RefINWe5Dya8rhIvQp60DmtSCBtdKcVDpqyOilMdGs/C5faMY9i7z
	 1ROlgqWm0FLAEuBRAQE8z6QB8GPU8O+xSbC83O06WzmfEYceDujDhiIJtKHLk322oX
	 o+Gj6sYKY39XC/3hNDzIPtnjL7obZQMypADd8MntbRWzjhSuYi5CD71Z1STj5s8MXT
	 WqN4Uh1+JQMh+p4pauHccN0QLe9R1lsGwT4UflhQIdBGKkq2SCqNdaDTgx/BT+0Ye4
	 413wXk5Oh+xgQ==
Subject: Re: [PATCH net] net: macmace: free IRQs and DMA rings in mace_close()
From: netdev-bot+sashiko@kernel.org
To: 0xbeac@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 16:51:10 +0000
Message-ID: <179873587098.2435140.2217055208939640700@kernel.org>
In-Reply-To: <20261229045003.2619124-1-0xbeac@gmail.com>
References: <20261229045003.2619124-1-0xbeac@gmail.com>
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

Critical: 0 · High: 0 (1) · Medium: 3 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] If the interface is closed while a transmit is in flight, the
  Tx queue is still stopped after the interface is re-opened.
- [Medium] mace_close() stops the PSC DMA channels with mace_dma_off()
  while the PSC DMA interrupt (mp->dma_intr) is still enabled, then…
- [Medium] mace_open() enables the DMA interrupt with
  request_irq(mp->dma_intr) before it allocates the rings and before it…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  mace_dma_rx_frame() copies a received frame using an unchecked length.
- [Medium] This problem wasn't introduced by this patch, but mace_open()
  ignores a failed chip reset.

--

net: macmace: free IRQs and DMA rings in mace_close()

This commit moves the free_irq() and dma_free_coherent() calls from
mac_mace_device_remove() into mace_close(), and clears the ring pointers
after freeing. It is intended to fix invalid frees when removing a device
that was never opened or whose open failed, and the -EBUSY failure when
re-opening after a close.

> diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
> index 8989506e62482..fa44c8ac874d3 100644
> --- a/drivers/net/ethernet/apple/macmace.c
> +++ b/drivers/net/ethernet/apple/macmace.c
> @@ -417,7 +417,8 @@ static int mace_open(struct net_device *dev)
>  
>  out2:
>  	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
> -	                  mp->tx_ring, mp->tx_ring_phys);
> +			  mp->tx_ring, mp->tx_ring_phys);
> +	mp->tx_ring = NULL;
>  out1:
>  	free_irq(dev->irq, dev);
>  	free_irq(mp->dma_intr, dev);

[Severity: Medium]
This is a pre-existing issue, but should mace_open() also have an error path
for a failed chip reset?

If SWRST stays set in biucc for the whole polling loop, mace_reset() in
drivers/net/ethernet/apple/macmace.c gives up early:

	if (!i) {
		printk(KERN_ERR "macmace: cannot reset chip!\n");
		return;
	}

That return happens before interrupts are masked, the FIFOs are configured
or the MAC address is programmed.

Since mace_reset() returns void, mace_open() can't see the failure. It goes
on to request the IRQs, arm PSC DMA, set ENXMT | ENRCV and return 0, so the
interface is reported as up with a partly initialised MAC.

Could mace_reset() return an error, so that mace_open() fails before
requesting IRQs or arming DMA?

> @@ -437,6 +438,16 @@ static int mace_close(struct net_device *dev)
>  	mb->imr = 0xFF;		/* disable all irqs	 */
>  	mace_dma_off(dev);	/* disable rx and tx dma */
>  
> +	free_irq(dev->irq, dev);
> +	free_irq(mp->dma_intr, dev);
> +

[Severity: Medium]
Can the Tx queue be left stopped after a re-open if mace_close() runs while a
transmit is in flight?

mace_xmit_start() stops the queue for every packet because there is only one
Tx buffer, and relies on the completion interrupts to wake it:

	netif_stop_queue(dev);
	...
	mp->tx_count--;

mace_close() turns off the transmitter, masks the MACE interrupts, stops the
PSC Tx channel and now frees both IRQs, so that completion never arrives.

On re-open, mace_open()->mace_txdma_reset() sets tx_count back to N_TX_RING,
but mace_open() never calls netif_start_queue(), and the core open path does
not clear __QUEUE_STATE_DRV_XOFF. sch_direct_xmit() then sees a stopped queue
and doesn't call the driver.

It looks like transmit stalls until an unrelated MACE interrupt reaches
netif_wake_queue() in mace_interrupt(), or until the Tx watchdog calls
mace_tx_timeout() and resets the chip. The reset in that path also clears the
multicast filter and rewrites maccc without PROM.

Before this patch the re-open failed with -EBUSY, so this path was not
reachable.

Would it make sense to call netif_stop_queue() in mace_close() and
netif_start_queue() at the end of a successful mace_open()?

> +	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
> +			  mp->rx_ring, mp->rx_ring_phys);

[Severity: Medium]
Could Rx DMA still be armed on rx_ring_phys when mace_close() frees the ring
here?

mace_dma_off() runs while the PSC DMA interrupt (mp->dma_intr) is still
enabled. Setting mb->imr to 0xFF only masks the MACE chip's own interrupt.

mace_dma_intr() re-arms Rx DMA without checking whether the device is being
closed:

	if (status & 0x2000) {
		mace_rxdma_reset(dev);
	} else if (status & 0x0100) {
		...
			psc_write_word(PSC_ENETRD_CMD + mp->rx_slot, 0x9800);

If that interrupt is taken partway through mace_dma_off(), or after it but
before free_irq(mp->dma_intr, dev), it can undo the shutdown:

mace_close()
  mace_dma_off()
    <interrupt>
    mace_dma_intr()
      mace_rxdma_reset()
        mace_load_rxdma_base()   writes rx_ring_phys, then 0x9800
  free_irq()
  dma_free_coherent()            Rx descriptor set may still be active

I couldn't confirm whether the PSC still reports 0x0100 or 0x2000 after the
stop writes, or whether it transfers data once ENRCV is off. If it does, the
device could write into freed memory.

Before this patch mace_close() did not free the rings.

Would it be safer to clear maccc and imr, free both IRQs, then call
mace_dma_off(), and only then free the rings?

> +	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
> +			  mp->tx_ring, mp->tx_ring_phys);
> +	mp->rx_ring = NULL;
> +	mp->tx_ring = NULL;

[Severity: Medium]
What happens on the next mace_open() if a PSC DMA interrupt was latched while
the source was masked?

rx_ring is NULL at this point, but rx_ring_phys, rx_tail and rx_slot keep
their old values. mace_open() then enables the DMA interrupt before it
allocates the rings and before it calls mace_dma_off():

	if (request_irq(mp->dma_intr, mace_dma_intr, 0, dev->name, dev)) {
	...
	mp->rx_ring = dma_alloc_coherent(mp->device,
	...
	mace_dma_off(dev);

In arch/m68k/mac/psc.c, psc_irq_disable() and psc_irq_enable() only write
pIER. Neither clears a pending pIFR bit, so a stale event could be delivered
as soon as request_irq() enables the source.

With status 0x0100 and rx_tail < head, mace_dma_intr() would pass an address
based on a NULL rx_ring to mace_dma_rx_frame(). With status 0x2000,
mace_rxdma_reset() would program the freed rx_ring_phys and start both sets.

I couldn't confirm whether a DMA event can be latched after close with those
status bits still set. The request_irq() ordering is older than this patch,
but re-open previously failed with -EBUSY.

Could mace_open() call mace_dma_off() and allocate both rings before
requesting the IRQs, with the error unwinding reordered to match?

> +
>  	return 0;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but can mace_dma_rx_frame() in
drivers/net/ethernet/apple/macmace.c read past the end of the Rx ring?

The length is built from the received frame's status bytes and can be as
large as 4095. It is used without a bounds check:

	unsigned int frame_length = mf->rcvcnt + ((frame_status & 0x0F) << 8 );
	...
	skb_put_data(skb, mf->data, frame_length);

Each ring slot is MACE_BUFF_SIZE (2048) bytes and starts with a 16-byte
struct mace_frame header, which leaves 2032 bytes of data.

If the hardware reports a frame_length above 2032, the copy reads into the
neighbouring slot. For the last slot, it reads past the end of the rx_ring
allocation, in interrupt context.

The earlier check of frame_status doesn't appear to filter these frames,
since it tests an 8-bit status value against masks from 0x1000 to 0x8000.

I couldn't confirm whether the MACE/PSC can report such a length, for example
through an oversized frame or a corrupt status header.

Should the frame be dropped and counted in rx_length_errors when frame_length
exceeds MACE_BUFF_SIZE - sizeof(struct mace_frame)?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229045003.2619124-1-0xbeac%40gmail.com
