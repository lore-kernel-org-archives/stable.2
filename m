Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467405;
	b=dydO2AFWwqF46ak38EMhny+4FdrVrgn9+qMypnPdSNtqdZq+pRrfJJZrVw9r+342oFV2
	 zhHWpOY7q74t6hYuFpg3U/IgQVoeYCQevT1uX683zTwJyncV3pkVIuoHOXbaWyh6G2cOH
	 WyxUabk+/oH+3vfo0OmTDXyTHYqJ8hGMUS12TJtvvHo6om9kpKrfKfGCBOi1jXmo9/Thq
	 MmtwL63TzYayiYPjxysh80kjchmcgyhGP+i26iRC7fgBKlwLHKGvu7Lez49olNes0JhgO
	 yyazekzievYcBGPAYV/hXW0Po9RJnu0sfooeacWMbUxvXkDeefkgCnFaw9frnlHlUNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467405;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=atMSwQ2jFlMmFFhb939cQbD6vyYuBVW+CLPclFF93GU=;
	b=yfJ+cCLtyUgHz7C7zdnJ9mo2ND+g1/BqsysuZEJa6a/UydP5Ji72MO5l/SNdgY3dswI/
	 /AGJzMzVJjTYQfKKUYbD55WCRH+mq8p3om3R7x/+fiLPzjRsDpGoja7QcXUgQBCZMOzW1
	 VfzCrQeF+tLX43iIt2nphYgxS5fJyCXMYWfXWf+ZOEbUJe14G3Y8llglQ1ot/Z5POmosr
	 WlSNKrQDGN6duyHDx2hFdU1mRC3PlnJnbAlbu++R0Kb1zcfzGT+yElirjo2fiphxEqn1W
	 7tDU1ttnV3JrshsdKkGO1ixSSWUc5MfdNv3hLGGXhQR9Vs4iBg1L6FL1kYzgS9MslYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaFAK4G2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C345606A332;
	Thu, 17 Dec 2026 00:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FaFAK4G2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B192F1F00936;
	Thu, 17 Dec 2026 00:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467405;
	bh=atMSwQ2jFlMmFFhb939cQbD6vyYuBVW+CLPclFF93GU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FaFAK4G2JrEJQfCsGinvNrXVv1kf5VgV8s6LbQrLKAObZzBbL+AIb2h9rgQb8nQbs
	 yd+fGdeTWsJDaAf2ZEuRADlniJsD3UGMoArlz5duDjuwJzUa7A6f/HsbVySJy0V1o0
	 p3jaRrnK0W/LRxKACa5lLGwn6CSnVE321kG/ADM0tk0dJ6odvJ5pNObcYgFuFuiroj
	 39tyf4MAzlQf2ObirVqHOnG+J1nsWfwb3oLepKIL+jpzXn3jZePEMX8Pc+mWQE2T0K
	 a7drvmGOPfEU2R9YBW2gq3W/d74YtdSPSxYLqSRNu/pqVD4gE4i+Sdcsc5+MRgG+F8
	 Zcm9lpl+kYoKg==
Subject: Re: [PATCH net] qede: publish ptp only after its state is initialized
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 17 Dec 2026 00:30:04 +0000
Message-ID: <179746740429.3147.4660217299442679379@kernel.org>
In-Reply-To: <20261214082932.2497450-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082932.2497450-1-yuanfuxie@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ptp->clock is still being initialized after the ptp object is
  published, which contradicts the patch's own claim ('publish ptp only…
- [Medium] qede: UAF via live qede_ptp_disable() on clock registration
  failure
- [Medium] qede: UAF and NULL p_ptp_ptt in qede_ptp_disable() on clock
  register failure
- [Low] The patch also fixes a second, independent crash, and the commit
  message does not mention it.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  keeps it and makes it reachable.

--

qede: publish ptp only after its state is initialized

This patch moves PTP clock registration out of qede_ptp_enable() into a
new function, qede_ptp_register_clock(). qede_ptp_enable() now
initializes the spinlock and the TX timestamp work before it publishes
edev->ptp, and it is called before register_netdev(). The clock is
registered after the netdev name is final, and PTP is disabled again if
register_netdev() fails.

