Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352787;
	b=dnTnfBzh4UL/o+rz36vpRBlhbOtEMr7e8If1wNMtYZQaPBJLtjY/1UtZtSPRqStiX3Ad
	 8f2+GdiLPnlXRWpOzLg2Bw/5YZ+zwu6Zh06qz7nPsL8lDMLeV8Gp0G9wi8YQahp9IbDsP
	 4r9Hm2PkZp355cyDSLZrTqelDc+v9+9BqCPIeDaAq2bCjbKQn16ayll3Q+8jAVxSrP1Mv
	 bEarlm/OtbP9XdT82X6qrQBq8h9G01hBlYmcz0vrBXXWRNpkIVBFNsOa2E9y5qYL+GcuS
	 oAlItcQf66potnoMcsSR+FQpszTspcbfW1Vnf66xZmVjFywr2VmZoI8RSraTbDnq3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352787;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5kgEiYEu58YFv8Hl3SrQi30JyABjsIK1q+DFXc3ZUe0=;
	b=WK1YXLBEV6KB3+jeS5RDPMqKB/z/Un8ya6rIUBghUkRC40G9Gz9XmG1MS1hFWrv2isHx
	 QunJiq3ODnpmaoTPEB9ql1EkGtEjWpAG5Rfm+Zih6xNMlRwy/8Gqp6pHm5nwzGz2s4HTp
	 Vle53rQr0h9LfKtRLN7N7F3dKAY9eAW1XWGMu4Ri9AH4GqTrTVR9aARW69OCrQeYPqOJW
	 NBHjCmMtGE82QUhlA6qq643Tr7jQYehSYObOlfQyRQg8D63apkKcf00fEYUawOJtUydjr
	 sTXjRXpnOsyfvOUST8sJf8Ev4utQVr1NUt1a3Jj6YOIS+1iCZh4UHXfjFj3YiHO072w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goMybM0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3A0606A31A;
	Sun, 27 Dec 2026 06:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goMybM0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143341F000D9;
	Sun, 27 Dec 2026 06:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798352786;
	bh=5kgEiYEu58YFv8Hl3SrQi30JyABjsIK1q+DFXc3ZUe0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=goMybM0hg/Em4Bs9+PeIzDq533i2EcsIusRrdVWswuEpnzlCs2pXT3a/af4P43ruZ
	 A86fV8BnprDeB5aqF+8A9/b361QWmEUc7pm16SWcv/WZztuSWzLoeTLFxxWIuddXYc
	 Atnf/xE/7bwCH3h2fQtw5roY78sA/baKgZVdEcGw2DQpA9/1zhfBmsUBCToz3JznWN
	 pS9MsAXRQdXwFbMxLQ2Tshwhn1xDA0pRNz7RFa3kVNzvkhurPD2dvvyCgjza6ma5Db
	 p1Bisow+xark/EcCKB0gYWNYPDZAovw1+DgHGFMF73E8lB6JH4VHhyBcgp81hW38Kt
	 /ghbxWZrhyFKg==
Subject: Re: [PATCH net] wan: wanxl: free IRQ before freeing netdevs
From: netdev-bot+sashiko@kernel.org
To: 0xbeac@gmail.com
Cc: khc@pm.waw.pl, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Sun, 27 Dec 2026 06:26:25 +0000
Message-ID: <179835278559.179043.14140298998938242547@kernel.org>
In-Reply-To: <20261223060923.2131214-1-0xbeac@gmail.com>
References: <20261223060923.2131214-1-0xbeac@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 3 (4) · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix leaves a net_device use-after-free reachable through the
  linkwatch queue.
- [High] An RX interrupt between unregister_hdlc_device() and free_irq()
  in wanxl_pci_remove_one() causes a NULL pointer dereference in hard…
- [High] struct card stores the IRQ number in a `u8`, but
  wanxl_pci_init_one() requests the full `unsigned int` pdev->irq.
- [Medium] wanxl_rx_intr() rejects a port index only when `(desc->stat &
  PACKET_PORT_MASK) > card->n_ports`.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the farsync
  driver has the same teardown bug.
