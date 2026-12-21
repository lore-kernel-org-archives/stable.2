Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857499;
	b=gbIRez+oo0XoRCT+RplmRAkK8DuGBCd1O4QawcCSD+UiVYKOwZP13BLi/4jwz498SYvK
	 ZvUOaU0SDjWMGFfvsfiqbJb2YodhSkHMNIcSS+u7/zWzEk7I7kFKuaQAY0JIHeS/IZWOQ
	 yc8lzWb8+lkbozBtz32xXU+g4txWNhifUKNuZaU7g2v6PUAQGRFlD50ZNIJuoOrSZQXKq
	 2jhhGA0JoFGhyOfP1lijPYsCBQMoVVJOMn0Mb8bUvMNeUBTHbt886/sO3Sgjoz+1awiRi
	 5cP3uXO13rvCyFd0cjob+V/7dxFNPZePKW3pTZif4d6cPmBD/dutqsPvLSZnRWKZCQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857499;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UfoAIPyH8KGCjPo1KvtFuNSZ7HvHLNjto6KBrMJeMu8=;
	b=u1wFQyh0fOEMsJqbc36dQUndR95LNqe3qp5dUkwzPQo2UGY/oRm4/R1oQRZvmjENStaX
	 Oe884vQSqByH7O7uiWBdTudJypKqofc/SVKOUrcZkPO+q3Tyh/7dXHV7CSl1YlD40e5pT
	 m9yWZRN7HiinpMgMoEO3DydqpGP9s/K+Q2hrfcyZLPWw2PVJiCeJHv5OHDXkiRVa3v427
	 cJM0jY8D82glBOOj1F06BRFXzayNm0mHajOZ4hghfVU93+2TR2ih4GanWwogztQufdMVs
	 tlgeaskEGWWe1AHjRK5rniDv6HGo7a/uJEjDIuHvj/Uhr4qnoprJvOwNpOugMM9fXbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsLW+qus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73A3606A31A;
	Mon, 21 Dec 2026 12:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsLW+qus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8654D1F000D9;
	Mon, 21 Dec 2026 12:51:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797857499;
	bh=UfoAIPyH8KGCjPo1KvtFuNSZ7HvHLNjto6KBrMJeMu8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bsLW+qus8ESByVEPEDc8JA06SV0rpsZJUdrHDN+Kate2hvUxRRkyQ1LCB4Bjk14K8
	 wpFjJFQwx12AssgOhcqW05LoHKdm3uIBc2S1mtTnaru8/b7xBSUwCkyj9KdPE/ll5p
	 TvNZYgU1btY162EeUQSwjgVwk0K/CjLz2j+mtlocCBvuXGuKHY/2A68dMDEYcBc0Ji
	 UvGdSs1EWksqn/NOnn6g+VO3kfIiBVKikkBxF54Av5CihhGVRw5SQHz90TxQJXvuI0
	 +z8w8TRfHgPzCCJoZ134WK2hAJZkq37iQOjMFYPvdBKjCY6CxC0CHChGtE5UwCog7+
	 9wpVFa0evmTXA==
Subject: Re: [PATCH net v2 3/3] net: xilinx: axienet: Unwind reset state on
 ndo_open failure
From: netdev-bot+sashiko@kernel.org
To: suraj.gupta2@amd.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, radhey.shyam.pandey@amd.com,
 michal.simek@amd.com, linux@armlinux.org.uk, shubhrajyoti.datta@amd.com,
 daniel@iogearbox.net, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 12:51:38 +0000
Message-ID: <179785749806.3147.1368029974756927559@kernel.org>
In-Reply-To: <20261217122704.3807004-4-suraj.gupta2@amd.com>
References: <20261217122704.3807004-4-suraj.gupta2@amd.com>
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

Critical: 0 · High: 0 (1) · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] One error path out of axienet_open() still leaves the MAC
  transmitter and receiver enabled: the descriptor allocation failure…
