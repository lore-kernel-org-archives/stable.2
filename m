Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798787589;
	b=DNeqRKZDaVU7ZfFeyd1S32yiLVlbVu74hUc4azpLlWKjQO3YIfQY5BAepl0icFivKTan
	 rHPurMhxsyrtImjidUSmVsInEdwGNGy/fbN2sP+ZuAtmncgmxnz/a2i+d5B8UeG/Q7cb1
	 gXGKPcPT39/WzzyY4Y+AZQUAjDU6iQZZn9UKRLH94aQ2bB87x2XiPiGeqo+edMV7ttipJ
	 ZEstQRXlCtPjUXIl6wlj9iXe3xdsTmWT0YDiaV3kxEjQnAGwCgDwUDC79bn57EKdPrdPO
	 AwSSpo3T5YJkcVVO/CjrDcA5cdLlYgCqU29ZkrxJnsBB4MgxecaYqu4o8knlu7k5Eog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798787589;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DNaC0O1dzW4TGl2TcFWTVmRHrHBQuKCOp2hE01YMc4U=;
	b=lJ9Y4/LSz3y+xBqHYUYxwtbQ4D+O3JWTBIgg2fhOyc5SPP4Hv1OKQDuLfFLj7wlkunsy
	 G6lTWwViuNGG5bunWEHNsJI8ynAhsiy/S2RGasDRqTHlJvhrp2YCnpaIap6I7HwG7KKUP
	 WJsOn9vU5qAl7zigIV3pPQKH1uVQceBSLvkae/wW5JAcsDRU2Y+szJcocMRO+lOHF8Pyv
	 3KwS6Ikn237zAUUmDAS+Ip5Ly+KGYvTFNsp5gQZap71XeCtaByBEmT8wvlGXxQi5Wy73O
	 heRnhoNSDNn5MXhGeBARK0HEAXk6YGCPUPE+gZgM0U0TVlcTkXAnagK27bkP0hEG69w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+julceV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC73B606A31F;
	Fri,  1 Jan 2027 07:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+julceV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6A31F000CA;
	Fri,  1 Jan 2027 07:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798787588;
	bh=DNaC0O1dzW4TGl2TcFWTVmRHrHBQuKCOp2hE01YMc4U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J+julceVUkmaJXN+WoOIIxkB/JymhC+igne3oLc90EyZ3pzHPQjeuoEhLYkxvBJZh
	 7wbEPIQw/TTSJJpMe5mYkUMbY74KW0DveePWPZMZ3ftoYFku0lo8dKapuUtH2fUjwr
	 4eyakn/u0xUmhHaboG9YGxHcMm7YZ7EHhKpq0Zi+nEtN0LkdSM5OW+cw/mWYtCyw7P
	 aBl6vcHbT8osB74rA2ZdStzSMdS7AeScKidtMjZlfmbzpS1qUsqdF/3lN5yQXF3+jh
	 MDrdgYCb3dYF4fg5wvOopCY3s6p0PoQNbWp2J55v2pSgZXQiP4aafwBYiew+gYpB+4
	 om/oYReP7DSkw==
Subject:
 Re: [PATCH net v2] net: macmace: free IRQs and DMA rings in mace_close()
From: netdev-bot+sashiko@kernel.org
To: 0xbeac@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, fthain@linux-m68k.org,
 geert@linux-m68k.org, netdev@vger.kernel.org, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 01 Jan 2027 07:13:07 +0000
Message-ID: <179878758731.2435140.13217916166729741520@kernel.org>
In-Reply-To: <20261230071235.1412991-1-0xbeac@gmail.com>
References: <20261230071235.1412991-1-0xbeac@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (3) · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The netif_stop_queue() that this patch adds to mace_close() in
  drivers/net/ethernet/apple/macmace.c can be undone by a pending MACE…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  mace_dma_rx_frame() in drivers/net/ethernet/apple/macmace.c builds a…
- [High] This problem wasn't introduced by this patch, but the RX error
  check in mace_dma_rx_frame() in drivers/net/ethernet/apple/macmace.c…
- [High] This problem wasn't introduced by this patch, but
  mace_xmit_start() in drivers/net/ethernet/apple/macmace.c copies…
- [Medium] This problem wasn't introduced by this patch, but
  mace_set_address() in drivers/net/ethernet/apple/macmace.c treats its…
- [Medium] This problem wasn't introduced by this patch, but mace_open()
  cannot detect a failed chip reset.
- [Medium] This problem wasn't introduced by this patch, but
  mace_set_multicast() in drivers/net/ethernet/apple/macmace.c never…

--

net: macmace: free IRQs and DMA rings in mace_close()

