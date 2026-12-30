Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614571;
	b=NjJqZmOtXzOBIkoQLe8x/fD7qSj3p2gggphvimJeX950cPfL4ozYHk3UgdIs6Wp2GiC2
	 3BfcJjpW11GLDGsnONq8WwxZBng3/2FeOvi9Xzx3v8Frnx0kHBo6r/DJdGgyah59TiFy1
	 mGkhP/p5t5rEoWl1AjElLXRs/XliE/wboPQhjMC4n9jlg8t4noyMMBwNumjIgRojRA7WL
	 hyp0TpOIplQ3AyRS4fXNcH1YV3YjKtKB4KF101/7vlsYHWPhZmmNg1kXwOE5Vga7I1e6q
	 jbROgVG6rlIGlVthVuI/BU8O2MEeKrNN6V9BwTTMyiNPzckeVUYKfwJOZftX4B5V9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614571;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1r2Z/vaJyuc5IfSmOZIMQodHkrcQklxwP2UZAPJbv+I=;
	b=ftcFNou4DcJiZSMydHR3/FczZ5Bs1t44ZvxlDfrtAzp4Fykh+8InsGVyxB6Wek9wcw/Y
	 X4H+rf4A0oP4yT/obRGDP9nekrW93rXMzlI1ZeojKoMbhUGZzxvjfVcVRinHeOvPYil+r
	 iMMRTjEcOyIXmbg9trg0k5n5Y+6ErhZF0iIs42oAk8gcB6SQQubf6EOO2RlwW8el0N56q
	 hL8eHoAm9MDs7m4Kz3zr6+E6M5IsUNoz7dZ4lyo51LnFr5L2OsSNTsvOF9Yw+EUCGFLIa
	 rhGE5YoaOu7Z/FKZyl5xHrxRYYRPFPvOU1vOdMWadXJ9CbFa5b22fxXMzFAaqGxpakQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UliMu4V5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735AE606A68A;
	Wed, 30 Dec 2026 07:09:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UliMu4V5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD2251F000DA;
	Wed, 30 Dec 2026 07:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614571;
	bh=1r2Z/vaJyuc5IfSmOZIMQodHkrcQklxwP2UZAPJbv+I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UliMu4V5EkQ993EWkViQNXDyWQ/+L3Z2IFAkRNlUt8RgQRxfqwZ43siKlHWCHXYnh
	 uZDT3efofHpw9SiRX6sSZDx4VCUQoCZs4TNY2ARRJAV5IrgOxGbvKIyUmUY/PPtmC+
	 GNBHwlPOnen1DY4+weVBU8GJPHqu39hM7TIklM/gFhWqd1tO0qwXlCl/fjzwDQ2KpF
	 pjypL1Vq4zciffyC2Mk/Qczf9FkBArf+VwqoJp45IU1p+AZWQrziaUteLV9JrPy0If
	 YHcTUoKfiKA4HqgZvyjDc//YfBzZSa5eUl6dxtPSs/Hqu1E+bPTipQRfUNMbjwiO8T
	 JJW4SZnQkTA5w==
Subject: Re: [PATCH net v2 3/3] wan: wanxl: disable and free IRQ before
 unregistering netdevs
From: netdev-bot+sashiko@kernel.org
To: 0xbeac@gmail.com
Cc: khc@pm.waw.pl, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 07:09:30 +0000
Message-ID: <179861457042.2435140.3930766359364393605@kernel.org>
In-Reply-To: <20261228072203.1944073-1-0xbeac@gmail.com>
References: <20261228072203.1944073-1-0xbeac@gmail.com>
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

Critical: 0 · High: 1 (7) · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The RX hdlc->proto NULL dereference named in the commit message
  is only partly fixed.
- [Medium] wanxl_pci_remove_one() in drivers/net/wan/wanxl.c now calls
  free_irq() (line 506) before unregister_hdlc_device() (line 509).

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the same
  teardown ordering bug exists in other HDLC drivers.
- [High] This problem wasn't introduced by this patch, but the reordered
  remove path still reaches it.
- [High] This problem wasn't introduced by this patch, but removing an
  active wanXL interface bypasses wanxl_close() entirely.
- [High] This problem wasn't introduced by this patch, but wanxl_open()
  in drivers/net/wan/wanxl.c returns -EFAULT (line 411) when the…
- [High] This problem wasn't introduced by this patch, but on an ordinary
  interface down wanxl_close() (drivers/net/wan/wanxl.c lines 436-446)…
- [High] This problem wasn't introduced by this patch, but wanxl_intr()
  in drivers/net/wan/wanxl.c (line 249) loops while…
