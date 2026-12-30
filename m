Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638848;
	b=cS8qVtzSi2CmNtpMQKKOPhBCoZ7YP9ZauZu609IC19yeOQtcmj2OWwURKNLGB/QDNbMT
	 2ywlZaEQgki16BpK7aAU6mAqgcN4pgoAb9G4tHLwYXm/yW+pg6N0Llsa3GoZI+luIaCWY
	 dmQuVEFRdLTnxD7IOdlCnJHtIBJcSNbQM86hQSsFCHRl/y+mzJ//5h1h9VYMbT0xH2MU7
	 4AC4FO4MbtXSblt0bfYvgYF4M5/VE7QLlfiyEot5JkZF8t9coXnQgfQeJ6ke3QysW0Dd6
	 m2nQ43dDrxJZjkFB+//UOus8A0ExccHmkWNQRcdWV7J6DREzvJmSYuNHBZHH/XLbg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638848;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xdHwFsWA8qoP74vGlvKzO/ngGEtJI7RojnGwElcGJGY=;
	b=GwuKihKt25TIx7F7wMKrvJvQzSxzpwFVt+e0C6LcpokYdtiZ0SrxvFGmjn5H5M4up5FL
	 cr2fbsTW0T1DZMZZEft90kLH1aQmEeTGRhksJPCTZxN6Qf+WpcPkBCjIhIk+QiFMjHxGy
	 UUwMDfaX4YCPDtJk0aj84uKcJ2WKUws/iDdeGz9a5CwQ/LZEnugVnYkXalWiYV4i9Wux7
	 7G7nlO+yKPfmcxqDa2irZL4XpJJbQEXmvD3Nf9lPOM9IoiLjQphMSAC5d1H2jCSjB4nML
	 cO8Sv1+KKeK6+8WcR6b8WKVTOk4BFLE1Y+Ub2uERyKBcGjjko2Ftx0EzuflKyHhnOig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l247SUB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202BF606A31F;
	Wed, 30 Dec 2026 13:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l247SUB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7D3B1F000DB;
	Wed, 30 Dec 2026 13:54:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638847;
	bh=xdHwFsWA8qoP74vGlvKzO/ngGEtJI7RojnGwElcGJGY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l247SUB1Wio/g5FZ4GD2X8lqlbjWnK64v3DMp8dajVE/EQzhF2R2hAZkFmHmXCcka
	 zqZip8s6ADXWKedTH8bjwm+yiEBuMo9Fwui1wfvpKulZuAURSfxd/NzrO2vMbXEfZ9
	 Kd226M5JojwT/T6lOaf7+jZxQpDl45K3HcFn412jBmJDFIcix2MRzMCl+V3GuSMENn
	 bY/58bUjBMM/tDmC7o9Oqfs2xoHXUhCIGLtcNZt0qK27J5e7TRmlECMjdcWvZueTJY
	 7nfJWyZR9E2FzMpKVIHY9Rt03rvuM3hc6sjC3Ucck3U4pTJ5T6WSP3RER4vrEP33UZ
	 +wqoltZORGwxA==
Subject: Re: [PATCH net v7] net/ncsi: keep the request alive through transmit
From: netdev-bot+sashiko@kernel.org
To: xuyuqiabc@gmail.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gwshan@linux.vnet.ibm.com,
 joel@jms.id.au, lvsr1@lenovo.com, xuyq21@lenovo.com, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 13:54:06 +0000
Message-ID: <179863884634.2435140.14880096244838653539@kernel.org>
In-Reply-To: <20261228075306.2010545-1-xuyuqiabc@gmail.com>
References: <20261228075306.2010545-1-xuyuqiabc@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 21 potential
issue(s) to consider.

Critical: 0 (4) · High: 5 (1) · Medium: 10 (11) · Low: 6 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] ncsi_stop_dev() no longer returns the NCSI state machine to
  ncsi_dev_state_functional.
- [High] One dropped command now permanently aborts probe, configuration
  or failover.
- [High] A channel can be added to ndp->channel_queue twice, corrupting
  the list.
- [High] The new rx_events queue keeps response skbs beyond the receive
  path's RCU read-side section without holding a reference on skb->dev.
- [High] ncsi_xmit_cmd() uses skb_get() to pass the same sk_buff to
  dev_queue_xmit() that it keeps in nr->cmd.
- [Medium] ncsi_xmit_cmd() treats NET_XMIT_CN as a successful transmit
  because net_xmit_errno() maps it to 0.
- [Medium] Two guarantees in the commit message do not match the code.
- [Medium] The subject "keep the request alive through transmit" and the
  single Fixes: tag describe a small lifetime fix.
- [Medium] If EC, AE or GLS fails to transmit after ECNT succeeded,
  ncsi_configure_channel() marks the channel INACTIVE without sending…
- [Medium] When the Disable Channel (DC) or Deselect Package (DP)
  transmit fails, ncsi_suspend_channel() marks the channel INACTIVE…
- [Medium] A channel queued by a link-down AEN while it is being
  configured has its monitor restarted at config_done and is then…
- [Medium] ndp->flags is still modified without ndp->lock when
  ncsi_probe_channel() sets NCSI_DEV_PROBED and when ncsi_check_hwa()…
- [Medium] ncsi_abort_active_channel() can restart a channel monitor
  after ncsi_stop_dev() has stopped it.
- [Medium] clear_one_vid() clears the software VLAN filter entry before
  the Set VLAN Filter disable command is transmitted.
- [Medium] net/ncsi: HOL blocking and response drops on shared
  ndp->rx_events FIFO
- [Low] The patch silently fixes a network namespace reference leak.
- [Low] The comments on ndp->busy and in ncsi_process_next_channel()
  describe ownership rules the code does not follow.
- [Low] New failure paths in ncsi_rcv_rsp() return -ENOMEM
  (skb_share_check() failure) and -ENOBUFS (rx_events full) to the…
- [Low] The comment on ncsi_abort_active_channel() says it restores the
  active channel's previous state.
- [Low] net/ncsi: spurious ncsi_rx_schedule() softirq wakeups in
  ncsi_xmit_cmd()
- [Low] net/ncsi: redundant ndp->lock cycles and spurious rx_tasklet
  schedule

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_cis() passes a NULL package to ncsi_add_channel()…
- [Critical] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_gp() writes MAC and VLAN filter entries using the…
- [Critical] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_gc() accepts up to 255 VLAN filters and 765 MAC…
- [Critical] This problem wasn't introduced by this patch, but when
  ncsi_start_dev() fails, ftgmac100_open() frees the RX/TX buffers and…
- [High] This problem wasn't introduced by this patch, but the NCSI
  receive path never checks that a frame contains the header or payload…
- [Medium] This problem wasn't introduced by this patch, but a
  synchronous failure in ncsi_send_cmd_nl() produces two NLMSG_ERROR…
- [Medium] This problem wasn't introduced by this patch, but
  NCSI_CMD_SEND_CMD handles undiscovered packages inconsistently.
- [Medium] This problem wasn't introduced by this patch, but
  NCSI_CMD_PKG_INFO assumes package IDs are contiguous from 0.
- [Medium] This problem wasn't introduced by this patch, but
  ndp->channel_probe_id keeps its partial value when a GLS transmit…