- [Medium] net: xilinx: axienet: axienet_open() frees IRQs before
  stopping DMA/interrupts

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a
  deadlock in the same open error path: axienet_init_legacy_dma() can…

--

net: xilinx: axienet: Unwind reset state on ndo_open failure

This patch adds an err_reset label to axienet_open() that undoes
axienet_device_reset(). On the non-dmaengine path it stops the DMA and
releases the descriptor rings, and on both paths it disables the MAC
transmitter, receiver and interrupts. A phylink_fwnode_phy_connect()
failure now also jumps to this label.

> diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> index e43bbfd2b0fb5..877bb3d891e79 100644
> --- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> +++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> @@ -1748,7 +1748,7 @@ static int axienet_open(struct net_device *ndev)
>  	ret = phylink_fwnode_phy_connect(lp->phylink, dev_fwnode(lp->dev), 0);
>  	if (ret) {
>  		dev_err(lp->dev, "phylink_of_phy_connect() failed: %d\n", ret);
> -		return ret;
> +		goto err_reset;
>  	}

[Severity: Medium]
The phylink failure now goes to err_reset. Does the descriptor allocation
failure path just above it still leave the MAC transmitter and receiver
enabled?

On the non-dmaengine path, axienet_device_reset() resets the core first and
then allocates the rings:

