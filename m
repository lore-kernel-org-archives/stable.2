Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614570;
	b=jTanSNWXeS1S5Zeq9QnMvJEP4gxTFJD084mtRi4PU/y9dHHzWeE/uyuNn4bVv2cz8n2f
	 3FfJe1Abi29yMUkV2IqWVEGGGd3cAu5KnqBG5+ErMvwXn9sPSJ+HTMv9xnjMWBupDWGvN
	 Os4FV66cbpX/f762ATUREJ60kWZPLEI505FZG5nuFWTdeXJFqKTmhjRe3HFxgpht17Voh
	 0YLzI9UpgEJWr3V6GxE3fuLfxE/rZdxS9cU4uAT2hTHyaTz5BOkg7l3qll3srmnLu8NVU
	 FyJF3/1qblqYdW2TjlY013E8/10jvsKflOtwKaKvb4bd2j8pm2KbXYkdBr/9sKzpiTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614570;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=g3oamYjWKBMe4x6HpWMSZ6c15FnSYx/T5GTJdHnX88k=;
	b=p+XZF40IFMhujjjTIPlc7Y/IGjS5ULplmHiN7Vh0aGrVNc+RdAFEDTLjlQzgaH96n5yF
	 V2jdweFM/KI6bH1Dc1uaWMSmTSu/RTKHov28RY5rI+BMw9QTUi2Fh0Zsf12wawszti75U
	 xZLmneLAiBLbNTwD/bwV4LXkOCxtl2ibSvPkUgOTmXQgn/91N7NnNcAUGUFD6bpvSJZXk
	 P+7EL+gQdPkTI43m8kvZ7kzTsXtwqeTnyZsE/ilU5YkHn1uv1AHX7pRJUlYKNkfySUrVu
	 WfgnCL4c2l86p3Q/ui/HyTTwAgTB6HiGqs6RAsfVQrOJp2Pf1p0p2aIxy+sEVASv3Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwylpL4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61698606A31F;
	Wed, 30 Dec 2026 07:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwylpL4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8ABA1F000D9;
	Wed, 30 Dec 2026 07:09:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614570;
	bh=g3oamYjWKBMe4x6HpWMSZ6c15FnSYx/T5GTJdHnX88k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TwylpL4Qk0asdxtkLdWoXrmYm6S1fja0/4bHpHvb+Ttk8J+av6HCxWy+paJW78/wv
	 BFiVMMsLUlRCpltmr3UgOld4zC3zxcGTcmxHCHQm4Qi4Yd2mNAr/4NiiTwdV6mDPen
	 HK4s5WZfHuwYTrQ23j0qNJotSGYy3vms4A0FXjQigQ8OJc5Y8yMJP5SLCpEkyotQKm
	 YPXNyi/FzNpYEmcaqa4Ckt3rwNGvchAAHCrOdw3+cZ+m28zHYHCpO7SYEFsvk2V75/
	 SJK45YqJeE2NtLkNoK4pTsL3GOXLcbvmKlvKwdxAdbs7KXGWqlxS3jMRGQQnCb5UO8
	 o85EiW/y/+K9g==
Subject: Re: [PATCH net v2 2/3] wan: wanxl: fix off-by-one port check in
 wanxl_rx_intr()
From: netdev-bot+sashiko@kernel.org
To: 0xbeac@gmail.com
Cc: khc@pm.waw.pl, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 07:09:29 +0000
Message-ID: <179861456927.2435140.12219767048634121689@kernel.org>
In-Reply-To: <20261228070635.1922244-3-0xbeac@gmail.com>
References: <20261228070635.1922244-3-0xbeac@gmail.com>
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

Critical: 0 · High: 1 (5) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The corrected bounds check in wanxl_rx_intr() can be bypassed by
  a double fetch.
- [Medium] With the stricter check, wanxl_rx_intr() drops valid packets
  for a port that is registered and open but not yet counted in…
- [Low] The commit message describes an out-of-bounds read and a use-
  after-free in wanxl_rx_intr(), and tags the patch for stable, without…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but at this commit
  wanxl_pci_remove_one() still unregisters and frees every netdev with…
- [High] This problem wasn't introduced by this patch, but
  wanxl_rx_intr() passes desc->length, a 32-bit value written by the…
- [High] This problem wasn't introduced by this patch, but wanxl_close()
  frees outstanding TX skbs (wanxl.c:437-442) with no lock or…
- [High] This problem wasn't introduced by this patch, but the driver
  hands descriptors to and from the card through desc->stat without…
- [High] This problem wasn't introduced by this patch, but
  wanxl_tx_intr() treats any TX descriptor status other than PACKET_FULL…

--

wan: wanxl: fix off-by-one port check in wanxl_rx_intr()