This commit moves the free_irq() and dma_free_coherent() calls from
mac_mace_device_remove() into mace_close(), so that they pair with the
requests and allocations in mace_open(). It also allocates the rings and
disables PSC DMA before requesting the IRQs, and reworks the mace_open()
error unwinding. The TX queue is now started in mace_open() and stopped in
mace_close().

> diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
> index 8989506e62482..b8d46da2af45c 100644
> --- a/drivers/net/ethernet/apple/macmace.c
> +++ b/drivers/net/ethernet/apple/macmace.c
> @@ -369,36 +369,38 @@ static int mace_open(struct net_device *dev)

[ ... ]

>  	/* Allocate the DMA ring buffers */
> -
>  	mp->tx_ring = dma_alloc_coherent(mp->device,
>  					 N_TX_RING * MACE_BUFF_SIZE,
>  					 &mp->tx_ring_phys, GFP_KERNEL);

[Severity: High]
This is a pre-existing issue, but can mace_xmit_start() in macmace.c write
past the end of this 2048-byte tx_ring buffer?

It copies skb->len bytes without checking the length:

	skb_copy_from_linear_data(skb, mp->tx_ring, skb->len);

An AF_PACKET socket using PACKET_VNET_HDR with a non-zero gso_type skips
both MTU checks in packet_snd() (net/packet/af_packet.c):

	if (!vnet_hdr.gso_type &&
	    (len > dev->mtu + reserve + VLAN_HLEN + extra_len))
		goto out_unlock;