drivers/net/ethernet/xilinx/xilinx_axienet_main.c:axienet_device_reset() {
    ...
	if (!lp->use_dmaengine) {
		ret = __axienet_device_reset(lp);
		if (ret)
			return ret;

		ret = axienet_dma_bd_init(ndev);
		if (ret) {
			netdev_err(ndev, "%s: descriptor allocation failed\n",
				   __func__);
			return ret;
		}
	}

	axienet_status = axienet_ior(lp, XAE_RCW1_OFFSET);
	axienet_status &= ~XAE_RCW1_RX_MASK;
	...
	axienet_setoptions(ndev, lp->options &
			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
    ...
}

axienet_dma_bd_init() can fail on a coherent allocation, an skb
allocation or a dma_map_single() call. In each case axienet_device_reset()
returns before it clears RCW1_RX and before the setoptions() call that
leaves TX/RX disabled.

axienet_open() then takes its early return, which comes before the new
label:

	if (ret) {
		dev_err(lp->dev, "axienet_device_reset() failed: %d\n", ret);
		return ret;
	}

The new comment says "The core reset in axienet_dma_stop() re-enables the
MAC TX and RX". If that is true, the failed open would leave MAC TX/RX
enabled with no rings and no IRQ handlers. The commit message describes
that state as "after a failed open the MAC keeps receiving with nothing to
service it".

The early return was added by the previous commit, "net: xilinx: axienet:
Check device reset result in ndo_open". That commit says "there is nothing
to unwind" here, which does not fit this patch's premise.

Could the bd_init failure branch in axienet_device_reset() disable TX/RX
after the core reset? Alternatively, axienet_open() could jump to a label
that only disables the MAC.

[ ... ]

> @@ -1784,6 +1784,15 @@ static int axienet_open(struct net_device *ndev)
>  	cancel_delayed_work_sync(&lp->stats_work);
>  	phylink_stop(lp->phylink);
>  	phylink_disconnect_phy(lp->phylink);

[Severity: Medium]
Does this unwind run too late relative to the free_irq() calls that
come before it?

By the time err_reset is reached, the interrupt handlers for the
hardware it quiesces have already been released. On the dmaengine
path, an axienet_init_dmaengine() failure goes to err_free_eth_irq
and calls free_irq(lp->eth_irq, ndev) first. The MAC is still live
at that point: axienet_device_reset() enabled TX/RX and wrote
XAE_INT_RECV_ERROR_MASK to XAE_IE_OFFSET, and phylink_start() has
brought the link up. XAE_IE_OFFSET is only cleared at the very end
of this label, after cancel_work_sync(), cancel_delayed_work_sync(),
phylink_stop() and phylink_disconnect_phy(), all of which can sleep.

The non-dmaengine path has the same shape. If request_irq() for
rx_irq or eth_irq fails inside axienet_init_legacy_dma(), its own
unwind frees the handlers that were already registered:

err_eth_irq:
	free_irq(lp->rx_irq, ndev);
err_rx_irq:
	free_irq(lp->tx_irq, ndev);

At that point the DMA channels started by axienet_dma_start() still
have XAXIDMA_IRQ_IOC_MASK and XAXIDMA_IRQ_ERROR_MASK set in their
control registers. Those bits are only cleared when
axienet_dma_stop() runs here, after the same phylink teardown.

All three lines are requested with IRQF_SHARED. If another device
keeps the line registered, an RX error or DMA completion in this
window asserts an interrupt that no remaining handler acknowledges.
On a level-triggered line it keeps firing until the spurious
interrupt detection disables the line. That also takes down the
other device on the line.

axienet_stop() already uses the safe order. It calls
axienet_dma_stop() before freeing tx_irq and rx_irq, and writes 0 to
XAE_IE_OFFSET before freeing eth_irq.

Could the hardware be quiesced before the corresponding free_irq()
calls instead? That would mean clearing XAE_IE_OFFSET before eth_irq
is released, and masking the DMA channel interrupts before
axienet_init_legacy_dma() frees tx_irq and rx_irq. Because the core
reset in axienet_dma_stop() re-enables TX/RX, the final
axienet_setoptions() call presumably still has to come last.

[Severity: High]
This isn't a bug introduced by this patch, but can the
axienet_init_legacy_dma() failure that leads to err_phy hang forever while
ndo_open holds RTNL?

axienet_init_legacy_dma() sets lp->stopping = false, enables both NAPIs
and then requests tx_irq, rx_irq and eth_irq. Suppose request_irq(rx_irq)
or request_irq(eth_irq) fails. Before that, the already registered
axienet_tx_irq() or axienet_rx_irq() may have seen a DMA error and called
schedule_work(&lp->dma_err_task).

The error path in axienet_init_legacy_dma() then does:

err_tx_irq:
	napi_disable(&lp->napi_tx);
	napi_disable(&lp->napi_rx);
	cancel_work_sync(&lp->dma_err_task);

It never sets lp->stopping, and that flag is the only thing
axienet_dma_err_handler() checks:

	if (READ_ONCE(lp->stopping))
		return;

	napi_disable(&lp->napi_tx);
	napi_disable(&lp->napi_rx);

If the worker starts after the error path has disabled NAPI,
napi_disable_locked() waits on NAPIF_STATE_SCHED for an already-disabled
NAPI. That loop has no timeout and nothing clears the bit.

If the worker is already running and has disabled napi_tx, the error
path's napi_disable(&lp->napi_tx) waits while holding netdev_lock. The
worker's later napi_enable() calls need netdev_lock before napi_tx can be
re-enabled, so neither side makes progress.

Either way cancel_work_sync() never returns, and axienet_open() never gets
to the err_phy and err_reset cleanup.

axienet_stop() avoids this with the following order:

	if (!lp->use_dmaengine) {
		WRITE_ONCE(lp->stopping, true);
		flush_work(&lp->dma_err_task);

		napi_disable(&lp->napi_tx);
		napi_disable(&lp->napi_rx);
	}

Should the axienet_init_legacy_dma() error path also set lp->stopping and
cancel dma_err_task before it calls napi_disable()?

> +err_reset:
> +	/* The core reset in axienet_dma_stop() re-enables the MAC TX and RX */
> +	if (!lp->use_dmaengine) {
> +		axienet_dma_stop(lp);
> +		axienet_dma_bd_release(ndev);
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217122704.3807004-1-suraj.gupta2%40amd.com