- [High] This problem wasn't introduced by this patch, but wanXL's
  host/card descriptor handoff has no dma_wmb() or dma_rmb().
- [Medium] This problem wasn't introduced by this patch, but wanxl_xmit()
  in drivers/net/wan/wanxl.c checks the next descriptor (line 299) and…
- [Medium] This problem wasn't introduced by this patch, but
  wanxl_close() in drivers/net/wan/wanxl.c (lines 425-446) unmaps and…

--

wan: wanxl: disable and free IRQ before unregistering netdevs

This commit masks the PLX9060 PCI interrupt enables and calls free_irq()
before the ports are unregistered and freed in wanxl_pci_remove_one(). After
wanxl_reset() it masks the enables again and acknowledges any pending
doorbell bits. The aim is to stop wanxl_intr() from running against
unregistered or freed net_devices during removal.

> diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
> index 57816c340c797..c1568680e16f8 100644
> --- a/drivers/net/wan/wanxl.c
> +++ b/drivers/net/wan/wanxl.c

[ ... ]

> @@ -488,17 +499,25 @@ static void wanxl_pci_remove_one(struct pci_dev *pdev)
>  	struct card *card = pci_get_drvdata(pdev);
>  	int i;
>  
> +	if (card->plx)
> +		wanxl_disable_irqs(card);
> +
> +	if (card->irq)
> +		free_irq(card->irq, card);
> +

[Severity: Medium]
Does this ordering leak the in-flight skbs in port->tx_skbs[], along with
their DMA mappings, when a port is up and transmitting at removal?

In drivers/net/wan/wanxl.c, TX skbs are freed only by wanxl_tx_intr() and by
the loop at the end of wanxl_close(). After free_irq(), wanxl_tx_intr() can no
longer run.

wanxl_close() does not run on this path either, because IFF_UP is cleared
before the core decides whether to call ndo_stop:

unregister_hdlc_device()
  detach_hdlc_protocol()
    hdlc_setup_dev()
      dev->flags = IFF_POINTOPOINT | IFF_NOARP;
  unregister_netdevice()
    netif_close_many()
      if (!(dev->flags & IFF_UP))
          list_del_init(&dev->close_list);

The rest of wanxl_pci_remove_one() drains only card->rx_skbs[] before
kfree(card), so up to TX_BUFFERS skbs per port appear to be lost.

wanxl_close() was skipped before this patch too, but TX completion interrupts
were still serviced during unregistration and would normally reclaim these
skbs.

Could the remove path call dev_close() on each port before the protocol is
detached, or drain port->tx_skbs[] after wanxl_reset()? The new comment
"free remaining host resources" would then also match what the code does.

[Severity: High]
This is a pre-existing issue, but can wanxl_intr() loop forever if the card
has been surprise-removed or has stopped responding on the bus?