> diff --git a/drivers/net/ethernet/qlogic/qede/qede_ptp.c b/drivers/net/ethernet/qlogic/qede/qede_ptp.c
> index e3fe6306a85ce..e7fc353da6ba1 100644
> --- a/drivers/net/ethernet/qlogic/qede/qede_ptp.c
> +++ b/drivers/net/ethernet/qlogic/qede/qede_ptp.c

[ ... ]

> @@ -460,14 +455,28 @@ int qede_ptp_enable(struct qede_dev *edev)

[ ... ]

> +void qede_ptp_register_clock(struct qede_dev *edev)
> +{
> +	struct qede_ptp *ptp = edev->ptp;
> +
> +	if (!ptp)
> +		return;
> +
>  	/* Fill the ptp_clock_info struct and register PTP clock */

[ ... ]

> @@ -485,19 +494,9 @@ int qede_ptp_enable(struct qede_dev *edev)
>  	ptp->clock = ptp_clock_register(&ptp->clock_info, &edev->pdev->dev);
>  	if (IS_ERR(ptp->clock)) {
>  		DP_ERR(edev, "PTP clock registration failed\n");
> +		ptp->clock = NULL;

[Severity: Medium]
Because edev->ptp is now published before register_netdev(), a clock
registration failure in qede_ptp_register_clock() tears PTP down
underneath live users. The damage is not limited to the qede_ptp
allocation itself.

qede_ptp_disable() calls ptp->ops->disable(), which ends up in
qed_ptp_hw_disable():

	qed_ptt_release(p_hwfn, p_ptt);
	p_hwfn->p_ptp_ptt = NULL;

Some callers may already have loaded edev->ptp: qede_ptp_rx_ts() in
NAPI, qede_ptp_task(), or qede_hwtstamp_set()->
qede_ptp_cfg_filters(). Such a caller can take ptp->lock right after
the disable drops it and call back into qed. qed_ptp_hw_read_rx_ts(),
qed_ptp_hw_read_tx_ts() and qed_ptp_hw_cfg_filters() pass
p_hwfn->p_ptp_ptt straight to qed_rd()/qed_wr(). So even in the window
before kfree(ptp), this is a NULL pointer dereference.

Readers that run under rtnl are not excluded either, because
__qede_probe() does not hold rtnl around qede_ptp_register_clock().
SIOCGHWTSTAMP does not require CAP_NET_ADMIN, and qede_hwtstamp_get()
copies ptp->tx_type and ptp->rx_filter out of a qede_ptp that may
already have been freed. dev_get_hwtstamp() then copies those values
to user space.

Could the PHC also be registered before register_netdev()? Then every
PTP failure would be unwound while the netdev is still invisible.
The clock name looks cosmetic, so does it really have to wait for
register_netdev() to finalize edev->ndev->name?

[Severity: Medium]
With qede_ptp_enable() moved ahead of register_netdev(), edev->ptp is
already in use by the time qede_ptp_register_clock() runs here. Once
register_netdev() returns and drops rtnl, user space can open the
device, enable TX timestamping through qede_hwtstamp_set() and start
transmitting before this call is reached.

If ptp_clock_register() then fails, qede_ptp_register_clock() calls
qede_ptp_disable() without rtnl or edev->qede_lock held and with the
TX and RX queues still running:

	cancel_work_sync(&ptp->work);
	...
	kfree(ptp);
	edev->ptp = NULL;

Nothing prevents qede_start_xmit()->qede_ptp_tx_ts() from loading
edev->ptp before the NULL store, setting ptp->tx_skb and calling
schedule_work(&ptp->work) after cancel_work_sync() has returned. That
writes into the freed qede_ptp and leaks the reference taken by
skb_get(). It also lets qede_ptp_task() run later on a freed
work_struct. qede_ptp_rx_ts() in NAPI does the same unlocked load of
edev->ptp and then takes ptp->lock.

Before this patch, the failure path oopsed in ptp_clock_unregister()
on the ERR_PTR before kfree(ptp) was reached. Because ptp->clock is
now reset to NULL first, the free is actually reached on a live
netdev.

The comment in qede_ptp_disable() already says it has to run after
the TX queues are drained. Is it safe to call it from this point in
probe at all? Would it work for qede_ptp_register_clock() to only log
the failure and keep the PTP state, since qede_ptp_get_ts_info()
already copes with ptp->clock == NULL?

[Severity: Medium]
By the time qede_ptp_register_clock() runs, edev->ptp is already
published and the netdev is registered. On failure, the ERR_PTR from
ptp_clock_register() stays in the shared ptp->clock field while DP_ERR()
prints to the console. Only after that is it reset to NULL.

Can a concurrent ethtool -T or ethtool-netlink tsinfo request see the
error pointer? qede_get_ts_info()->qede_ptp_get_ts_info() runs under
rtnl, which __qede_probe() does not hold here. It only checks for NULL:

drivers/net/ethernet/qlogic/qede/qede_ptp.c:qede_ptp_get_ts_info() {
    ...
	if (ptp->clock)
		info->phc_index = ptp_clock_index(ptp->clock);
    ...
}

ptp_clock_index() then reads ptp->index through the error pointer.

Could the clock be registered into a local variable instead? Only a
valid pointer would then be stored into ptp->clock (with
WRITE_ONCE()/READ_ONCE()), so readers would see either NULL or a valid
clock.

[Severity: Low]
This isn't a bug, but this added NULL assignment also fixes a second
crash that the commit message doesn't mention. Before the patch, a failed
ptp_clock_register() left the ERR_PTR in ptp->clock, and
qede_ptp_disable() then did:

	if (ptp->clock) {
		ptp_clock_unregister(ptp->clock);

ptp_clock_unregister()->ptp_vclock_remove_sysfs() dereferences
ptp->is_virtual_clock through the error pointer.

The changelog only describes the publish-before-init race:

  "Split clock registration from qede_ptp_enable().  Initialize the PTP
  state and publish edev->ptp before register_netdev(), then register
  the clock after the netdevice name is finalized."

Since this is tagged for stable, could the commit message also mention
the fix to the clock registration failure path?

>  		qede_ptp_disable(edev);

[Severity: High]
This is a pre-existing issue, but because ptp->clock is now set to NULL
first, this teardown actually reaches kfree(ptp) while the netdev is
live. Before the patch, ptp_clock_unregister(ERR_PTR) oopsed before it
got that far.

In __qede_probe(), qede_ptp_register_clock() runs after register_netdev()
without rtnl held. qede_ptp_disable() does not stop TX or NAPI before
freeing:

drivers/net/ethernet/qlogic/qede/qede_ptp.c:qede_ptp_disable() {
    ...
	/* Cancel PTP work queue. Should be done after the Tx queues are
	 * drained to prevent additional scheduling.
	 */
	cancel_work_sync(&ptp->work);
    ...
	kfree(ptp);
	edev->ptp = NULL;
}

Meanwhile, once TX timestamping has been enabled with SIOCSHWTSTAMP,
qede_start_xmit()->qede_ptp_tx_ts() reads edev->ptp without a lock:

	ptp = edev->ptp;
	if (!ptp)
		return;
    ...
		ptp->tx_skb = skb_get(skb);
		ptp->ptp_tx_start = jiffies;
		schedule_work(&ptp->work);

Can a timestamping transmit load edev->ptp before the NULL store and
then write into the freed qede_ptp? It could also re-queue ptp->work
after cancel_work_sync(), so qede_ptp_task() would later run on a freed
work_struct.

Several other paths read edev->ptp the same way: qede_ptp_rx_ts() in
NAPI, and qede_hwtstamp_set()/get() and qede_ptp_get_ts_info() under
rtnl. The commit message itself expects timestamp ioctls and
timestamping transmits right after register_netdev(), which is when
this teardown runs. Moving qede_ptp_enable() before register_netdev()
also opens the window a little earlier.

This needs ptp_clock_register() to fail during probe or a recovery
re-probe.

Would it work to keep the ptp state when clock registration fails and
run without a PHC? qede_ptp_get_ts_info() already handles
ptp->clock == NULL. Another option would be to stop TX and NAPI before
tearing the state down.

>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214082932.2497450-1-yuanfuxie%40stu.pku.edu.cn