This commit changes the port index check in wanxl_rx_intr() from > to >= so
that an RX descriptor naming port card->n_ports is rejected. The old check let
that index through, which could read past card->ports[] on 1-port and 2-port
cards or use a just-freed port->dev during probe error unwind.

> When the port index equals card->n_ports, the check passes and indexes
> card->ports[card->n_ports]. On 1-port and 2-port cards this reads past
> the end of card->ports[]. During probe error unwind after a failed
> register_hdlc_device(), it can also dereference the just-freed
> port->dev pointer before wanxl_pci_remove_one() frees the IRQ.

[Severity: Low]
This isn't a bug in the code, but could the commit message say what has to
happen for wanxl_rx_intr() in drivers/net/wan/wanxl.c to see such an index?

Both cases need the card to post an RX descriptor for a port the host never
opened. The in-tree firmware only writes an RX descriptor status in its rx
routine, using the index of the port being serviced:

drivers/net/wan/wanxlfw.S:rx_ignore_data
	movel packet_full(%d0), (%d2)	// update desc stat

and it only enables the receiver at the end of open_port:

drivers/net/wan/wanxlfw.S:open_port_3
	orl #0x00000030, SCC_GSMR_L(%a2) // enable SCC

So the impact looks limited to faulty or malicious hardware or firmware.

Since the patch is tagged for stable, would a sentence noting that the index
comes from device-written memory, and that a misbehaving card is required, be
worth adding?

> diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
> index a1c6d2bd44582..57816c340c797 100644
> --- a/drivers/net/wan/wanxl.c
> +++ b/drivers/net/wan/wanxl.c
> @@ -193,7 +193,7 @@ static inline void wanxl_rx_intr(struct card *card)
>  
>  	while (desc = &card->status->rx_descs[card->rx_in],
>  	       desc->stat != PACKET_EMPTY) {
> -		if ((desc->stat & PACKET_PORT_MASK) > card->n_ports) {
> +		if ((desc->stat & PACKET_PORT_MASK) >= card->n_ports) {

[Severity: High]
Can card->ports[] still be indexed out of bounds here if desc->stat changes
after the check?

In drivers/net/wan/wanxl.h, desc_t declares the field as volatile, and the
descriptors live in coherent memory that the card can write:

	volatile u32 stat;

wanxl_rx_intr() in drivers/net/wan/wanxl.c loads it once for the new check,
then loads it again for the index:

	struct port *port = &card->ports[desc->stat &
					    PACKET_PORT_MASK];
	struct net_device *dev = port->dev;

If a faulty or hostile device presents port 0 for the check and a higher port
for the second load, a 1-port or 2-port card would take port->dev from past
the end of the array. That pointer is then used for dev->stats updates,
hdlc_type_trans() and netif_rx().

Would it be better to read desc->stat once into a local variable, and use that
value for the empty test, the port check and the index?

[Severity: Medium]
Can the stricter check in wanxl_rx_intr() drop valid packets for a port that
is registered and open, but not yet counted in card->n_ports?

In drivers/net/wan/wanxl.c, wanxl_pci_init_one() makes the netdev visible
before it increments the count:

	if (register_hdlc_device(dev)) {
		...
	}
	card->n_ports++;

If the probing task is delayed between these two steps, userspace could attach
an HDLC protocol and bring the interface up. Packets received on port i while
n_ports == i were accepted by the old check, with a valid port->dev.

With the new check they are discarded, and each one logs the pr_crit()
message "received packet for nonexistent port".

The window is short, but no lock appears to cover both the registration and
the increment. Should the port be counted before it becomes openable, or
should the check use a separate count of allocated ports?

[Severity: High]
This is a pre-existing issue, but does the probe unwind use-after-free
described in the commit message stay reachable at this commit through port
indices below card->n_ports?

In drivers/net/wan/wanxl.c, wanxl_pci_remove_one() frees the netdevs while the
handler is still registered and the card is running:

	for (i = 0; i < card->n_ports; i++) {
		unregister_hdlc_device(card->ports[i].dev);
		free_netdev(card->ports[i].dev);
	}

	/* unregister and free all host resources */
	if (card->irq)
		free_irq(card->irq, card);

If register_hdlc_device() fails for the second or a later port, or on normal
removal, an interrupt arriving between free_netdev() and free_irq() can still
reach the freed netdevs:

wanxl_intr()
  wanxl_tx_intr(&card->ports[i])
  wanxl_cable_intr(&card->ports[i])
  wanxl_rx_intr(card)

The cable doorbell does not need an open port, because the firmware rings it
from check_csr in its periodic timer.

This appears to be resolved later in the series by "wan: wanxl: disable and
free IRQ before unregistering netdevs", which masks the PLX interrupt enables
and calls free_irq() before the loop.

>  			pr_crit("%s: received packet for nonexistent port\n",
>  				pci_name(card->pdev));
>  		} else {

[Severity: High]
This isn't a bug introduced by this patch, but can desc->length trigger
skb_over_panic() in this branch of wanxl_rx_intr() in drivers/net/wan/wanxl.c?

The length is a 32-bit value written by the card, and it is used without being
checked against BUFFER_LENGTH:

	skb_put(skb, desc->length);

A value larger than the skb tailroom would reach BUG() in hard interrupt
context. A value that fits the tailroom but exceeds what the card wrote would
pass uninitialized skb data up the stack.

The bundled firmware has its own limit, but it is a signed 16-bit compare done
after subtracting the parity size:

drivers/net/wan/wanxlfw.S:rx_parity
	subw parity_bytes(%d0), %d3	// D3 = packet length
	cmpw #HDLC_MAX_MRU, %d3
	bgt rx_bad_frame

A negative result would pass and be stored as a length near 65535. It is not
established whether the serial controller ever reports such a short frame as
good.

Should the host check the length before calling skb_put()?

[Severity: High]
This is a pre-existing issue, but are dma_wmb() and dma_rmb() missing around
the desc->stat handoff in drivers/net/wan/wanxl.c?

In wanxl_rx_intr(), nothing orders the new buffer address before the
descriptor is given back to the card:

	desc->address = skb ?
		dma_map_single(&card->pdev->dev,
		...
	desc->stat = PACKET_EMPTY; /* Free descriptor */

When the RX ring is full, the firmware polls the status and then reads the
address:

drivers/net/wan/wanxlfw.S:rx_good_frame
	cmpl #PACKET_EMPTY, (%d2)	// desc stat
	...
	movel 4(%d2), %a1

On a weakly ordered CPU, could the card see PACKET_EMPTY with the old address,
and write a packet into a buffer already passed to netif_rx()? On x86 the
remaining risk is compiler reordering, since desc->address is not volatile.

wanxl_xmit() has the same gap between the address and length stores and
desc->stat = PACKET_FULL. The receive path also reads desc->length after
desc->stat without a read barrier, so a stale length could reach skb_put().

[Severity: High]
This isn't a bug introduced by this patch, but can wanxl_close() and
wanxl_tx_intr() in drivers/net/wan/wanxl.c both free the same TX skb when an
interface is brought down with traffic in flight?

wanxl_close() reclaims descriptors with no lock or synchronize_irq() against
the handler, and leaves port->tx_skbs[] pointing at the freed skb:

	if (desc->stat != PACKET_EMPTY) {
		desc->stat = PACKET_EMPTY;
		dma_unmap_single(&port->card->pdev->dev,
		...
		dev_kfree_skb(port->tx_skbs[i]);
	}

The stock firmware can confirm the close and then run tx_end for the same port
in the same main loop iteration:

firmware                              host
close_port
  clrl STATUS_OPEN(%d1)
                                      wanxl_close()
                                        sees open == 0
                                        stat = PACKET_EMPTY
                                        dma_unmap_single()
                                        dev_kfree_skb()
tx_end
  movel #PACKET_SENT, (%d2)
rings the doorbell
                                      wanxl_tx_intr()
                                        reads skb->len
                                        dma_unmap_single()
                                        dev_consume_skb_irq()

Here wanxl_tx_intr() would use the freed skb, unmap it a second time and free
it again.

A handler already running on another CPU could also process the same
PACKET_SENT descriptor as the close loop. And if the card does not confirm the
close within one second, wanxl_close() still frees buffers the card may be
reading.

[Severity: High]
This is a pre-existing issue, but what happens in wanxl_tx_intr() in
drivers/net/wan/wanxl.c if the device writes a TX status for a slot with no
outstanding skb?

Any status other than PACKET_FULL or PACKET_EMPTY is treated as a completion,
and the skb is used without a check:

	struct sk_buff *skb = port->tx_skbs[port->tx_in];

	switch (desc->stat) {
	...
	default:
		dev->stats.tx_packets++;
		dev->stats.tx_bytes += skb->len;
	}
	...
	dev_consume_skb_irq(skb);
	port->tx_in = (port->tx_in + 1) % TX_BUFFERS;

For a slot that was never used, skb is NULL and skb->len would oops. For a
slot used before, port->tx_skbs[] still holds the old pointer, so this would
be a use-after-free and a second free.

This needs a faulty or hostile device, which is the same precondition as the
port index check in this patch.

Would it make sense to stop when the slot is NULL, and to clear
port->tx_skbs[port->tx_in] after each completion?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228070635.1922244-1-0xbeac%40gmail.com