drivers/net/wan/wanxl.c:wanxl_intr() {
    ...
	while ((stat = readl(card->plx + PLX_DOORBELL_FROM_CARD)) != 0) {
		handled = 1;
		writel(stat, card->plx + PLX_DOORBELL_FROM_CARD);
    ...
}

If the read returns 0xffffffff, the acknowledging writel() has no effect, so
the condition stays true and the CPU is stuck in hard IRQ context.

The handler can still be entered until free_irq() completes, either through
another device on the shared line or through the extra handler call that
__free_irq() makes with CONFIG_DEBUG_SHIRQ. The masking in
wanxl_disable_irqs() does not help here, since its writes are lost as well.

Would it make sense to return IRQ_NONE when stat is 0xffffffff?

>  	for (i = 0; i < card->n_ports; i++) {
>  		unregister_hdlc_device(card->ports[i].dev);

[Severity: High]
Is the RX hdlc->proto NULL dereference fully closed by moving free_irq()?
The commit message describes it as:

    an RX interrupt arriving after detach_hdlc_protocol() clears hdlc->proto
    causes hdlc_type_trans() to dereference NULL in hard IRQ context

The hard IRQ part is covered, but wanxl_rx_intr() hands frames to netif_rx(),
which only queues them for softirq processing. free_irq() waits for hard IRQ
handlers, not for softirqs or the per-CPU backlog.

If an ETH_P_HDLC skb is still queued at that point, can this happen?

CPU0                                 CPU1
                                     wanxl_rx_intr()
                                       netif_rx(skb)
free_irq()
unregister_hdlc_device()
  detach_hdlc_protocol()
    hdlc->proto = NULL;
    kfree(hdlc->state);
                                     NET_RX softirq
                                       hdlc_rcv()
                                         BUG_ON(!hdlc->proto->netif_rx);

hdlc_rcv() in drivers/net/wan/hdlc.c has no NULL check and takes no lock. A
protocol receive handler that is already running could also use hdlc->state
after it is freed.

The backlog flush and synchronize_net() happen later, inside
unregister_netdevice(). Does softirq receive need to be quiesced before
hdlc->proto is cleared, either here or in the hdlc core?

[Severity: High]
This isn't a bug introduced by this patch, but can a transmit on another CPU
dereference a NULL hdlc->proto while this call is running?

unregister_hdlc_device() detaches the protocol while the interface may still
be up with an active TX queue, and hdlc_start_xmit() in
drivers/net/wan/hdlc.c reads the pointer without a check:

	if (hdlc->proto->xmit)
		return hdlc->proto->xmit(skb, dev);

detach_hdlc_protocol() runs under RTNL, which does not serialize
ndo_start_xmit. Clearing IFF_UP in hdlc_setup_dev() does not stop the queue
either, because __dev_queue_xmit() checks IFF_UP only on the path without a
queueing qdisc. The qdisc stays active until dev_shutdown() in
unregister_netdevice_many_notify().

A protocol xmit handler that is already running could also use hdlc->state
after it is freed.

Would calling dev_close() on each port before unregister_hdlc_device() close
this window?

[Severity: High]
This is a pre-existing issue, but does removing the card while an interface
is up skip wanxl_close() entirely?

As in the call chain above, a successful detach_hdlc_protocol() clears IFF_UP
through hdlc_setup_dev(), and netif_close_many() then drops the device from
the close list. ndo_stop, hdlc_close() and the NETDEV_GOING_DOWN and
NETDEV_DOWN notifications do not run, and the firmware is not sent the port
close command.

With the X.25 protocol attached, x25_open() has called lapb_register(), which
stores a raw net_device pointer and starts the T1 timer. Only x25_close()
calls lapb_unregister(), and the X.25 hdlc_proto has no detach callback.

If T1 is still armed, can this run after the detach or after free_netdev()?

lapb_t1timer_expiry()
  x25_data_transmit(lapb->dev, skb)
    hdlc_type_trans(skb, dev)

That would dereference a NULL hdlc->proto, or the freed net_device.

>  		free_netdev(card->ports[i].dev);
>  	}

[Severity: High]
This isn't a bug introduced by this patch, but do other HDLC drivers need the
same reordering? fst_remove_one() in drivers/net/wan/farsync.c has:

	for (i = 0; i < card->nports; i++) {
		struct net_device *dev = port_to_dev(&card->ports[i]);

		unregister_hdlc_device(dev);
		free_netdev(dev);
	}

	fst_disable_intr(card);
	free_irq(card->irq, card);
	tasklet_kill(&fst_tx_task);
	tasklet_kill(&fst_int_task);

If a TX underflow event arrives after free_netdev(), fst_intr() writes to the
freed net_device without checking port->run:

	port_to_dev(port)->stats.tx_errors++;
	port_to_dev(port)->stats.tx_fifo_errors++;

The fst_int_task tasklet can also reach fst_intr_rx(), which updates
dev->stats and calls hdlc_type_trans(skb, dev).

These functions defer free_netdev() until after free_irq(), but they still
call unregister_hdlc_device() before free_irq():

  pci200_pci_remove_one() in drivers/net/wan/pci200syn.c
  pc300_pci_remove_one() in drivers/net/wan/pc300too.c
  n2_destroy_card() in drivers/net/wan/n2.c

Doesn't that leave open the hdlc->proto and linkwatch windows described in
this commit message?

>  
> -	/* unregister and free all host resources */
> -	if (card->irq)
> -		free_irq(card->irq, card);
> -
> -	if (card->plx)
> +	/* reset card and free remaining host resources */
> +	if (card->plx) {
>  		wanxl_reset(card);
> +		wanxl_disable_irqs(card);
> +		writel(readl(card->plx + PLX_DOORBELL_FROM_CARD),
> +		       card->plx + PLX_DOORBELL_FROM_CARD);
> +		readl(card->plx + PLX_DOORBELL_FROM_CARD);
> +	}

The remaining comments are about functions in drivers/net/wan/wanxl.c that
this patch does not touch.

[Severity: High]
This is a pre-existing issue, but should wanxl_open() call hdlc_close() when
the firmware does not confirm the port open within one second?

drivers/net/wan/wanxl.c:wanxl_open() {
    ...
	i = hdlc_open(dev);
	if (i)
		return i;
    ...
	netdev_err(dev, "unable to open port\n");
	/* ask the card to close the port, should it be still alive */
	writel(1 << (DOORBELL_TO_CARD_CLOSE_0 + port->node), dbr);
	return -EFAULT;
}

The successful hdlc_open() is not undone on this path, and the core does not
call ndo_stop after a failed ndo_open.

With X.25 attached, the LAPB control block stays registered with a raw
net_device pointer and a running T1 timer. A retried open then fails, because
lapb_register() finds the existing entry. If the card is removed while T1 is
pending, the timer can fire on a detached or freed device.

[Severity: High]
This isn't a bug introduced by this patch, but can wanxl_close() and
wanxl_tx_intr() both free the same port->tx_skbs[] entry on an ordinary
interface down?

The card interrupt is still registered and enabled when wanxl_close() does:

	if (desc->stat != PACKET_EMPTY) {
		desc->stat = PACKET_EMPTY;
		dma_unmap_single(&port->card->pdev->dev,
				 desc->address, port->tx_skbs[i]->len,
				 DMA_TO_DEVICE);
		dev_kfree_skb(port->tx_skbs[i]);
	}

wanxl_tx_intr() makes the same check, unmap and free. The two share no lock,
and neither clears port->tx_skbs[].

The firmware in drivers/net/wan/wanxlfw.S seems to widen the window. In one
main loop pass, close_port can clear STATUS_OPEN and tx_end can then write
PACKET_SENT to a completed descriptor:

firmware                             host
close_port
  clrl STATUS_OPEN
                                     wanxl_close()
                                       sees open == 0
                                       desc->stat = PACKET_EMPTY
                                       dev_kfree_skb(port->tx_skbs[i])
tx_end
  movel #PACKET_SENT, (%d2)
signal the host
                                     wanxl_tx_intr()
                                       reads skb->len from the stale skb
                                       dma_unmap_single()
                                       dev_consume_skb_irq(skb)

This patch avoids the overlap in the PCI removal path by calling free_irq()
first, but the interface down path is unchanged.

[Severity: Medium]
This is a pre-existing issue, but can the TX queue stall if wanxl_tx_intr()
empties the ring between these two lines in wanxl_xmit()?

	if (get_status(port)->tx_descs[port->tx_out].stat != PACKET_EMPTY) {
		netif_stop_queue(dev);

wanxl_xmit() holds port->lock, but wanxl_tx_intr() never takes it. If every
outstanding packet completes in that window, netif_wake_queue() runs before
the queue is stopped and has no effect.

The queue is then stopped with an empty ring and no further TX interrupt
pending. wanxl_ops has no ndo_tx_timeout to recover it.

Would rechecking the descriptor after netif_stop_queue() work here?

[Severity: High]
This isn't a bug introduced by this patch, but are dma_wmb() and dma_rmb()
missing from the descriptor handoff between the host and the card?

wanxl_xmit() passes ownership to the card with:

	desc->address = dma_map_single(&port->card->pdev->dev, skb->data,
				       skb->len, DMA_TO_DEVICE);
	desc->length = skb->len;
	desc->stat = PACKET_FULL;

On a weakly ordered CPU, can the card see PACKET_FULL before the new address
and length? The firmware tx routine loops and polls the next descriptor
without waiting for a new doorbell, so the later writel() does not cover this.

wanxl_rx_intr() has the same pattern on refill, storing desc->address and then
desc->stat = PACKET_EMPTY. If the firmware rx routine sees PACKET_EMPTY with
the old address, it would DMA a received frame into a buffer that has already
been unmapped.

On the read side, wanxl_rx_intr() has no dma_rmb() between the desc->stat
check and skb_put(skb, desc->length).

[Severity: Medium]
This is a pre-existing issue, but can wanxl_close() unmap and free TX buffers
that the card is still reading by DMA?

If the close handshake times out, the function only logs the failure and then
carries on to the TX cleanup loop:

	if (get_status(port)->open)
		netdev_err(dev, "unable to close port\n");

	netif_stop_queue(dev);

	for (i = 0; i < TX_BUFFERS; i++) {

It also looks possible after a successful handshake. In the firmware main
loop, close_port clears STATUS_OPEN, but a pending TX doorbell bit still leads
to the tx routine in the same pass:

main_l
  bsr close_port
    clrl STATUS_OPEN(%d1)
  bsr tx
    memcpy_from_pci %a0, %a1, %d2

The tx routine does not check whether the port is open, so it can start a DMA
from a buffer the host is already unmapping.

If the remove path is changed to close the ports or drain port->tx_skbs[],
could the TX mappings be reclaimed only once the card is quiescent, for
example after wanxl_reset()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228070635.1922244-1-0xbeac%40gmail.com
