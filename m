Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326205;
	b=lal1HT6FwiE+WgW3ysszEpuMJHUuovWMeAOa/lemGB/K91pgcfITwnR9E8z6SX820ZTX
	 TWrv41M+QmWRUApb87sAOJbTrowShHStPZrY8Z4k9Epvfho1upHUmeaIWlCeuQy9eMDXY
	 MnO7VjMWAmpZYx+/41Ff+A+RAMBoykteVrJdXbkHK7Wc1UyASe4hCbc5gmPQ3kBnwnZaT
	 9KtK03jPPdWtmq/W37K989ptoUOG4BtemLepStANw9ul2Uff6IOUCVJ0M/orYieOozjkB
	 O1LCf6oR1/RKrTcEFeZOBYOSR1Y1Vfs5Tsej/NB/ipkAUeHEQDl7B+x9KK3TJyM4/AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326205;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=A/jeLYuDi4oWRuzBxEJXIuCwrJWfJFdDJg4/fKoZmkk=;
	b=Uyp44KO/uzpoQrcNtebuziES6lwqD0H3hj2mbj5LjzsEdtRuF4owPlq9g+bliD64d6Yn
	 suQf5suWEFQJdLHvSeDwBwvLc0OJXb7X9T6CBElO2h6N0UXQ4H5Bj3AqOIATxc+2GCVeZ
	 cinNntq4tRqA8tjgmF9yddlq3tmUj+Q+yzamCZ+bAAFmAZqyNON8E3Gl8+imBci7wVE8F
	 tiNV2JjkgtoNsxm12sqGckfwKjAuY+d0n1I004egCCfzzOxdzJRx4QtfiLbaP6+Hi//27
	 6qqHRaIfUQ6b/CXqNKGKbrV4BbFzPhezkkioNQEa3NuBa9cu4l23SUgahjQfif91b1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv191Wjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE35606A33B;
	Tue, 15 Dec 2026 09:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sv191Wjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C889C1F00936;
	Tue, 15 Dec 2026 09:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326205;
	bh=A/jeLYuDi4oWRuzBxEJXIuCwrJWfJFdDJg4/fKoZmkk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sv191WjbRwrxOPcyn7GcbmJRd+ISx+jwWdH1mHtdC5q3d824TZDFdZ6BRPXDpHM5f
	 1D4PWmwVrBNcnzJXqeFzxlmYPxYtabNU/+hqoPEdvyGMPP3nnEXW+mj3+kQq3W62Uz
	 UFQDeKQ/btmkvhO2DUSSooMi7XWiakFTrsbcJOooJP0d+REMrzZf48RlUVZexAwf0u
	 wugpewHjsRxcFNmiccUkyLST00wu0oeb7KDzBrQFo668vwFOVZduLW1O/csf5gMcit
	 yOwkKg5MZ7OsUw4jSrlAxH9QC4vZqk1K5peY2PySFfBxyeMwaKis5nLVsV1CAlOxdj
	 naPEgjWcoMz7w==
Subject:
 Re: [PATCH net v4] net: atlantic: quiesce queue wakeups before stopping TX
From: netdev-bot+sashiko@kernel.org
To: hanson.wang@ugreen.com
Cc: netdev@vger.kernel.org, sukhdeeps@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 stable@vger.kernel.org
Date: Tue, 15 Dec 2026 09:16:44 +0000
Message-ID: <179732620436.3136.4652953804770139672@kernel.org>
In-Reply-To: <20261211085922.1100692-1-hanson.wang@ugreen.com>
References: <20261211085922.1100692-1-hanson.wang@ugreen.com>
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

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch moves netif_tx_disable() in aq_nic_stop()
  (drivers/net/ethernet/aquantia/atlantic/aq_nic.c) to after…

Pre-existing issues:
- [High] aq_xdp_xmit() (drivers/net/ethernet/aquantia/atlantic/aq_ring.c)
  breaks the ndo_xdp_xmit return-value contract.
- [High] This problem wasn't introduced by this patch, but it leaves the
  same freed-ring crash reachable on another path.

--

net: atlantic: quiesce queue wakeups before stopping TX

