Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073505;
	b=CTBDTB+HFp9oHpmpkTDAyD8G7RYbXf+X2eVZ3L2Yrr02HvBS3D6J5HSl02rUefVzINLw
	 pZy5v0eMruiZfY6QRWQ276EusSTWaUa95mBPh+1UCyAZywD4P9iCFTf2IAOks0a6fa9+F
	 V6HnB+V0eKdRxvhwDfQX3Bj76NBh9MjVvMG3YSxYnOxLP3WuZldWL45sK9X5TmIFnxPvK
	 bYZ4EhxG7w5lp8bNjxV6S/adCrAkHC/dM+LHTfYsIrSs78y77vDAU2yn2cdiANmL/FFKn
	 NMscm6JaKwuLUi8bbMq/mAUgXf1yD9QZhtfteKsf/Yf1Gb7oUR8EMd7OoPE+wP53aKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073505;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=emO+QmzvcBKJW+GeWwoWGCnw/8BwHtNJSQ0nwpJEDKI=;
	b=AJU18HzSfv8ZglcW7jnGmgtUHqdgs9cLPfzu/YSI9hgdsrOkwf25WnaZKZDHKUbcIH1L
	 nUx0u3rBiTXyt1tBfR00C+7FzXWQBBF15zNIA7UELuPa5tIi9ulJZXNndqJdNk63MsSnD
	 w+me0/IBWOdY11kXTCpgo/OyE4Qf7DFzcYsojXDTmvB8BcO0ssUG22eyo22ss7sRxypD9
	 Aiu7BPj9M2hjLwM2R7YqW7R0Ahmu0fNupLQ1w68UxTV3iFamCRGnM53BGQDzjyp9ySZUm
	 FuBR350xXZBth3bap0IL2VmVsghOuupJFns/Yd64qZu8L052StHgfc9aFG3Tx9XdevA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fr+7pwIw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DFD606A31D;
	Sat, 12 Dec 2026 11:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fr+7pwIw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9EF51F00936;
	Sat, 12 Dec 2026 11:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797073504;
	bh=emO+QmzvcBKJW+GeWwoWGCnw/8BwHtNJSQ0nwpJEDKI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fr+7pwIwXhgAm1K2tE60w8eu84/A/zeHs8MzuG8PlnJLUo4xmlgBom8LPrRcFPsiT
	 3ApEgzMSp0+NinppBW/QpSpAUU2vLdbscZUXxobcZk7/SWcz4zE4oIMP1nWfI/L77f
	 ZGg+OLvhkNpLeDzP+7nWUr7wxXAToeGKdV223AralAicHFaR4ag5PbxtnB7PqheGCz
	 2qMeKAc42koXWpnaAskLPfda6hQd1BX1DseqcXeXPDsSCoTVaEitiTeS/mYMoeUybk
	 z6JNWHtvKMhSuh9QNdTfYtQKQ/4Y8YyVc/pB9EQ9jhwErE5IPOP2IerTTZgV3LGI4H
	 W4l/Gw5zLXCcQ==
Subject: Re: [PATCH] net: ethernet: ravb: Stop TX queues synchronously before
 freeing the rings
From: netdev-bot+sashiko@kernel.org
To: claudiu.beznea@kernel.org
Cc: niklas.soderlund@ragnatech.se, paul@pbarker.dev, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 sergei.shtylyov@cogentembedded.com, mitsuhiro.kimura.kc@renesas.com,
 claudiu.beznea@tuxon.dev, netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 claudiu.beznea.uj@bp.renesas.com, stable@vger.kernel.org
Date: Sat, 12 Dec 2026 11:05:03 +0000
Message-ID: <179707350332.3148.1459034174078311211@kernel.org>
In-Reply-To: <20261208105319.3734439-1-claudiu.beznea@kernel.org>
References: <20261208105319.3734439-1-claudiu.beznea@kernel.org>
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

Critical: 0 · High: 2 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: two other paths in the same driver can
  still hit the NULL dereference this commit fixes.