If the supplied gso_size is at least as large as the payload,
__virtio_net_hdr_to_skb() does not mark the skb as GSO:

	if (skb->len - nh_off > gso_size) {

The skb is then never segmented and reaches mace_xmit_start() with its full
user-supplied length. This path needs CAP_NET_RAW.

The sibling driver mace.c checks the length against ETH_FRAME_LEN in its
transmit path. Would a similar check be appropriate here?

> -	if (mp->tx_ring == NULL)
> -		goto out1;
> +	if (!mp->tx_ring)
> +		return -ENOMEM;
>  
>  	mp->rx_ring = dma_alloc_coherent(mp->device,
>  					 N_RX_RING * MACE_BUFF_SIZE,
>  					 &mp->rx_ring_phys, GFP_KERNEL);

[Severity: High]
This isn't a bug introduced by this patch, but can mace_dma_rx_frame() in
macmace.c read past the end of an rx_ring slot, and past the end of rx_ring
itself for the last slot?

The length is a 12-bit value taken from the received frame header, and it is
used as the copy size without a bounds check:

	unsigned int frame_length = mf->rcvcnt + ((frame_status & 0x0F) << 8 );
	...
	skb_put_data(skb, mf->data, frame_length);

Each slot is MACE_BUFF_SIZE (2048) bytes, which leaves 2032 bytes for data
after the 16-byte struct mace_frame header, while frame_length can be as
large as 4095.

If the hardware reports a count above 2032, the copy continues into the
neighbouring slots. For the last slot passed in by mace_dma_intr(), it can
run up to 2063 bytes past the allocation. It has not been confirmed on
hardware that such counts are reported, but nothing in the driver appears to
limit them.

Should frame_length be checked against the slot size before the copy?

> -	if (mp->rx_ring == NULL)
> -		goto out2;
> +	if (!mp->rx_ring) {
> +		err = -ENOMEM;
> +		goto err_free_tx;
> +	}
>  
> +	/* reset the chip */
> +	mace_reset(dev);

[Severity: Medium]
This is a pre-existing issue, but what happens in mace_open() when the chip
reset fails?

If SWRST never clears, mace_reset() in macmace.c returns early:

	if (!i) {
		printk(KERN_ERR "macmace: cannot reset chip!\n");
		return;
	}

At that point the interrupts have not been masked, the FIFO and port have not
been configured, and the station address has not been loaded.

Since mace_reset() returns void, mace_open() goes on to request both IRQs,
start DMA, enable the MAC, start the TX queue and return 0. __dev_open()
then marks the device as up.

Could mace_reset() return an error, so that mace_open() can unwind through
the new err_free_rx label?

[Severity: Medium]
This isn't a bug introduced by this patch, but mace_reset() shares the
__mace_set_address() helper with mace_set_address() in macmace.c. Does
mace_set_address() pass the wrong pointer to it?

mace_reset() passes dev->dev_addr, which is a raw MAC address. The
ndo_set_mac_address path passes the core's struct sockaddr_storage pointer
through unchanged:

net/core/dev.c:
	err = ops->ndo_set_mac_address(dev, ss);

mace_set_address():
	__mace_set_address(dev, addr);

__mace_set_address():
	for (i = 0; i < 6; ++i)
		mb->padr = macaddr[i] = p[i];

The first two bytes copied are then the address family, followed by only the
first four bytes of the requested address. On big-endian m68k with
ARPHRD_ETHER, a request for m0:m1:m2:m3:m4:m5 would set 00:01:m0:m1:m2:m3
and return 0.

Should mace_set_address() pass the address data from the sockaddr instead?

>  	mace_dma_off(dev);
>  
> +	if (request_irq(dev->irq, mace_interrupt, 0, dev->name, dev)) {
> +		netdev_err(dev, "can't get irq %d\n", dev->irq);
> +		err = -EAGAIN;
> +		goto err_free_rx;
> +	}
> +	if (request_irq(mp->dma_intr, mace_dma_intr, 0, dev->name, dev)) {

[Severity: High]
This is a pre-existing issue, but can the receive error check reached from
this handler ever be true?

mace_dma_intr() calls mace_dma_rx_frame() in macmace.c, which does:

	unsigned int frame_status = mf->rcvsts;

	if (frame_status & (RS_OFLO | RS_CLSN | RS_FRAMERR | RS_FCSERR)) {

rcvsts is a u8 in struct mace_frame, while mace.h defines these masks in bits
12-15:

	#define RS_OFLO		0x8000
	#define RS_CLSN		0x4000
	#define RS_FRAMERR	0x2000
	#define RS_FCSERR	0x1000

The result is always zero, so a frame received with a FIFO overflow, late
collision, framing error or FCS error is passed to netif_rx() as a good
frame, and the RX error counters are never incremented.

The same function uses the low nibble of rcvsts as the upper bits of the
length, which suggests the flags are in bits 4-7 of that byte. Should the
status be shifted, or combined with rcvcnt, before it is tested?

> +		netdev_err(dev, "can't get irq %d\n", mp->dma_intr);
> +		err = -EAGAIN;
> +		goto err_free_irq;
> +	}
> +

[ ... ]

> @@ -413,15 +415,22 @@ static int mace_open(struct net_device *dev)
>  	mb->maccc = ENXMT | ENRCV;

[Severity: Medium]
This isn't a bug introduced by this patch, but does promiscuous mode ever
stay enabled in maccc?

mace_set_multicast() in macmace.c saves maccc, sets PROM only in the
register, and then writes the saved value back:

	maccc = mb->maccc;
	mb->maccc &= ~PROM;

	if (dev->flags & IFF_PROMISC) {
		mb->maccc |= PROM;
	...
	mb->maccc = maccc;

When IFF_PROMISC is set, the final write clears PROM again. The core then
considers the interface promiscuous while the chip keeps filtering by station
address and multicast hash.

The sibling driver mace.c updates its software copy of maccc and writes that
at the end. Could the saved maccc value be updated here in the same way?

>  	/* enable all interrupts except receive interrupts */
>  	mb->imr = RCVINT;
> +	netif_start_queue(dev);
>  	return 0;

[ ... ]

> @@ -433,10 +442,25 @@ static int mace_close(struct net_device *dev)
>  	struct mace_data *mp = netdev_priv(dev);
>  	volatile struct mace *mb = mp->mace;
>  
> +	netif_stop_queue(dev);
> +

[Severity: Medium]
Can a pending MACE interrupt undo this netif_stop_queue()?

In mace_close(), the queue is stopped while mace_interrupt() is still
registered and the chip's interrupts are still unmasked. If an interrupt
arrives before the write to mb->imr:

mace_close()
  netif_stop_queue(dev);
      <interrupt>
      mace_interrupt()
        if (mp->tx_count)
                netif_wake_queue(dev);
  mb->imr = 0xFF;
  free_irq(dev->irq, dev);
  ...
  mp->tx_ring = NULL;

Nothing stops the queue again after free_irq(), so the device is left closed
with an awake TX queue and a NULL tx_ring.

On the next open, __dev_open() sets __LINK_STATE_START before it calls
mace_open(). Could a netpoll or netconsole transmit arriving before tx_ring
is allocated then do this?

__netpoll_send_skb()
  if (!netif_xmit_stopped(txq))
    netpoll_start_xmit()
      mace_xmit_start()
        skb_copy_from_linear_data(skb, mp->tx_ring, skb->len);

That would copy into a NULL tx_ring. Before this patch mace_close() did not
free the rings, so this window looks new.

Would it work to call netif_stop_queue() again, or move it, after the
free_irq() calls and before the rings are freed?

>  	mb->maccc = 0;		/* disable rx and tx	 */
>  	mb->imr = 0xFF;		/* disable all irqs	 */
>  	mace_dma_off(dev);	/* disable rx and tx dma */
>  
> +	free_irq(dev->irq, dev);
> +	free_irq(mp->dma_intr, dev);
> +	mace_dma_off(dev);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230071235.1412991-1-0xbeac%40gmail.com