- [Medium] This problem wasn't introduced by this patch, but a reset that
  arrives while NCSI_DEV_RESHUFFLE is set never clears that flag.
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_rcv_rsp() matches a response to a request only by the 8-bit…
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_choose_active_channel() initializes with_link once, outside the…
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_gc() overwrites nc->mac_filter.addrs and…
- [Medium] This problem wasn't introduced by this patch, but a netlink
  configuration change can be lost at the end of probing.
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_write_channel_info() reads channel state, link data, the VLAN…
- [Medium] This problem wasn't introduced by this patch, but the state
  machine advances when the controller rejects a mandatory command or…
- [Low] This problem wasn't introduced by this patch, but the UAPI
  documentation for NCSI_CMD_SEND_CMD omits the mandatory NCSI_ATTR_DATA…
- [Low] This problem wasn't introduced by this patch, but several RCU
  list walks run in process context without rcu_read_lock() or a lockdep…

--

net/ncsi: keep the request alive through transmit

This commit holds a request reference across dev_queue_xmit() and arms the
response timer only after a successful transmit. It also adds an ordered RX
event queue, moves channel processing onto the state machine work item and
adds abort and recovery handling. Device teardown, object freeing and the
ftgmac100 remove path are reworked as well.

Link: https://lore.kernel.org/r/20261225053559.971389-1-xuyuqiabc@gmail.com/

> net/ncsi: keep the request alive through transmit

[ ... ]

> Fixes: 6389eaa7fa9c ("net/ncsi: NCSI command packet handler")
> Cc: stable@vger.kernel.org

[Severity: Medium]
Could this be split so that the crash fix can be backported on its own?

The subject and the single Fixes: tag describe a small lifetime fix. The
patch changes 7 files with 795 insertions and 203 deletions.

The reported crash looks to be addressed by the request refcount, the early
response handling and the later timer arming in ncsi_xmit_cmd()
(net/ncsi/ncsi-cmd.c). These parts seem separable from that:

  - the busy/RESETTING/RESET_PENDING protocol, for example the
    current_work() checks in ncsi_reset_dev() (net/ncsi/ncsi-manage.c)
  - RCU freeing and user counting
  - VLAN cleanup
  - the ftgmac100 changes

Documentation/process/stable-kernel-rules.rst asks for patches that are
obviously correct and tested, and no bigger than 100 lines with context.

The commit message says the crash was not reproduced on hardware and no
hardware retest was run. The listed tests do not mention reset, suspend,
configure failure, ifdown/ifup or removal.

> Run channel selection and every configure and suspend step on the
> state machine work item. External callers only queue channels and
> reserve an idle work item under ndp->lock before waking it; channel
> dequeue, active-channel ownership and state transitions stay
> serialized by the work item.

[ ... ]

> down. Shared flag updates take ndp->lock, the final request put wakes
> the worker under that lock, and reset marks itself executing before
> scanning channels.

[Severity: Medium]
Are these two descriptions accurate?

For the first one, ncsi_reset_dev() (net/ncsi/ncsi-manage.c) has no
current_work() check before it selects a channel. With the machine idle and
no active channel, selection runs in the caller's context:

ncsi_set_interface_nl()
  ncsi_reset_dev()
    ncsi_choose_active_channel()

When there is an active channel, ncsi_reset_dev() writes active_channel,
active_package and nd->state from that same external context.

For the second one, these updates in net/ncsi/ncsi-manage.c do not take
ndp->lock:

ncsi_probe_channel():
	ndp->flags |= NCSI_DEV_PROBED;

ncsi_check_hwa():
	ndp->flags &= ~NCSI_DEV_HWA;
	...
	ndp->flags |= NCSI_DEV_HWA;

Could either the code or the commit message be adjusted so they agree?

> diff --git a/drivers/net/ethernet/faraday/ftgmac100.c b/drivers/net/ethernet/faraday/ftgmac100.c
> index 6d2fe5c2f3903..2d94b0a547a3a 100644
> --- a/drivers/net/ethernet/faraday/ftgmac100.c
> +++ b/drivers/net/ethernet/faraday/ftgmac100.c

[ ... ]