- [High] In ravb_close(), the new netif_tx_disable() at line 2389 runs
  after the PTP TX-timestamp list (priv->ts_skb_list) has been torn down…
- [Medium] On the suspend path, the TX-timeout work can be queued after
  ravb_close() has cancelled it.
- [Medium] The new synchronous TX stop at line 2389 comes after
  ravb_stop_dma() (line 2370).

--

net: ethernet: ravb: Stop TX queues synchronously before freeing the rings

This commit adds netif_tx_disable() to ravb_close(), after NAPI is
disabled and before ravb_ring_free(). The goal is that a ravb_poll()
which wakes a TX queue during suspend can no longer let ravb_start_xmit()
run against freed TX rings.

> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 5a07cc0180d8b..89ee2baf145c6 100644
> --- a/drivers/net/ethernet/renesas/ravb_main.c
> +++ b/drivers/net/ethernet/renesas/ravb_main.c
> @@ -2386,6 +2386,8 @@ static int ravb_close(struct net_device *ndev)
>  		napi_disable(&priv->napi[RAVB_NC]);
>  	napi_disable(&priv->napi[RAVB_BE]);
>  
> +	netif_tx_disable(ndev);
> +

[Severity: High]
Does netif_tx_disable() come early enough to protect priv->ts_skb_list?

Earlier in ravb_close(), before napi_disable(), the PTP timestamp list is
torn down without priv->lock:

ravb_close() {
	netif_tx_stop_all_queues(ndev);
	...
	if (info->ptp) {
		list_for_each_entry_safe(ts_skb, ts_skb2, &priv->ts_skb_list, list) {
			list_del(&ts_skb->list);
			kfree_skb(ts_skb->skb);
			kfree(ts_skb);
		}
	}

	cancel_work_sync(&priv->work);
	...
	napi_disable(&priv->napi[RAVB_BE]);

	netif_tx_disable(ndev);
	...
}

The window described in the commit message is still open at that point.
ravb_poll() for RAVB_NC can call netif_wake_subqueue(ndev, q), and
ravb_select_queue() sends every SKBTX_HW_TSTAMP skb (e.g. from ptp4l) to
RAVB_NC.

ravb_start_xmit() then adds to the same list while holding only
priv->lock:

	ts_skb->skb = skb_get(skb);
	ts_skb->tag = priv->ts_skb_tag++;
	priv->ts_skb_tag &= 0x3ff;
	list_add_tail(&ts_skb->list, &priv->ts_skb_list);

If this runs at the same time as the walk in ravb_close(), can
list_add_tail() link to, and write into, a ts_skb that is being
list_del()'d and kfree()'d? If it runs after the walk, the new entry
would outlive ravb_close().

Would it make sense to do the napi_disable() + netif_tx_disable() quiesce
before the ts_skb_list cleanup, rather than just before ravb_ring_free()?

[Severity: Medium]
There is a related ordering question about ravb_stop_dma(), which is
also called before this point:

ravb_close() {
	...
	if (ravb_stop_dma(ndev) < 0)
		netdev_err(ndev,
			   "device will be stopped after h/w processes are done.\n");
	...
}

ravb_stop_dma() checks once that TX is idle (TCCR, then CSR.TPO). It
then disables E-MAC RX/TX, requests CCC.DTSR and switches to CONFIG
mode.

If ravb_poll() has woken the queue again, ravb_start_xmit() can still
write a descriptor and ring the doorbell after that check:

	dma_wmb();
	ravb_modify(ndev, TCCR, TCCR_TSRQ0 << q, TCCR_TSRQ0 << q);

If the DTS or CONFIG wait then times out, ravb_close() only prints a
message. It then goes on to ravb_tx_free(..., false) and
dma_free_coherent() of tx_ring[q]. Could the DMAC still be reading, or
writing back, those descriptors at that point?

Whether the DMAC actually touches the freed memory depends on how the
hardware handles DTSR and the CONFIG transition, so this may not be
reachable in practice. Moving napi_disable() + netif_tx_disable() before
ravb_stop_dma() appears to close it either way.