- [High] This problem wasn't introduced by this patch, but
  unregister_hdlc_device() detaches the HDLC protocol before the…
- [High] This problem wasn't introduced by this patch, but wanxl_close()
  reclaims TX descriptors with no lock and no synchronize_irq() while…
- [High] This problem wasn't introduced by this patch, but the wanxl TX
  and RX descriptor rings are handed between host and card through…
- [Medium] This problem wasn't introduced by this patch, but
  wanxl_pci_remove_one() calls free_irq() on an IRQF_SHARED line without…
- [Medium] This problem wasn't introduced by this patch, but
  wanxl_close() continues to unmap and free outstanding TX buffers even…

--

wan: wanxl: free IRQ before freeing netdevs

This commit changes the teardown order in wanxl_pci_remove_one() so that all
HDLC devices are unregistered first, then the IRQ is released and the card is
reset, and only then are the net_device structures freed. The goal is to stop
wanxl_intr() from dereferencing freed card->ports[i].dev pointers.

> Unregister all HDLC devices first, then release the IRQ and reset the
> card, and free the net_device structures afterward. Probe error unwind
> paths remain safe because card->n_ports only counts successfully
> registered ports.

[Severity: Medium]
Is this accurate for the RX path? The TX and cable events in wanxl_intr() are
bounded by i < card->n_ports, but wanxl_rx_intr() in drivers/net/wan/wanxl.c
accepts an index equal to n_ports:

	if ((desc->stat & PACKET_PORT_MASK) > card->n_ports) {
		pr_crit("%s: received packet for nonexistent port\n",
			pci_name(card->pdev));
	} else {
		...
		struct port *port = &card->ports[desc->stat &
					    PACKET_PORT_MASK];
		struct net_device *dev = port->dev;

If register_hdlc_device() fails for port i in wanxl_pci_init_one(), n_ports
equals i, port->dev is already set, and the net_device is freed while the
shared IRQ is still registered:

	free_netdev(dev);
	wanxl_pci_remove_one(pdev);

Can an RX descriptor naming port i then pass the check and dereference the
freed port->dev?

On fully probed 1-port and 2-port cards, the same check lets index 1 or 2
read past the end of card->ports[].

This needs the card to report a port that was never opened, which the in-tree
firmware does not appear to do, but that is the case the check exists for.
Should the comparison be >= instead?

> diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
> index c9873f07e06c4..90558d3d969f3 100644
> --- a/drivers/net/wan/wanxl.c
> +++ b/drivers/net/wan/wanxl.c
> @@ -488,10 +488,8 @@ static void wanxl_pci_remove_one(struct pci_dev *pdev)
>  	struct card *card = pci_get_drvdata(pdev);
>  	int i;
>  
> -	for (i = 0; i < card->n_ports; i++) {
> +	for (i = 0; i < card->n_ports; i++)
>  		unregister_hdlc_device(card->ports[i].dev);

[Severity: High]
Can the net_device still be used after free through the linkwatch queue with
this ordering? In wanxl_pci_remove_one(), every port is unregistered while
wanxl_intr() is still installed and the card is still running.

If a cable or DCD change doorbell arrives before free_irq(), the handler
changes the carrier state of an already unregistered device:

wanxl_intr()
  wanxl_cable_intr()
    netif_carrier_on() / netif_carrier_off()
      linkwatch_fire_event()
        linkwatch_add_event()
          list_add_tail(&dev->link_watch_list, &lweventlist);

The carrier helpers in net/sched/sch_generic.c only filter out
NETREG_UNINITIALIZED, so a NETREG_UNREGISTERED device still gets queued.

free_irq() waits for the handler, but it does not cancel the queued event, and
free_netdev() does not wait for the reference taken by linkwatch_add_event().

Would __linkwatch_run_queue() in net/core/link_watch.c then read and write the
freed net_device?

	dev = list_first_entry(&wrk, struct net_device, link_watch_list);
	list_del_init(&dev->link_watch_list);

The firmware polls the cable state of all ports, open or not, so on
multi-port cards the window for port 0 covers the unregistration of all the
remaining ports.

Should the interrupt source and handler be shut down before
unregister_hdlc_device(), rather than only deferring free_netdev()?

[Severity: High]
What happens if an RX interrupt arrives between unregister_hdlc_device() and
free_irq() in wanxl_pci_remove_one()?

unregister_hdlc_device() calls detach_hdlc_protocol(), which clears the
protocol pointer:

	hdlc->proto = NULL;

wanxl_rx_intr() in drivers/net/wan/wanxl.c then does:

	skb->protocol = hdlc_type_trans(skb, dev);

and hdlc_type_trans() in include/linux/hdlc.h evaluates this without a NULL
check:

	if (hdlc->proto->type_trans)

A port that was up is not closed on the card during this sequence, so the card
can keep receiving and raising RX doorbells until wanxl_reset().

Does this leave a NULL pointer dereference in hard IRQ context, even though
the net_device itself is still allocated? It looks like RX interrupts need to
be stopped before the protocol is detached.

[Severity: High]
This is a pre-existing issue, but should unregister_hdlc_device() in
drivers/net/wan/hdlc.c close the device before detaching the protocol?

	detach_hdlc_protocol(dev);
	unregister_netdevice(dev);

detach_hdlc_protocol() sets hdlc->proto to NULL and calls hdlc_setup_dev(),
which overwrites the flags and drops IFF_UP:

	dev->flags		 = IFF_POINTOPOINT | IFF_NOARP;

unregister_netdevice() then skips ndo_stop for a port that was up.

For wanxl this means wanxl_close() is not called, the card is not told to
close the port, and outstanding tx_skbs[] entries and their DMA mappings are
leaked.

The qdisc also stays active until dev_shutdown(). Can a packet sent on another
CPU in that window reach hdlc_start_xmit() and dereference the NULL
hdlc->proto here?

	if (hdlc->proto->xmit)
		return hdlc->proto->xmit(skb, dev);

[Severity: High]
This isn't a bug introduced by this patch, but can wanxl_close() and
wanxl_tx_intr() in drivers/net/wan/wanxl.c both free the same skb?

wanxl_close() reclaims TX descriptors with no lock and no synchronize_irq():

	if (desc->stat != PACKET_EMPTY) {
		desc->stat = PACKET_EMPTY;
		dma_unmap_single(&port->card->pdev->dev,
				 desc->address, port->tx_skbs[i]->len,
				 DMA_TO_DEVICE);
		dev_kfree_skb(port->tx_skbs[i]);
	}

If the TX completion interrupt runs between the check and the store,
wanxl_tx_intr() handles the same descriptor:

	desc->stat = PACKET_EMPTY; /* Free descriptor */
	dma_unmap_single(&port->card->pdev->dev, desc->address,
			 skb->len, DMA_TO_DEVICE);
	dev_consume_skb_irq(skb);

wanxl_close() would then unmap the buffer and free the skb a second time, as
tx_skbs[] entries are never cleared.

This looks reachable with a plain ip link set hdlcX down while packets are
being transmitted.

[Severity: Medium]
This is a pre-existing issue, but is it safe for wanxl_close() in
drivers/net/wan/wanxl.c to reclaim TX buffers when the firmware has not
acknowledged the close?

	if (get_status(port)->open)
		netdev_err(dev, "unable to close port\n");

After the one second timeout the error is only logged, and the loop below it
still unmaps and frees every outstanding TX buffer. If the card is hung or
delayed with a DMA transfer still active, could it access a mapping the host
has already reclaimed?

Driver removal does not normally get here, because unregister_hdlc_device()
clears IFF_UP first and ndo_stop is skipped. The remaining triggers are an
ordinary interface down with unresponsive firmware, or a removal where a
notifier vetoes the protocol detach.

> -		free_netdev(card->ports[i].dev);
> -	}
>  
>  	/* unregister and free all host resources */
>  	if (card->irq)

[Severity: High]
Does this always release the handler that was registered? struct card in
drivers/net/wan/wanxl.c stores the IRQ number in a u8:

	u8 irq;

while wanxl_pci_init_one() requests the full unsigned int value and then
truncates it when saving:

	if (request_irq(pdev->irq, wanxl_intr, IRQF_SHARED, "wanXL", card)) {
	...
	card->irq = pdev->irq;

If the platform assigns an IRQ number above 255, there are two cases in
wanxl_pci_remove_one():

  - for a multiple of 256, card->irq is 0 and free_irq() is skipped

  - for other values, free_irq() is called on an unrelated IRQ line where card
    is not registered

In both cases wanxl_intr() stays installed while the new free_netdev() loop,
iounmap(card->plx) and kfree(card) run. Would the next interrupt on the shared
line then use the freed card and net_devices?

The new ordering depends on free_irq() taking effect, so should this field be
an unsigned int?

> @@ -500,6 +498,9 @@ static void wanxl_pci_remove_one(struct pci_dev *pdev)
>  	if (card->plx)
>  		wanxl_reset(card);

[Severity: Medium]
This isn't a bug introduced by this patch, but should the card's interrupt
output be disabled before free_irq() is called in wanxl_pci_remove_one()?

The free_irq() documentation in kernel/irq/manage.c says:

	On a shared IRQ
	the caller must ensure the interrupt is disabled on the card it drives
	before calling this function.

The firmware enables PCI and doorbell interrupts through PLX_INTERRUPT_CS, and
nothing in wanxl.c clears them. A doorbell raised between free_irq() and
wanxl_reset() has no handler to acknowledge it. The same applies to one raised
by the firmware before a failed request_irq() in wanxl_pci_init_one().

wanxl_reset() only writes PLX_MAILBOX_0 and PLX_CONTROL. If the PLX9060
runtime registers survive the software reset, can INTx stay asserted and lead
the kernel to disable the shared line for other devices?

Could the teardown clear the enables in PLX_INTERRUPT_CS, flush the write and
acknowledge PLX_DOORBELL_FROM_CARD before calling free_irq()?

>  
> +	for (i = 0; i < card->n_ports; i++)
> +		free_netdev(card->ports[i].dev);
> +

[Severity: High]
This is a pre-existing issue in another driver and was not introduced by this
patch, but does drivers/net/wan/farsync.c need a companion fix?

fst_remove_one() frees the net_devices before stopping the interrupt and the
tasklets:

	for (i = 0; i < card->nports; i++) {
		struct net_device *dev = port_to_dev(&card->ports[i]);

		unregister_hdlc_device(dev);
		free_netdev(dev);
	}

	fst_disable_intr(card);
	free_irq(card->irq, card);
	tasklet_kill(&fst_tx_task);
	tasklet_kill(&fst_int_task);

If a DMA completion or card event is handled in that window, can fst_intr() or
its tasklets dereference the freed port->dev, for example through
fst_rx_dma_complete()?

The probe error unwind in fst_add_one() also calls free_netdev() before
free_irq().

>  	for (i = 0; i < RX_QUEUE_LENGTH; i++)
>  		if (card->rx_skbs[i]) {
>  			dma_unmap_single(&card->pdev->dev,

[Severity: High]
This is a pre-existing issue, but do the descriptor rings in
drivers/net/wan/wanxl.c need dma_wmb() and dma_rmb() around the desc->stat
handoff on weakly ordered CPUs?

In wanxl_xmit():

	desc->address = dma_map_single(&port->card->pdev->dev, skb->data,
				       skb->len, DMA_TO_DEVICE);
	desc->length = skb->len;
	desc->stat = PACKET_FULL;

Can the card see PACKET_FULL before the new desc->address and transmit from a
stale buffer address? The later writel() doorbell does not order this, as the
firmware tx routine loops and checks the next descriptor without waiting for a
new doorbell.

In wanxl_rx_intr(), the refilled desc->address is followed by:

	desc->stat = PACKET_EMPTY; /* Free descriptor */

Can the card see PACKET_EMPTY before the new address, and write the next
packet into a buffer that was already unmapped and passed up the stack?

On the read side, wanxl_rx_intr() reads desc->address and desc->length after
checking desc->stat with no dma_rmb(), so the host may also use stale values
there.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223060923.2131214-1-0xbeac%40gmail.com