> @@ -1610,12 +1611,12 @@ static int ftgmac100_open(struct net_device *netdev)
>  		/* If we have a PHY, start polling */
>  		phy_start(netdev->phydev);
>  	}
> -	if (priv->use_ncsi) {
> +	if (nd) {
>  		/* If using NC-SI, set our carrier on and start the stack */
>  		netif_carrier_on(netdev);
>  
>  		/* Start the NCSI device */
> -		err = ncsi_start_dev(priv->ndev);
> +		err = ncsi_start_dev(nd);
>  		if (err)
>  			goto err_ncsi;
>  	}

[Severity: Critical]
This is a pre-existing issue, but can the MAC keep writing received frames
into freed memory when ncsi_start_dev() fails in ftgmac100_open()
(drivers/net/ethernet/faraday/ftgmac100.c)?

ftgmac100_init_all() has already enabled RX DMA in MACCR through
ftgmac100_start_hw() by this point. The error path then does:

err_ncsi:
	phy_stop(netdev->phydev);
	napi_disable(&priv->napi);
	netif_stop_queue(netdev);
err_alloc:
	ftgmac100_free_buffers(priv);
	free_irq(netdev->irq, netdev);
err_irq:
	netif_napi_del(&priv->napi);
err_hw:
	iowrite32(0, priv->base + FTGMAC100_OFFSET_IER);
	ftgmac100_free_rings(priv);

Nothing here clears MACCR, and the IER write only masks interrupts. In
contrast, ftgmac100_stop() calls ftgmac100_stop_hw() before freeing the
buffers and rings.

The patch makes this easier to reach. An ifup, then ifdown during NC-SI probe
or configuration, then ifup can now get -ENOTTY or -EBUSY from
ncsi_start_dev().

Would it make sense to call ftgmac100_stop_hw(priv) at err_ncsi, before
anything is freed?

[ ... ]

> diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
> index 2c9d1f22c16a9..6417f5da4843c 100644
> --- a/net/ncsi/internal.h
> +++ b/net/ncsi/internal.h

[ ... ]

> @@ -336,9 +348,14 @@ struct ncsi_dev_priv {
>  	unsigned int        pending_req_num; /* Number of pending requests */
>  	struct ncsi_package *active_package; /* Currently handled package  */
>  	struct ncsi_channel *active_channel; /* Currently handled channel  */
> +	bool                busy;            /* State machine owns a channel */

[Severity: Low]
This isn't a runtime bug, but does the comment on busy in struct
ncsi_dev_priv (net/ncsi/internal.h) match how the field is used?

In net/ncsi/ncsi-manage.c:

  - ncsi_set_idle() clears active_channel and then sets busy = true when
    requests or a reset are pending
  - ncsi_abort_active_channel() clears active_channel and sets
    busy = !ndp->stopping
  - ncsi_start_dev() sets busy = true for probing, before any channel exists

The flag seems to reserve execution of the state machine rather than indicate
channel ownership.

The new comment in ncsi_process_next_channel() has a similar mismatch. It
says channel selection belongs to the work item, but ncsi_reset_dev() can
select a channel from an external caller.

[ ... ]

> diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
> index b3ff37a181d73..3800f57f10a56 100644
> --- a/net/ncsi/ncsi-cmd.c
> +++ b/net/ncsi/ncsi-cmd.c

[ ... ]

> @@ -389,20 +419,50 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
>  	else
>  		eth_broadcast_addr(eh->h_source);
>  
> -	/* Start the timer for the request that might not have
> -	 * corresponding response. Given NCSI is an internal
> -	 * connection a 1 second delay should be sufficient.
> +	/* Arm the response timer only after a successful transmit and
> +	 * only if no early response was queued.
>  	 */
> -	nr->enabled = true;
> -	mod_timer(&nr->timer, jiffies + 1 * HZ);
> +	skb = skb_get(nr->cmd);

[Severity: High]
Is nr->cmd->dev still usable in the timeout path if a qdisc holds this skb
for longer than the response timer?

skb_get() in ncsi_xmit_cmd() (net/ncsi/ncsi-cmd.c) hands the same sk_buff to
dev_queue_xmit() that stays in nr->cmd. A successful return only means the
skb was queued, and the 1 second timer is armed at that point.

With a netem qdisc and more than 1 second of delay plus jitter,
tfifo_enqueue() (net/sched/sch_netem.c) can link the skb into its rbtree:

	rb_link_node(&nskb->rbnode, parent, p);

skb->rbnode shares storage with skb->dev, and netem only restores skb->dev
at dequeue. If the timer fires first for a netlink-driven request,
ncsi_send_netlink_timeout() (net/ncsi/ncsi-netlink.c) does:

	net = dev_net(nr->cmd->dev);

Can that dereference NULL, or an rb node belonging to another skb?

The skb_get() sharing is older than this patch, but the reworked
ncsi_request_timeout() relies on nr->cmd staying usable. Would passing a
clone to dev_queue_xmit(), or storing the device separately, avoid this?

> +	spin_lock_irqsave(&ndp->lock, flags);
> +	nr->xmit = true;
> +	spin_unlock_irqrestore(&ndp->lock, flags);
>  
> -	/* Send NCSI packet */
> -	skb_get(nr->cmd);
> -	ret = dev_queue_xmit(nr->cmd);
> +	ret = dev_queue_xmit(skb);
> +	if (ret > 0)
> +		ret = net_xmit_errno(ret);

[Severity: Low]
This isn't a bug, but could some of the back-to-back ndp->lock round
trips be avoided?

All three enqueue paths in ncsi_rcv_rsp() (net/ncsi/ncsi-rsp.c) drop
ndp->lock and then call ncsi_rx_drain(), which takes it again as its
first step. Every received AEN and response pays for an extra
irqsave/irqrestore cycle. Would a variant of ncsi_rx_drain() that is
entered with ndp->lock held work here?

ncsi_xmit_cmd() (net/ncsi/ncsi-cmd.c) has the same pattern:

  - it takes and releases ndp->lock only to test ndp->stopping, shortly
    before ncsi_alloc_request() takes the lock again
  - after the transmit, the error and early response paths drop the lock
    and call ncsi_rx_schedule(), which takes it again to test
    ndp->stopping. The error path does this even if nothing is queued on
    ndp->rx_events, so the tasklet can run for no reason.

Could the stopping test be done under the lock that ncsi_alloc_request()
already takes, as long as callers can still tell -ENODEV from -ENOMEM?

NC-SI is a low-rate control protocol, so the cost is small, but fewer
lock and unlock pairs would also make the locking easier to follow.

[Severity: Medium]
The commit message says a dropped packet takes the error path. Does that hold
in ncsi_xmit_cmd() (net/ncsi/ncsi-cmd.c) when the device is deactivated?

noop_enqueue() (net/sched/sch_generic.c) always drops the skb and returns
NET_XMIT_CN, and net_xmit_errno() maps that value to success:

	#define net_xmit_errno(e)	((e) != NET_XMIT_CN ? -ENOBUFS : 0)

If the interface goes down during probe or configuration, each command would
then appear to be sent, arm the timer and let the state machine advance when
it expires.

For ncsi_probe_channel() (net/ncsi/ncsi-manage.c), could this end with
NCSI_DEV_PROBED set and an empty or partial topology, even though no Select
Package command left the host?

[ ... ]

> diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
> index 2c228e7c05f88..53147b7330c77 100644
> --- a/net/ncsi/ncsi-manage.c
> +++ b/net/ncsi/ncsi-manage.c
> @@ -55,7 +55,6 @@ static void ncsi_report_link(struct ncsi_dev_priv *ndp, bool force_down)
>  	struct ncsi_channel *nc;
>  	unsigned long flags;
>  
> -	nd->state = ncsi_dev_state_functional;
>  	if (force_down) {
>  		nd->link_up = 0;
>  		goto report;

[Severity: High]
Does ncsi_stop_dev() (net/ncsi/ncsi-manage.c) still return the state machine
to idle after this removal?

It ends with ncsi_report_link(ndp, true) and relied on that call to set
nd->state to ncsi_dev_state_functional. No replacement was added there, and
ndp->work and ndp->busy are left alone too.

If the interface goes down during probe, config or suspend, the work item
keeps stepping against the closed netdev. The next ifup then fails in
ncsi_start_dev():

	if (nd->state != ncsi_dev_state_registered &&
	    nd->state != ncsi_dev_state_functional)
		return -ENOTTY;

ftgmac100_open() (drivers/net/ethernet/faraday/ftgmac100.c) propagates that
error.

Can this also become permanent when a probe is interrupted before any package
is found? The remaining package IDs time out, and ncsi_probe_channel() still
sets NCSI_DEV_PROBED. Later opens would then take:

ncsi_start_dev()
  ncsi_reset_dev()
    ncsi_choose_active_channel()
      return -ENODEV

Nothing clears NCSI_DEV_PROBED until the driver is rebound.

An interrupted configuration could also reach config_done and restart the
channel monitor after ncsi_stop_dev() stopped it.

[ ... ]

> +/* The active channel failed to configure, suspend or probe. Restore its
> + * previous state, release active-channel ownership and report the link down.
> + * Outstanding event-driven requests are accounted for and queued channels
> + * are handed to the work item once no request remains.
> + */

[Severity: Low]
This isn't a runtime bug, but does ncsi_abort_active_channel()
(net/ncsi/ncsi-manage.c) really restore the previous state?

It installs whatever the caller passes:

	nc->state = channel_state;

ncsi_suspend_channel() passes NCSI_CHANNEL_INACTIVE after a DC or DP failure,
although the channel being suspended was active. The probe path passes -1 to
mean no change, which the comment doesn't mention.

> +static void ncsi_abort_active_channel(struct ncsi_dev_priv *ndp,
> +				      int channel_state)
> +{
> +	struct ncsi_channel *nc = ndp->active_channel;
> +	unsigned long flags;
> +	bool kick = false;
> +	bool restart = false;
> +
> +	if (nc && channel_state >= 0) {
> +		spin_lock_irqsave(&nc->lock, flags);
> +		nc->state = channel_state;
> +		if (channel_state == NCSI_CHANNEL_ACTIVE &&
> +		    !nc->monitor.enabled)
> +			restart = true;
> +		spin_unlock_irqrestore(&nc->lock, flags);
> +		if (restart)
> +			ncsi_start_channel_monitor(nc);

[Severity: Medium]
Can ncsi_abort_active_channel() (net/ncsi/ncsi-manage.c) re-arm the monitor
after ncsi_stop_dev() has stopped it?

nc->lock is dropped between the restart decision and the start call, so an
ifdown while a suspend step fails to transmit could give:

CPU1 (ndp->work)                     CPU2 (ifdown)
restart = true
spin_unlock_irqrestore(&nc->lock)
                                     ncsi_stop_dev()
                                       ncsi_stop_channel_monitor()
                                         timer_delete_sync()
ncsi_start_channel_monitor()
  mod_timer()

ndp->stopping is only set by ncsi_unregister_dev(), so it doesn't cover an
ordinary interface stop. The monitor would then run on a closed interface,
time out and queue the channel for suspend.

With the opposite ordering, can monitor.enabled stay true with no timer armed
and trigger the WARN_ON_ONCE() in ncsi_start_channel_monitor() later?

[ ... ]

> @@ -387,29 +481,26 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,

[ ... ]

>  	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
> -	spin_unlock_irqrestore(&ndp->lock, flags);
> -
> -	if (driven && cmd && --ndp->pending_req_num == 0)
> +	if (driven && cmd && !--ndp->pending_req_num)
>  		schedule_work(&ndp->work);
> +	spin_unlock_irqrestore(&ndp->lock, flags);

[Severity: Medium]
This isn't a bug introduced by this patch, but should the state machine
advance when the controller rejects a mandatory command or never answers?

ncsi_process_rsp() (net/ncsi/ncsi-rsp.c) and ncsi_request_timeout()
(net/ncsi/ncsi-manage.c) both finish in ncsi_put_request(), which schedules
the next step without any completion status.

If Enable Channel gets a non-zero response code, ncsi_validate_rsp_pkt()
returns -EPERM but the request still completes here. ncsi_configure_channel()
can then reach config_done and do:

	nc->state = NCSI_CHANNEL_ACTIVE;

Is the channel then reported as configured although the controller never
enabled it?

[ ... ]

> @@ -471,12 +581,15 @@ static void ncsi_suspend_channel(struct ncsi_dev_priv *ndp)
>  	struct ncsi_channel *nc, *tmp;
>  	struct ncsi_cmd_arg nca;
>  	unsigned long flags;
> +	bool channel_disabled;
>  	int ret;
>  
>  	np = ndp->active_package;
>  	nc = ndp->active_channel;
>  	nca.ndp = ndp;
>  	nca.req_flags = NCSI_REQ_FLAG_EVENT_DRIVEN;
> +	channel_disabled = nd->state == ncsi_dev_state_suspend_dc ||
> +			   nd->state == ncsi_dev_state_suspend_deselect;

[Severity: Medium]
Is the channel really disabled when ncsi_suspend_channel()
(net/ncsi/ncsi-manage.c) enters the suspend_dc state?

channel_disabled is computed on entry, so it is already true when the Disable
Channel command is about to be sent. Only DCNT has been attempted by then,
and that disables Tx only.

If the DC transmit fails, the channel becomes inactive in software while the
controller may still forward Rx traffic and send AENs. If the DP transmit
fails, the package is still selected.

ncsi_reset_dev() only suspends channels in this state:

	if (nc->state == NCSI_CHANNEL_ACTIVE) {

Does that mean the missing DC or DP is never retried before another channel
is configured?

[ ... ]

> @@ -591,7 +704,14 @@ static void ncsi_suspend_channel(struct ncsi_dev_priv *ndp)
>  
>  	return;
>  error:
> -	nd->state = ncsi_dev_state_functional;
> +	/* DCNT has been attempted once the state advanced to suspend_dc,
> +	 * so the channel may already be disabled. A DC or DP failure leaves
> +	 * the channel INACTIVE; it stays link-down until a new reset or
> +	 * start request reconfigures it. Earlier failures restore ACTIVE.
> +	 */
> +	ncsi_abort_active_channel(ndp, channel_disabled ?
> +				  NCSI_CHANNEL_INACTIVE :
> +				  NCSI_CHANNEL_ACTIVE);
>  }

[Severity: Medium]
This is a pre-existing issue, but should ndp->channel_probe_id be reset on
this error path in ncsi_suspend_channel() (net/ncsi/ncsi-manage.c)?

In the suspend_gls state the index is only reset when the loop completes:

	ret = ncsi_xmit_cmd(&nca);
	if (ret)
		goto error;
	ndp->channel_probe_id++;

	if (ndp->channel_probe_id >= ndp->channel_count) {
		ndp->channel_probe_id = 0;

If a GLS transmit fails at index N > 0, the next suspend with
NCSI_DEV_RESHUFFLE set resumes at N and skips the lower channels. Would
failover selection then use stale link state for those channels?

Converting qdisc drops into errors makes this easier to hit.

> @@ -1245,7 +1365,7 @@ static void ncsi_configure_channel(struct ncsi_dev_priv *ndp)
>  	return;
>  
>  error:
> -	ncsi_report_link(ndp, true);
> +	ncsi_abort_active_channel(ndp, NCSI_CHANNEL_INACTIVE);
>  }

[Severity: Medium]
What happens in ncsi_configure_channel() (net/ncsi/ncsi-manage.c) if EC, AE or
GLS fails to transmit after ECNT has already succeeded?

The channel is marked inactive here without sending DCNT or DC, so the
controller still has Tx, and possibly the whole channel, enabled.
ncsi_reset_dev() only suspends active channels, so the disable sequence won't
run later.

ncsi_rsp_handler_ecnt() (net/ncsi/ncsi-rsp.c) has also set
nc->modes[NCSI_MODE_TX_ENABLE].enable, and nothing clears it on this path.
When another channel in the package is configured, ncsi_channel_is_tx() sees
the stale flag:

	if (ncm->enable) {
		is_tx = false;

Does that skip ECNT for the replacement, leaving egress on the abandoned
channel?

[Severity: Medium]
Can a VLAN filter also stay enabled in the controller after this error path in
ncsi_configure_channel() (net/ncsi/ncsi-manage.c)?

clear_one_vid() drops the software entry before the Set VLAN Filter disable
command is transmitted:

	clear_bit(index, bitmap);
	ncf->vids[index] = 0;

If that transmit fails, the entry isn't restored, and the channel is now
eligible to be configured again. The next pass uses find_first_bit() to decide
which slots to disable, so it would skip this one.

> @@ -1329,6 +1449,7 @@ static int ncsi_choose_active_channel(struct ncsi_dev_priv *ndp)
>  	} else if (!found) {
>  		netdev_warn(ndp->ndev.dev,
>  			    "NCSI: No channel found to configure!\n");
> +		ncsi_set_idle(ndp);
>  		ncsi_report_link(ndp, true);
>  		return -ENODEV;
>  	}

[Severity: Medium]
This isn't a bug introduced by this patch, but should with_link be reset for
each package in ncsi_choose_active_channel() (net/ncsi/ncsi-manage.c)?

It is initialized once, outside the outer loop:

	with_link = false;
	NCSI_FOR_EACH_PACKAGE(ndp, np) {

With multi_package enabled, a link-up channel in one package leaves with_link
true for the next one. If that later package has multi_channel off, these two
tests act on the old value:

	if (with_link || np->multi_channel) {
	...
	if (with_link && !np->multi_channel)
		break;

Is the first eligible channel then queued even when its link is down, with
the loop stopping before it reaches a link-up channel?

> @@ -1542,7 +1663,7 @@ static void ncsi_probe_channel(struct ncsi_dev_priv *ndp)
>  	netdev_err(ndp->ndev.dev,
>  		   "NCSI: Failed to transmit cmd 0x%x during probe\n",
>  		   nca.type);
> -	ncsi_report_link(ndp, true);
> +	ncsi_abort_active_channel(ndp, -1);
>  }

[Severity: Medium]
Can updates to ndp->flags be lost when ncsi_probe_channel()
(net/ncsi/ncsi-manage.c) finishes?

It sets NCSI_DEV_PROBED without ndp->lock, and ncsi_check_hwa() changes
NCSI_DEV_HWA without it too. ncsi_aen_handler_lsc() (net/ncsi/ncsi-aen.c)
updates the same word under the lock:

CPU1 (AEN, holds ndp->lock)          CPU2 (ndp->work)
load flags
                                     ndp->flags |= NCSI_DEV_PROBED
store flags | NCSI_DEV_RESHUFFLE
                                     if (ndp->flags & NCSI_DEV_PROBED)
                                       false, selection is skipped

No request is outstanding and no work is queued at that point. Does the state
machine then stay in the probe state with busy set?

In the other direction, the unlocked store can erase NCSI_DEV_RESHUFFLE and
drop a failover request.

The unlocked writes are older than this patch, but the commit message says
shared flag updates take ndp->lock.

[ ... ]

> @@ -1561,6 +1684,23 @@ static void ncsi_dev_work(struct work_struct *work)
>  	case ncsi_dev_state_config:
>  		ncsi_configure_channel(ndp);
>  		break;
> +	case ncsi_dev_state_functional:
> +		spin_lock_irqsave(&ndp->lock, flags);
> +		if (ndp->pending_req_num) {
> +			spin_unlock_irqrestore(&ndp->lock, flags);
> +			break;
> +		}
> +		if (ndp->flags & NCSI_DEV_RESET) {
> +			spin_unlock_irqrestore(&ndp->lock, flags);
> +			ncsi_reset_dev(nd);
> +			break;
> +		}
> +		queued = !list_empty(&ndp->channel_queue);
> +		ndp->busy = queued;
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		if (queued)
> +			ncsi_process_next_channel(ndp);
> +		break;

[Severity: Low]
This isn't a correctness problem, but does ncsi_xmit_cmd()
(net/ncsi/ncsi-cmd.c) need to schedule the RX tasklet on every transmit
error?

If nr->rsp is NULL, this request never had an entry on ndp->rx_events,
so it cannot have blocked ncsi_rx_drain(). Even when an early response
was unlinked, the queue may be empty afterwards. In those cases
ncsi_rx_schedule() (net/ncsi/ncsi-rsp.c) takes ndp->lock again and
raises TASKLET_SOFTIRQ, which can wake ksoftirqd from process context,
only for ncsi_rx_drain() to find nothing to do. Qdisc drops converted by
net_xmit_errno() now take this path too.

The early response path after a successful transmit also schedules the
tasklet when ndp->rx_draining is already set, for example when
ncsi_aen_handler_lsc() transmits through ncsi_update_tx_channel() from
inside the drain loop. The running drainer would pick up the queued
response by itself there.

Could the tasklet be scheduled while ndp->lock is still held, and only
when the device is not stopping, no drain is running and rx_events is
not empty?

[Severity: High]
Does this recovery pass in ncsi_dev_work() (net/ncsi/ncsi-manage.c) recover
anything after a single dropped command?

ncsi_xmit_cmd() (net/ncsi/ncsi-cmd.c) now turns NET_XMIT_DROP into -ENOBUFS,
and the probe, config and suspend steps then call
ncsi_abort_active_channel(). That schedules this work item, but it does not
queue the failed channel again.

The code here only acts on NCSI_DEV_RESET or a non-empty channel_queue. With
an empty queue it clears busy and stops, so:

  - a failed configuration leaves the channel inactive, with no monitor and
    no retry
  - a failed DC or DP during failover leaves NCSI_DEV_RESHUFFLE set, but
    ncsi_choose_active_channel() is never called
  - a failed probe leaves NCSI_DEV_PROBED clear, and nothing probes again

Before this patch, a NET_XMIT_DROP return counted as sent, and the 1 second
timeout let the state machine advance.

Should this pass also check NCSI_DEV_RESHUFFLE and an unfinished probe, and
should the abort path queue the failed channel?

[ ... ]

> @@ -1572,16 +1712,57 @@ int ncsi_process_next_channel(struct ncsi_dev_priv *ndp)
>  	struct ncsi_channel *nc;
>  	int old_state;
>  	unsigned long flags;
> +	bool kick = false;
> +
> +	/* Channel selection and active-channel ownership belong to the
> +	 * state machine work item. External callers have already queued
> +	 * the channel; reserve the idle state machine before scheduling
> +	 * the worker so another kick cannot queue a second invocation
> +	 * while the first has not claimed its channel yet.
> +	 */
> +	if (current_work() != &ndp->work) {
> +		spin_lock_irqsave(&ndp->lock, flags);
> +		if (!ndp->busy && !ndp->stopping &&
> +		    ndp->ndev.state == ncsi_dev_state_functional &&
> +		    !list_empty(&ndp->channel_queue)) {
> +			ndp->busy = true;
> +			kick = true;
> +		}
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		if (kick)
> +			schedule_work(&ndp->work);
> +		return 0;
> +	}

[Severity: High]
Can the same channel now be added to ndp->channel_queue twice?

External callers of ncsi_process_next_channel() (net/ncsi/ncsi-manage.c) no
longer dequeue, so a channel stays linked until the worker gets to it. These
callers use list_add_tail_rcu(&nc->link, ...) without checking under ndp->lock
that nc->link is unlinked:

  net/ncsi/ncsi-manage.c: ncsi_kick_channels(), ncsi_channel_monitor(),
                          ncsi_configure_channel() at config_done
  net/ncsi/ncsi-aen.c:    ncsi_aen_handler_lsc(), ncsi_aen_handler_cr()

One example during configuration:

ncsi_aen_handler_lsc()        link down, queues nc
  ncsi_process_next_channel() busy is set, returns with nc still linked
ncsi_kick_channels()          VLAN change, sets nc->reconfigure_needed
ncsi_configure_channel()      config_done, adds nc again

Similarly, a monitor timeout can queue an active channel, and
ncsi_kick_channels() then adds it again because it only tests list_empty()
for channels that are not active.

If nc is already the tail, the second add leaves nc->link.next pointing to
itself. Would this loop in ncsi_reset_dev() then never end, with ndp->lock
held and interrupts off?

	list_for_each_entry_safe(nc, tmp, &ndp->channel_queue, link)
		list_del_init(&nc->link);

[ ... ]

>  	list_del_init(&nc->link);
> +	ndp->active_channel = nc;
> +	ndp->active_package = nc->package;
> +	ndp->busy = true;
>  	spin_unlock_irqrestore(&ndp->lock, flags);

[Severity: Medium]
Should ncsi_process_next_channel() (net/ncsi/ncsi-manage.c) stop the channel
monitor when it claims an active channel here?

ncsi_aen_handler_lsc() (net/ncsi/ncsi-aen.c) stops the monitor when it queues
the channel. If that channel is still being configured in single-channel mode,
the stop is out of date by the time config_done runs:

	ncsi_start_channel_monitor(nc);
	ncsi_process_next_channel(ndp);

The second call can dequeue the same nc and start suspending it with the
monitor still armed.

Can this produce the "Bad NCSI monitor state" message or a stray GLS during
the suspend? And if reconfiguration finishes before the timer fires, does
ncsi_start_channel_monitor() hit this?

	WARN_ON_ONCE(nc->monitor.enabled);

[ ... ]

> @@ -1722,8 +1895,9 @@ int ncsi_vlan_rx_add_vid(struct net_device *dev, __be16 proto, u16 vid)
>  	netdev_dbg(dev, "NCSI: Added new vid %u\n", vid);
>  
>  	found = ncsi_kick_channels(ndp) != 0;
> -
> -	return found ? ncsi_process_next_channel(ndp) : 0;
> +	ret = found ? ncsi_process_next_channel(ndp) : 0;
> +	ncsi_dev_put(ndp);
> +	return ret;
>  }

[Severity: Low]
This is a pre-existing issue, but does ncsi_kick_channels()
(net/ncsi/ncsi-manage.c) still walk RCU lists outside a read-side section
here?

The patch wraps the direct lookups in rcu_read_lock(), but this call comes
after rcu_read_unlock(). NCSI_FOR_EACH_PACKAGE() and NCSI_FOR_EACH_CHANNEL()
expand to list_for_each_entry_rcu() with no lockdep condition.

The same applies to ncsi_reset_dev(), ncsi_choose_active_channel(),
ncsi_report_link(), ncsi_check_hwa(), ncsi_suspend_channel() and
ncsi_stop_dev() when they run in process context.

The objects appear to stay valid, since they are only removed in
ncsi_unregister_dev() after users have drained. Would these walks still
trigger "RCU-list traversed in non-reader section" warnings with
CONFIG_PROVE_RCU_LIST?

[ ... ]

> @@ -1889,6 +2076,16 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
>  
>  	spin_lock_irqsave(&ndp->lock, flags);
>  
> +	if ((ndp->flags & NCSI_DEV_RESETTING) &&
> +	    current_work() != &ndp->work) {
> +		/* Record demand for a newer configuration update while
> +		 * an executing reset may still fail and be cancelled.
> +		 */
> +		ndp->flags |= NCSI_DEV_RESET_PENDING;
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		return 0;
> +	}
> +
>  	if (!(ndp->flags & NCSI_DEV_RESET)) {
>  		/* Haven't been called yet, check states */
>  		switch (nd->state & ncsi_dev_state_major) {

[Severity: Medium]
This isn't a bug introduced by this patch, but can a netlink configuration
change be lost here in ncsi_reset_dev() (net/ncsi/ncsi-manage.c) at the end of
probing?

ncsi_probe_channel() calls ncsi_choose_active_channel() while nd->state is
still a probe state, and selection reads package_whitelist and
channel_whitelist without the writers' locks.

If ncsi_set_interface_nl() (net/ncsi/ncsi-netlink.c) changes a whitelist after
the worker has read it, ncsi_reset_dev() takes this branch:

	case ncsi_dev_state_probe:
		/* Not even probed yet - do nothing */
		spin_unlock_irqrestore(&ndp->lock, flags);
		return 0;

The reset is not recorded, and user space sees success. Is the channel chosen
from the old whitelist then configured until another reset arrives?

[ ... ]

> @@ -1948,24 +2166,99 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
>  	}
>  
>  	if (!active) {
> +		bool kick;
> +		int ret;
> +
>  		/* Done */
>  		spin_lock_irqsave(&ndp->lock, flags);
> -		ndp->flags &= ~NCSI_DEV_RESET;
> +		ndp->flags &= ~(NCSI_DEV_RESET | NCSI_DEV_RESETTING |
> +				NCSI_DEV_RESET_PENDING);
> +		ndp->active_channel = NULL;
> +		ndp->active_package = NULL;
>  		spin_unlock_irqrestore(&ndp->lock, flags);
> -		return ncsi_choose_active_channel(ndp);
> +
> +		ret = ncsi_choose_active_channel(ndp);

[Severity: Medium]
This is a pre-existing issue, but should ncsi_reset_dev()
(net/ncsi/ncsi-manage.c) also clear NCSI_DEV_RESHUFFLE before starting this
fresh selection?

If a link-down AEN sets the flag and a reset is requested before the suspend
completes, the flag survives the reset. Once the reset has configured a
channel, ncsi_process_next_channel() finds the queue empty and consumes it:

	if (ndp->flags & NCSI_DEV_RESHUFFLE) {
		ndp->flags &= ~NCSI_DEV_RESHUFFLE;
		spin_unlock_irqrestore(&ndp->lock, flags);
		return ncsi_choose_active_channel(ndp);
	}

On a single-channel device the only channel is active by then, so nothing is
found and ncsi_report_link(ndp, true) runs. Is link down then reported right
after a successful configuration?

[ ... ]

> diff --git a/net/ncsi/ncsi-netlink.c b/net/ncsi/ncsi-netlink.c
> index 8cc538358f6a3..3c25bbaf3eea5 100644
> --- a/net/ncsi/ncsi-netlink.c
> +++ b/net/ncsi/ncsi-netlink.c

[ ... ]

> @@ -97,46 +93,50 @@ static int ncsi_write_package_info(struct sk_buff *skb,
>  	struct nlattr *pnest, *cnest, *nest;
>  	struct ncsi_package *np;
>  	struct ncsi_channel *nc;
> -	bool found;
> -	int rc;
> +	bool found = false;
> +	int rc = 0;
>  
>  	if (id > ndp->package_num - 1) {
>  		netdev_info(ndp->ndev.dev, "NCSI: No package with id %u\n", id);
>  		return -ENODEV;
>  	}

[Severity: Medium]
This isn't a bug introduced by this patch, but does this check in
ncsi_write_package_info() (net/ncsi/ncsi-netlink.c) assume that package IDs
are contiguous from 0?

package_num is a count, and probing continues past IDs that do not respond.
With packages 0 and 2 present, package_num is 2, so ID 2 is rejected here.

ncsi_pkg_info_all_nl() has a related assumption. It ends the dump at the first
missing ID:

	if (!package) {
		ncsi_dev_put(ndp);
		return 0; /* done */
	}

Does that leave package 2 impossible to query or dump?

[ ... ]

>  			rc = ncsi_write_channel_info(skb, ndp, nc);
>  			if (rc) {
>  				nla_nest_cancel(skb, nest);
>  				nla_nest_cancel(skb, cnest);
>  				nla_nest_cancel(skb, pnest);
> -				return rc;
> +				goto out_unlock;
>  			}

[Severity: Medium]
This is a pre-existing issue, but can ncsi_write_channel_info()
(net/ncsi/ncsi-netlink.c) report a mix of old and new channel data?

The new RCU section keeps the channel object alive. It does not serialize the
channel state, link data, VLAN bitmap, n_vids and vids[] fields, which are
read without nc->lock:

	while ((i = find_next_bit((void *)&ncf->bitmap, ncf->n_vids,
				  i + 1)) < ncf->n_vids) {
		if (ncf->vids[i])

set_one_vid(), clear_one_vid() and ncsi_rsp_handler_svf() change the filter
fields under nc->lock. ncsi_rsp_handler_gc() (net/ncsi/ncsi-rsp.c) replaces
vids and then updates bitmap and n_vids with no lock at all.

NCSI_CMD_PKG_INFO has no privilege flag, so any user can run this reader
concurrently with those updates.

[ ... ]

> @@ -228,7 +237,7 @@ static int ncsi_pkg_info_all_nl(struct sk_buff *skb,
>  	if (!attrs[NCSI_ATTR_IFINDEX])
>  		return -EINVAL;
>  
> -	ndp = ndp_from_ifindex(get_net(sock_net(skb->sk)),
> +	ndp = ndp_from_ifindex(sock_net(skb->sk),
>  			       nla_get_u32(attrs[NCSI_ATTR_IFINDEX]));

[Severity: Low]
The change itself looks correct, but could the network namespace reference
leak fixed here be described in the commit message?

ncsi_pkg_info_all_nl(), ncsi_send_cmd_nl() and four other handlers in
net/ncsi/ncsi-netlink.c passed get_net() into ndp_from_ifindex(), and net/ncsi
has no matching put_net(). All six calls are removed.

The only mention is in the v7 changelog below the --- line, which is not part
of the commit. The Fixes: tag also points at the command packet handler rather
than the netlink code that introduced the leak.

Would a separate patch with its own Fixes: tag be better?

[ ... ]

> @@ -427,7 +450,7 @@ static int ncsi_send_cmd_nl(struct sk_buff *msg, struct genl_info *info)
>  		goto out;
>  	}
>  
> -	ndp = ndp_from_ifindex(get_net(sock_net(msg->sk)),
> +	ndp = ndp_from_ifindex(sock_net(msg->sk),
>  			       nla_get_u32(info->attrs[NCSI_ATTR_IFINDEX]));

[Severity: Low]
This is a pre-existing issue, but could the documentation in
include/uapi/linux/ncsi.h be brought in line with what ncsi_send_cmd_nl()
(net/ncsi/ncsi-netlink.c) requires?

The comment for NCSI_CMD_SEND_CMD lists NCSI_ATTR_IFINDEX,
NCSI_ATTR_PACKAGE_ID and NCSI_ATTR_CHANNEL_ID as required, but the handler
also returns -EINVAL when NCSI_ATTR_DATA is missing.

NCSI_ATTR_DATA is documented as "command payload", while the handler expects a
complete struct ncsi_pkt_hdr followed by the payload:

	if (len < sizeof(struct ncsi_pkt_hdr)) {

> @@ -480,6 +503,8 @@ static int ncsi_send_cmd_nl(struct sk_buff *msg, struct genl_info *info)
>  				      ret);
>  	}
>  out:
> +	if (ndp)
> +		ncsi_dev_put(ndp);
>  	return ret;
>  }

[Severity: Medium]
This isn't a bug introduced by this patch, but does a synchronous failure in
ncsi_send_cmd_nl() (net/ncsi/ncsi-netlink.c) send two NLMSG_ERROR messages for
one request?

The handler sends one through ncsi_send_netlink_err() and then returns the
same errno. netlink_rcv_skb() (net/netlink/af_netlink.c) sends another for it:

	netlink_ack(skb, nlh, err, &extack);

This happens for any error after the ndp lookup, such as an out-of-range
package ID or a transmit failure. Could user space take the second message as
the reply to a later request?

> @@ -552,8 +577,8 @@ int ncsi_send_netlink_timeout(struct ncsi_request *nr,
>  		nla_put_u32(skb, NCSI_ATTR_PACKAGE_ID, np->id);
>  	else
>  		nla_put_u32(skb, NCSI_ATTR_PACKAGE_ID,
> -			    NCSI_PACKAGE_INDEX((((struct ncsi_pkt_hdr *)
> -						 nr->cmd->data)->channel)));
> +			    NCSI_PACKAGE_INDEX(((struct ncsi_pkt_hdr *)
> +						skb_network_header(nr->cmd))->channel));

[Severity: Medium]
This is a pre-existing issue, but are undiscovered packages handled
consistently for NCSI_CMD_SEND_CMD?

ncsi_send_cmd_nl() (net/ncsi/ncsi-netlink.c) accepts any package ID below
NCSI_MAX_PACKAGE, and ncsi_send_netlink_timeout() builds a reply with this
fallback ID when np is NULL.

If such a package does respond, ncsi_rsp_handler_netlink()
(net/ncsi/ncsi-rsp.c) does this instead:

	if (!np)
		return -ENODEV;

ncsi_process_rsp() only logs that error and drops the request. Does the
requester then receive neither data nor an error?

[ ... ]

> diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
> index 84cc8ac0ca2f8..5f9cd1d068320 100644
> --- a/net/ncsi/ncsi-rsp.c
> +++ b/net/ncsi/ncsi-rsp.c

[ ... ]

> +	hdr = (struct ncsi_pkt_hdr *)skb_network_header(nr->rsp);
> +	nrh = ncsi_find_rsp_handler(hdr->type);
>  	if (!nrh) {

[ ... ]

>  	/* Validate the packet */
> -	spin_unlock_irqrestore(&ndp->lock, flags);
>  	payload = nrh->payload;
>  	if (payload < 0)
>  		payload = ntohs(hdr->length);

[Severity: High]
This isn't a bug introduced by this patch, but can ncsi_process_rsp()
(net/ncsi/ncsi-rsp.c) read past the end of the received frame?

For handlers registered with payload -1 (OEM, GP, PLDM, GMCMA), the expected
length is taken from the packet. ncsi_validate_rsp_pkt() then compares it with
the same field, so that check always passes. The value is used to find the
checksum:

	pchecksum = (__be32 *)((void *)(h + 1) + ALIGN(payload, 4) - 4);
	if (ntohl(*pchecksum) == 0)
		return 0;

	checksum = ncsi_calculate_checksum((unsigned char *)h,
					   sizeof(*h) + payload - 4);

A short frame with a large length field and an outstanding request ID could
make this read up to about 64 KB beyond the data. There is no pskb_may_pull()
or receive-side skb->len check anywhere in net/ncsi.

Fixed-size types have the same gap for truncated frames.
ncsi_rsp_handler_gmcma() also walks rsp->address_count entries without
checking them against the skb length.

> @@ -1266,8 +1237,195 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
>  	}
>  
>  out:
> -	ncsi_free_request(nr);
> +	ncsi_put_request(nr);
>  	return ret;
> +}

[Severity: Critical]
This is a pre-existing issue, but can a CIS response dispatched from
ncsi_process_rsp() (net/ncsi/ncsi-rsp.c) dereference a NULL package?

ncsi_rsp_handler_cis() only tests nc before adding a channel:

	ncsi_find_package_and_channel(ndp, rsp->rsp.common.channel, &np, &nc);
	if (!nc) {
		if (ndp->flags & NCSI_DEV_PROBED)
			return -ENXIO;

		id = NCSI_CHANNEL_INDEX(rsp->rsp.common.channel);
		nc = ncsi_add_channel(np, id);
	}

If the response names an unregistered package before NCSI_DEV_PROBED is set,
np is NULL too. ncsi_add_channel() (net/ncsi/ncsi-manage.c) then runs
spin_lock_irqsave(&np->lock, flags) in softirq context.

The response type and channel are never compared with nr->cmd. A CIS frame
that matches one of the eight Deselect Package requests sent at the start of
probing would be enough.

[Severity: Critical]
This isn't a bug introduced by this patch, but can ncsi_rsp_handler_gp()
(net/ncsi/ncsi-rsp.c) write past ncmf->addrs[] and ncvf->vids[]?

Both loops are bounded only by 8-bit counts from the received packet:

	for (i = 0; i < rsp->mac_cnt; i++, pdata += 6) {
		assign_bit(i, bitmap, enable & (0x1 << i));

		memcpy(&ncmf->addrs[i * ETH_ALEN], pdata, ETH_ALEN);
	}
	...
	for (i = 0; i < rsp->vlan_cnt; i++, pdata += 2) {
		assign_bit(i, bitmap, enable & (0x1 << i));

		ncvf->vids[i] = ntohs(*(__be16 *)pdata);
	}

The arrays were sized from an earlier Get Capabilities response, and the
bitmaps are 64 bits wide. Larger counts here would write packet data beyond
the allocations, and i >= 64 would write beyond the bitmap.

If no Get Capabilities response has been processed, both pointers are NULL.

The handler is chosen from the received type and not checked against nr->cmd,
so any outstanding request ID is sufficient, including the one used by the
periodic GLS monitor.

Should the counts be bounded by n_uc + n_mc + n_mixed, n_vids and the bitmap
width?

[Severity: Critical]
This is a pre-existing issue, but should ncsi_rsp_handler_gc()
(net/ncsi/ncsi-rsp.c) limit the filter counts to the 64 bits of the bitmaps?

It stores the packet's count directly:

	nc->vlan_filter.bitmap = U64_MAX;
	nc->vlan_filter.n_vids = rsp->vlan_cnt;

With vlan_cnt above 64, clear_one_vid() (net/ncsi/ncsi-manage.c) searches past
the u64 bitmap. On 64-bit, the vids pointer directly follows it:

	index = find_first_bit(bitmap, ncf->n_vids);
	...
	clear_bit(index, bitmap);
	ncf->vids[index] = 0;

Once the 64 real bits are clear, can this clear a bit in the vids pointer and
then write through the altered pointer? Normal channel configuration repeats
clear_one_vid() until no bit is found.

set_one_vid(), ncsi_rsp_handler_svf() and ncsi_rsp_handler_sma() have the same
exposure. The MAC table can have up to 765 entries.

The handler also swaps vids before updating n_vids, without a lock. Could
ncsi_write_channel_info() (net/ncsi/ncsi-netlink.c) then pair an old, larger
count with a new, smaller array and return heap data to an unprivileged
NCSI_CMD_PKG_INFO caller?

[Severity: Medium]
This isn't a bug introduced by this patch, but does ncsi_rsp_handler_gc()
(net/ncsi/ncsi-rsp.c) leak the old filter arrays on a repeated Get
Capabilities response?

	nc->mac_filter.addrs = kzalloc(size, GFP_ATOMIC);
	...
	nc->vlan_filter.vids = kzalloc_objs(*nc->vlan_filter.vids,
					    rsp->vlan_cnt, GFP_ATOMIC);

Both pointers are overwritten without freeing the previous arrays. The only
frees are in ncsi_free_channel_rcu() (net/ncsi/ncsi-manage.c), which sees just
the last pointers.

A new probe after an aborted one reuses the existing channel, and Get
Capabilities can also be sent through NCSI_CMD_SEND_CMD.

[ ... ]

> +static void ncsi_rx_tasklet(struct tasklet_struct *t)
> +{
> +	struct ncsi_dev_priv *ndp = from_tasklet(ndp, t, rx_tasklet);
> +
> +	rcu_read_lock();
> +	ncsi_rx_drain(ndp);
> +	rcu_read_unlock();
> +}

[Severity: High]
Is skb->dev still valid when ncsi_rx_tasklet() (net/ncsi/ncsi-rsp.c) processes
a queued response?

ncsi_rcv_rsp() puts the skb on ndp->rx_events without holding a reference on
skb->dev. The rcu_read_lock() here is a new read-side section, so it doesn't
protect a device pointer that was stored during the receive path's section.

If the response arrived on a VLAN device above the NCSI port,
vlan_do_receive() (net/8021q/vlan_core.c) has already set:

	skb->dev = vlan_dev;

The NCSI handler still runs because delivery uses orig_dev. If the response
arrives while the command is being transmitted, and the VLAN device is deleted
before the tasklet runs, ncsi_send_netlink_rsp() (net/ncsi/ncsi-netlink.c)
does:

	net = dev_net(nr->rsp->dev);

Can that be a use-after-free of the VLAN net_device? Responses used to be
processed synchronously inside the receive RCU section.

[ ... ]

> +int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
> +		 struct packet_type *pt, struct net_device *orig_dev)
> +{

[ ... ]

> +	skb = skb_share_check(skb, GFP_ATOMIC);
> +	if (!skb)
> +		return -ENOMEM;

[ ... ]

> +		if (skb_queue_len(&ndp->rx_events) >= NCSI_RX_EVENTS_MAX) {
> +			spin_unlock_irqrestore(&ndp->lock, flags);
> +			ret = -ENOBUFS;
> +			goto err_free_skb;
> +		}

[Severity: Medium]
Can unrelated command responses now be delayed or dropped because they
share ndp->rx_events with AENs?

ncsi_rx_drain() (net/ncsi/ncsi-rsp.c) stops at the first response whose
request still has nr->xmit set. Everything queued behind it, including
responses to other requests, waits until dev_queue_xmit() returns in
ncsi_xmit_cmd() and the tasklet runs. The single rx_draining flag has a
similar effect while ncsi_aen_handler() is running, since that can wait
in timer_delete_sync() or transmit through ncsi_update_tx_channel().

If AENs fill the queue to NCSI_RX_EVENTS_MAX in the meantime,
ncsi_rcv_rsp() drops a valid response with -ENOBUFS before it reaches
timer_delete(). The request then sits until the 1 second timer expires,
and the state machine or the netlink caller sees a timeout although the
controller did answer. AENs are queued before they are validated, so a
peer flooding them on a shared NCSI port could trigger this as well.

Before this patch, ncsi_rcv_rsp() handled responses and AENs directly,
with no shared queue or limit.

Keeping AENs ordered behind a stashed response looks intentional, but do
responses to other requests have to wait too? And could the limit apply
to AENs only? The nr->rsp check already allows at most one queued
response per request slot.

[Severity: Low]
Should these new failure paths in ncsi_rcv_rsp() (net/ncsi/ncsi-rsp.c) return
NET_RX_DROP?

This function is the packet_type handler, and __netif_receive_skb_one_core()
(net/core/dev.c) passes its return value on unchanged. The documented values
are NET_RX_SUCCESS and NET_RX_DROP.

A failed skb_share_check() now returns -ENOMEM, and a full rx_events queue
returns -ENOBUFS. Older error paths here already returned errno values, and no
functional effect was found in the tree.

[ ... ]

> +	/* Associate with the request */
> +	spin_lock_irqsave(&ndp->lock, flags);
> +	nr = &ndp->requests[hdr->id];
> +	if (!refcount_read(&nr->refs)) {
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		ret = -ENODEV;
> +		goto err_free_skb;
> +	}

[Severity: Medium]
This is a pre-existing issue, but should ncsi_rcv_rsp() (net/ncsi/ncsi-rsp.c)
also compare the response type, package and channel with nr->cmd?

Only the 8-bit request ID is used to find the request, and
ncsi_alloc_request() reuses IDs cyclically. ncsi_validate_rsp_pkt() checks the
packet's own header and checksum, not its relation to the command.

A delayed response from an earlier use of the same ID could then complete a
different command, and the genuine response would be discarded. For example, a
stale Deselect Package response would make ncsi_rsp_handler_dp() mark every
channel in that package inactive.

In the new early-response path, would a stale response also be stashed in
nr->rsp as the genuine one, so that the timer is never armed?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228075306.2010545-1-xuyuqiabc%40gmail.com