[Severity: Medium]
The commit message says:

    The TX timeout work cannot restart the queues in this window, as it
    requires rtnl_lock(), which is held by all callers of ravb_close().

Does this hold for work that is queued after cancel_work_sync() has
returned?

ravb_suspend() uses netif_device_detach() rather than dev_close(), so
the dev_watchdog() timer is neither stopped nor waited for. A
dev_watchdog() that passed its netif_device_present() check just before
the detach can still call ravb_tx_timeout() -> schedule_work(&priv->work)
under tx_global_lock. That requires a TX queue that has been stalled for
longer than watchdog_timeo.

Suppose that call lands after this sequence in ravb_close():

	cancel_work_sync(&priv->work);
	...
	netif_tx_disable(ndev);

netif_tx_disable() only waits for tx_global_lock to be released. The
work that was queued is still pending.

After ravb_suspend() calls rtnl_unlock(), ravb_tx_timeout_work() gets
rtnl_trylock(). It does not check netif_running() or
netif_device_present():

ravb_tx_timeout_work() {
	...
	netif_tx_stop_all_queues(ndev);

	/* Wait for DMA stopping */
	if (ravb_stop_dma(ndev)) {
		...
		ravb_rcv_snd_enable(ndev);
		goto out;
	}

	ravb_ring_free(ndev, RAVB_BE);
	...
out:
	netif_tx_start_all_queues(ndev);
	...
}

If ravb_stop_dma() succeeds, would the second ravb_ring_free()
dereference the NULL priv->rx_buffers[q]? Would it also call
page_pool_destroy() again on the stale priv->rx_pool[q]?

If ravb_stop_dma() fails, netif_tx_start_all_queues() reopens the queues
while priv->tx_skb[q] is NULL. Wouldn't the next transmit then crash in
ravb_start_xmit(), as in the reported trace?

This needs an existing TX stall plus a long watchdog critical section
(for example slow console output from netdev_crit()), so it is likely
rare.

>  	/* Free all the skb's in the RX queue and the DMA buffers. */
>  	ravb_ring_free(ndev, RAVB_BE);
>  	if (info->nc_queues)

[Severity: High]
Two other paths in this driver free the rings the same way while the
qdisc is active, and stop the TX queues only asynchronously. Can they hit
the same NULL dereference of priv->tx_skb[q]?

The first is ravb_set_ringparam() (ethtool -G on a running interface):

	if (netif_running(ndev)) {
		netif_device_detach(ndev);

		/* Wait for DMA stopping */
		error = ravb_stop_dma(ndev);
		...
		synchronize_irq(ndev->irq);

		/* Free all the skb's in the RX queue and the DMA buffers. */
		ravb_ring_free(ndev, RAVB_BE);
		if (info->nc_queues)
			ravb_ring_free(ndev, RAVB_NC);
	}

The second is ravb_tx_timeout_work():

	netif_tx_stop_all_queues(ndev);

	/* Wait for DMA stopping */
	if (ravb_stop_dma(ndev)) {
		...
	}

	ravb_ring_free(ndev, RAVB_BE);
	if (info->nc_queues)
		ravb_ring_free(ndev, RAVB_NC);

Neither calls napi_disable() or netif_tx_disable(), so ravb_poll() can
still run and do:

	ravb_tx_free(ndev, q, true);
	netif_wake_subqueue(ndev, q);

That reopens the queue. A packet sent before ravb_dmac_init() reallocates
the rings would then reach this in ravb_start_xmit() with
priv->tx_skb[q] == NULL:

	priv->tx_skb[q][entry / num_tx_desc] = skb;

NAPI is still enabled in both paths. Can a running ravb_poll() also call
ravb_rx() or ravb_tx_free() on rings that ravb_ring_free() is freeing
without priv->lock?

In ravb_set_ringparam(), synchronize_irq(ndev->irq) only waits for the
hard IRQ handler, not for a scheduled NAPI poll. On multi_irqs SoCs it
does not cover the per-queue IRQs at all.

The subject is "Stop TX queues synchronously before freeing the rings".
Should these two sites get the same treatment?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208105319.3734439-1-claudiu.beznea%40kernel.org