The patch moves netif_tx_disable() and netif_carrier_off() in
aq_nic_stop() so they run after service work, IRQs and NAPI are
quiesced. This stops link updates and TX completions from waking the
queues before the rings are freed. It also adds an xdp_tx_enabled gate
in aq_xdp_xmit(), taken under rcu_read_lock() and drained with
synchronize_net() in aq_nic_stop().

Link: https://lore.kernel.org/netdev/20261109071935.2945421-1-hanson.wang@ugreen.com/

> diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> index 42e0fe9248f28..8f53e5364fb69 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/aq_nic.c
> @@ -597,6 +597,8 @@ int aq_nic_start(struct aq_nic_s *self)
>  
>  		netdev_set_tc_queue(self->ndev, i, self->aq_vecs, offset);
>  	}
> +	/* Publish the initialized rings to external XDP transmitters. */
> +	smp_store_release(&self->xdp_tx_enabled, true);
>  	netif_tx_start_all_queues(self->ndev);
>  
>  err_exit:

[Severity: High]
This isn't a bug introduced by this patch, but can the same freed-ring
crash still happen on the resume path?

atl_resume_common() handles an aq_nic_start() failure like this:

drivers/net/ethernet/aquantia/atlantic/aq_pci_func.c:atl_resume_common() {
    ...
		ret = aq_nic_start(nic);
		if (ret)
			goto err_exit;
    ...
err_exit:
	if (ret < 0)
		aq_nic_deinit(nic, true);
    ...
}

Several steps in aq_nic_start() can still fail late:
aq_pci_func_alloc_irq(), aq_ptp_irq_alloc(), request_threaded_irq() for
the link vector, hw_irq_enable(), and the
netif_set_real_num_tx_queues() and netif_set_real_num_rx_queues()
calls. By then aq_vec_start() has already enabled NAPI,
aq_nic_service_timer_cb() has armed the service timer and queued the
service task, and some IRQs may already be registered.

aq_nic_deinit() then frees the rings. Nothing calls aq_nic_stop(), so
the timer, the service work, NAPI and the IRQs keep running. Suspend
turned the carrier off, so with the link up the service task can reach:

aq_nic_service_task()
  aq_nic_update_link_status()
    netif_carrier_on()
    netif_tx_wake_all_queues()

A later aq_ndev_start_xmit()->aq_nic_xmit() would then use the freed
buff_ring. Any registered IRQ could also schedule NAPI onto the freed
rings.

aq_ndev_open() handles the same failure by calling aq_nic_stop() before
aq_nic_deinit(). Should atl_resume_common() do the same?

> @@ -1428,8 +1430,7 @@ int aq_nic_stop(struct aq_nic_s *self)
>  {
>  	unsigned int i = 0U;
>  
> -	netif_tx_disable(self->ndev);
> -	netif_carrier_off(self->ndev);
> +	WRITE_ONCE(self->xdp_tx_enabled, false);
>  
>  	timer_delete_sync(&self->service_timer);
>  	cancel_work_sync(&self->service_task);
> @@ -1448,6 +1449,18 @@ int aq_nic_stop(struct aq_nic_s *self)
>  
>  	aq_ptp_ring_stop(self);
>  
> +	/* Internal restarts disable NAPI without deleting it, so there is
> +	 * no implicit RCU grace period. Drain external XDP transmitters
> +	 * that passed the admission gate before stopping the TX queues.
> +	 */
> +	synchronize_net();
> +
> +	/* Service work, IRQs, NAPI and external XDP can no longer wake
> +	 * queues. Drain SKB transmit before aq_nic_deinit() frees rings.
> +	 */
> +	netif_tx_disable(self->ndev);
> +	netif_carrier_off(self->ndev);
> +
>  	return self->aq_hw_ops->hw_stop(self->aq_hw);
>  }

[Severity: Medium]
With netif_tx_disable() moved here, the TX queues stay awake while
hw_irq_disable(), the IRQ frees, aq_vec_stop(), aq_ptp_ring_stop() and
synchronize_net() run. Can aq_ndev_start_xmit() still pass PTP packets
to aq_ptp_xmit() during that window?

Nothing in the stop path clears AQ_NIC_PTP_DPATH_UP. aq_ptp_xmit() also
does not check queue or ring state before posting to ptp_tx:

drivers/net/ethernet/aquantia/atlantic/aq_ptp.c:aq_ptp_xmit() {
    ...
	err = aq_ptp_skb_put(&aq_ptp->skb_ring, skb);
    ...
	frags = aq_nic_map_skb(aq_nic, skb, ring);

	if (likely(frags)) {
		err = aq_nic->aq_hw_ops->hw_ring_tx_xmit(aq_nic->aq_hw,
						       ring, frags);
    ...
}

By this point aq_ptp_ring_stop() has stopped ptp_tx with
hw_ring_tx_stop() and has disabled the PTP NAPI. ptp_tx.hw_head only
advances in aq_ptp_poll(), so it stays where it was.

On teardown, aq_ptp_ring_deinit() calls aq_ring_tx_clean(). That loop
only runs while sw_head != hw_head. aq_ring_tx_deinit() walks to
sw_tail, but it is not used for this ring:

drivers/net/ethernet/aquantia/atlantic/aq_ptp.c:aq_ptp_ring_deinit() {
    ...
	aq_ring_tx_clean(&aq_ptp->ptp_tx);
	aq_ring_rx_deinit(&aq_ptp->ptp_rx);
}

Then aq_ptp_ring_free()->aq_ring_free() frees buff_ring.
aq_ptp_skb_ring_release() drops only the extra skb_get() reference.

Does this leak the skb reference, its DMA mappings and the socket wmem
charge for each PTP skb sent during an internal restart or ndo_stop?

Before this patch, netif_tx_disable() at the top of aq_nic_stop() kept
those descriptors off the ptp_tx ring. The commit message says:

  Keep the rings allocated while draining them

But nothing appears to drain the PTP TX ring.

[ ... ]

> diff --git a/drivers/net/ethernet/aquantia/atlantic/aq_ring.c b/drivers/net/ethernet/aquantia/atlantic/aq_ring.c
> index e1193c6719d9d..6ff916fe25e42 100644
> --- a/drivers/net/ethernet/aquantia/atlantic/aq_ring.c
> +++ b/drivers/net/ethernet/aquantia/atlantic/aq_ring.c

[ ... ]

> @@ -433,6 +442,8 @@ int aq_xdp_xmit(struct net_device *dev, int num_frames,
>  			drop++;
>  	}
>  
> +	rcu_read_unlock();
> +
>  	return num_frames - drop;
>  }

[Severity: High]
This is a pre-existing issue, but since aq_xdp_xmit() is being changed
here: does this loop follow the ndo_xdp_xmit return value contract?

If a frame in the middle of the batch fails, the loop adds it to drop,
keeps going, and returns num_frames - drop. bq_xmit_all() treats that
value as the number of frames sent from the start of the batch:

kernel/bpf/devmap.c:bq_xmit_all() {
    ...
	sent = dev->netdev_ops->ndo_xdp_xmit(dev, to_send, bq->q, flags);
    ...
	for (i = sent; unlikely(i < to_send); i++)
		xdp_return_frame_rx_napi(bq->q[i]);
    ...
}

Suppose frame k fails and frame k+1 succeeds. devmap then frees the last
drop frames, and some of those are already posted to the TX ring with
buff->xdpf set. When aq_ring_tx_clean() or aq_ring_tx_deinit() later
completes those descriptors, they return the frames again. Would that
double free the xdp_frame and its page_pool page? The frame that
actually failed is never returned, so it leaks.

A frame in the middle can fail in a few ways:

  - aq_nic_map_xdp() returns 0 after a dma_mapping_error().
  - A frame has more than AQ_CFG_SKB_FRAGS_MAX frags while the others
    are smaller.
  - aq_ring_update_queue_state() stops the subqueue for one frame and
    wakes it for the next one, after concurrent NAPI cleaning frees
    descriptors:

aq_ring.c:aq_ring_update_queue_state() {
	if (aq_ring_avail_dx(ring) <= AQ_CFG_SKB_FRAGS_MAX)
		aq_ring_queue_stop(ring);
	else if (aq_ring_avail_dx(ring) > AQ_CFG_RESTART_DESC_THRES)
		aq_ring_queue_wake(ring);
}

Should the loop break on the first NETDEV_TX_BUSY and return the number
of frames actually queued?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211085922.1100692-1-hanson.wang%40ugreen.com
