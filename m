Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436256;
	b=SpZ8adXwYi1+LvQdTIWRlzWZSR+RgU4T/dGBRHOl1uSweCOkr3mZl00j+zMn9BeFUgBG
	 sqXXWWeKN/0RGb0Y6ZuSYKRdfQe4WfbLhSqrLOSn039GFv9tyB983yof+/tbKNvBUltdQ
	 VnvuM8kRDkD2AQrL71KndfRvGI8FUdSf77LcECZTFwRvNBO596AH36lJWlaiSbcvYCAy7
	 iCwRioejljUzALg0igSjlEGJGu3Qtw7tApr30ZqSI2j672G6azPfUfszXVWYhZtCJHIsV
	 KSrKnXbqhQCOwRqMeTCuG8zYxr6cDB+H1u/xTKl0IlRXVkju9wBqqO+MsLRb8K+LUQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436256;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EipmErTo6w6UchLDZK1cXXsOG48OmA0bTKs/vcJnEL4=;
	b=WfiPC+V71xWa3q4nGBnUAzABQidTM+t4R6v4vxF7awzO+eJNOMmPmzEB9Gpqz4kaElyD
	 FdPoudn1se1KuBZPYkgeL+wt0spgGzlECz5EygtIDSqSpgqSWYEv/cK7A4s1q9FvXruyh
	 FH6gcE+6C4v0OiKpZcJS+jvGl4mnnrFaHCSKFYUH2F45O+1RlIBABSD+t7oRx/8t11vJT
	 RAi8uij137tGaTyQWgaRN94RyHO6hG5ZcE9zOp1bmmkJ8B6PhWhW4IwK3uPtKhIdxxZR3
	 6U6KqFJzG6gYR7fIv8UcAcbKEtLt8+N+rfY8MZ8lQfN5NFkE12aoSJ4pierX73MQvNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDbdWmdQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C332606A69F;
	Mon, 28 Dec 2026 05:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDbdWmdQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD3CC1F00AEA;
	Mon, 28 Dec 2026 05:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798436255;
	bh=EipmErTo6w6UchLDZK1cXXsOG48OmA0bTKs/vcJnEL4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BDbdWmdQFHTCNlcCjPszE+30fjsNLk1NtNW1ix0PgWo2GnVV+A9ucqfs6ja6te+ZS
	 9unJwYa5ttUxSMehop3DMPWmL5ayqKbgfklnkPTynxXFH0dX0Rw2Qmmh0JR3r1bbeJ
	 +hM1GMftbBXThlKsOV+ybqD3mvoBmZLoOaiscBRaTzq92MqkgbShawpmU3JFJvm4Ze
	 oEGJtxdhpqkE5HSaZKsLko6mVsQKoOKHEQZFK8s8pYJmSitynidWRdxravTeM2ompv
	 eE7VQZodBBpxFhrLvQxbKQ5YlAu4hfn3nN451YWQ6dUfB0YgsVO/B8kuHnnOoZ9Ic5
	 V3QmPkm7Yv9xw==
Subject: Re: [PATCH net v6] net/ncsi: keep the request alive through transmit
From: netdev-bot+sashiko@kernel.org
To: xuyuqiabc@gmail.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gwshan@linux.vnet.ibm.com,
 joel@jms.id.au, lvsr1@lenovo.com, xuyq21@lenovo.com, stable@vger.kernel.org
Date: Mon, 28 Dec 2026 05:37:34 +0000
Message-ID: <179843625444.179043.8969313209483707129@kernel.org>
In-Reply-To: <20261225053559.971389-1-xuyuqiabc@gmail.com>
References: <20261225053559.971389-1-xuyuqiabc@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 (1) · High: 6 (4) · Medium: 1 (8) · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ncsi_unregister_dev() in net/ncsi/ncsi-manage.c removes all
  packages and channels (line 2025) before it calls…
- [High] ncsi_unregister_dev() does not wait for senders inside the RCU
  read-side section of ncsi_xmit_cmd() before it kills the tasklet,…
- [High] ncsi_rcv_rsp() in net/ncsi/ncsi-rsp.c now links the received skb
  onto ndp->rx_events through skb->next/prev and may leave it there…
- [High] The new RCU read lock in ncsi_xmit_cmd() (net/ncsi/ncsi-
  cmd.c:404) starts only just before dev_queue_xmit().
- [High] ncsi_remove_channel() in net/ncsi/ncsi-manage.c unlinks only
  nc->node before passing the channel to call_rcu().
- [High] The new ndp->rx_events queue has no length limit.
- [Medium] ncsi_flush_rx_events() in net/ncsi/ncsi-manage.c assumes that
  every queued response owns a request reference.
- [Low] Two new comments misdescribe who processes RX events.
- [Low] The patch adds a new tasklet (ndp->rx_tasklet), set up in
  ncsi_rx_init() in net/ncsi/ncsi-rsp.c, although…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_gp() in net/ncsi/ncsi-rsp.c uses mac_cnt and vlan_cnt…
- [High] This problem wasn't introduced by this patch, but the netlink
  handlers in net/ncsi/ncsi-netlink.c walk ndp->packages and…
- [High] This problem wasn't introduced by this patch, but
  ftgmac100_remove() in drivers/net/ethernet/faraday/ftgmac100.c calls…
- [High] This problem wasn't introduced by this patch, but the NCSI
  receive path never compares the claimed payload length with skb->len.
- [High] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_cis() in net/ncsi/ncsi-rsp.c passes a NULL package to…
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_send_netlink_timeout() in net/ncsi/ncsi-netlink.c reports the…
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_xmit_cmd() in net/ncsi/ncsi-cmd.c treats every nonnegative…
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_rcv_rsp() in net/ncsi/ncsi-rsp.c matches responses to commands by…
- [Medium] This problem wasn't introduced by this patch, but a response
  that fails validation still completes its request.
- [Medium] This problem wasn't introduced by this patch, but outstanding
  event-driven requests from an aborted or stopped probe can decrement…
- [Medium] This problem wasn't introduced by this patch, but a netlink-
  driven command sent to an undiscovered package can complete without…
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_unregister_dev() in net/ncsi/ncsi-manage.c frees ndp without…
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_gc() in net/ncsi/ncsi-rsp.c overwrites…
- [Low] This problem wasn't introduced by this patch, but the comment on
  ncsi_dev_priv.request_id in net/ncsi/internal.h says "Last used…

--

net/ncsi: keep the request alive through transmit

This patch keeps a reference to the NCSI request across dev_queue_xmit() and
arms the response timer only after a nonnegative transmit result. Responses
and AENs are queued on a new ordered rx_events list, drained from RX context
or a new tasklet. Packages, channels and ndp are now released after an RCU
grace period, and ncsi_unregister_dev() is reworked to match.

Link: https://lore.kernel.org/r/20261223021806.1409057-1-xuyuqiabc@gmail.com/

> diff --git a/net/ncsi/internal.h b/net/ncsi/internal.h
> index 2c9d1f22c16a9..35cbaa6d1fb15 100644
> --- a/net/ncsi/internal.h
> +++ b/net/ncsi/internal.h

[ ... ]

> @@ -339,6 +346,9 @@ struct ncsi_dev_priv {
>  	struct list_head    channel_queue;   /* Config queue of channels   */
>  	struct work_struct  work;            /* For channel management     */
>  	struct packet_type  ptype;           /* NCSI packet Rx handler     */
> +	struct sk_buff_head rx_events;       /* Ordered RX events          */
> +	bool                rx_draining;     /* The queue is being drained */
> +	struct tasklet_struct rx_tasklet;    /* Drains RX events           */

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but could the
comment on the nearby request_id field of struct ncsi_dev_priv in
net/ncsi/internal.h be corrected?

	unsigned int        request_id;      /* Last used request ID       */

ncsi_alloc_request() stores the next search position, not the last used ID:

	ndp->request_id = i + 1;

After ID 255 is allocated the field holds 256, which is not a valid request
ID.

[ ... ]

> diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
> index b3ff37a181d73..d00e6f967f96b 100644
> --- a/net/ncsi/ncsi-cmd.c
> +++ b/net/ncsi/ncsi-cmd.c

[ ... ]

> @@ -389,20 +393,45 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
>  	else
>  		eth_broadcast_addr(eh->h_source);
>  
> -	/* Start the timer for the request that might not have
> -	 * corresponding response. Given NCSI is an internal
> -	 * connection a 1 second delay should be sufficient.
> +	/* Hold the RCU read lock across the transmit so device removal
> +	 * waits for an in-flight sender. Response and AEN processing is
> +	 * queued to the rx tasklet, which takes its own RCU read lock
> +	 * for the package and channel lookups while packages and
> +	 * channels are released after an RCU grace period. Arm the
> +	 * response timer only after dev_queue_xmit() returns a
> +	 * nonnegative result and no early response was queued.
>  	 */

[Severity: Low]
Is this comment in ncsi_xmit_cmd() (net/ncsi/ncsi-cmd.c) accurate about where
RX events are processed?

It says response and AEN processing is queued to the rx tasklet, but every
accept path in ncsi_rcv_rsp() calls ncsi_rx_drain(ndp) directly in RX
context. The tasklet is only scheduled from ncsi_xmit_cmd().

A second new comment, in ncsi_rcv_rsp() (net/ncsi/ncsi-rsp.c), has a related
problem:

	/* While the transmit result is unknown, keep one early
	 * response for the sender to process after a successful send.
	 */

The sender never processes that response. It only schedules the tasklet, and
the commit message says handlers never run on the sender stack.

> -	nr->enabled = true;
> -	mod_timer(&nr->timer, jiffies + 1 * HZ);
> +	rcu_read_lock();
> +	skb = skb_get(nr->cmd);

[Severity: High]
Does this rcu_read_lock() in ncsi_xmit_cmd() (net/ncsi/ncsi-cmd.c) start too
late to protect ndp for netlink senders?

ndp_from_ifindex() returns ndp with no reference and no RCU read lock held,
and ndp is used both before and after this section:

ncsi_send_cmd_nl()
  ndp_from_ifindex()             returns a bare ndp pointer
  ncsi_xmit_cmd()
    ncsi_alloc_command()
      ncsi_alloc_request()       takes ndp->lock, writes ndp->requests[]
    rcu_read_lock()
    dev_queue_xmit()
    rcu_read_unlock()
  netdev_err(ndp->ndev.dev, ...) on the error path

If ncsi_unregister_dev() runs before rcu_read_lock() is reached, or after
rcu_read_unlock() on a failed send, nothing holds back the grace period for
kfree_rcu(ndp, rcu). Can the sender then use ndp after it is freed?

genl_lock doesn't exclude this, since ncsi_unregister_dev() doesn't take it.

The unprotected lookup is older than this patch, but the commit message says
device removal waits for an in-flight sender. Should the protection cover ndp
from the lookup through its last use, or should ndp have a real reference
count?

> +	spin_lock_irqsave(&ndp->lock, flags);
> +	nr->xmit = true;
> +	spin_unlock_irqrestore(&ndp->lock, flags);
> +
> +	ret = dev_queue_xmit(skb);
>  
> -	/* Send NCSI packet */
> -	skb_get(nr->cmd);
> -	ret = dev_queue_xmit(nr->cmd);
> +	spin_lock_irqsave(&ndp->lock, flags);
> +	nr->xmit = false;
>  	if (ret < 0) {

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but should
ncsi_xmit_cmd() (net/ncsi/ncsi-cmd.c) also handle positive drop codes from
dev_queue_xmit()?

NET_XMIT_DROP is 0x01, so it passes the ret < 0 test although the frame was
discarded. __dev_xmit_skb() returns it, for example, when the deferred-list
burst limit is exceeded:

	kfree_skb_reason(skb, SKB_DROP_REASON_QDISC_BURST_DROP);
	return NET_XMIT_DROP;

The function then arms the timer, or hands a stashed response to the tasklet,
and returns 0. On timeout the configuration state machine advances as if the
step had completed.

Would normalizing the result with net_xmit_eval() work here?

[ ... ]

> diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
> index 2c228e7c05f88..691bab2a29fe2 100644
> --- a/net/ncsi/ncsi-manage.c
> +++ b/net/ncsi/ncsi-manage.c

[ ... ]

> @@ -249,21 +258,17 @@ static void ncsi_remove_channel(struct ncsi_channel *nc)

[ ... ]

> -	/* Remove and free channel */
> +	/* Remove and free channel after an RCU grace period */
>  	spin_lock_irqsave(&np->lock, flags);
>  	list_del_rcu(&nc->node);
>  	np->channel_num--;
>  	spin_unlock_irqrestore(&np->lock, flags);
>  
> -	kfree(nc);
> +	call_rcu(&nc->rcu, ncsi_free_channel_rcu);

[Severity: High]
Can the channel still be reachable through ndp->channel_queue when
ncsi_remove_channel() (net/ncsi/ncsi-manage.c) passes it to call_rcu()?

Only nc->node is unlinked here. If the channel was queued for configuration,
nc->link stays on ndp->channel_queue, and ncsi_unregister_dev() has already
disabled the work that would drain that queue.

With several channels configured, channel A can be freed while A->link is
still queued. The monitor timer of channel B, which has not been stopped yet,
can then expire and run:

	list_add_tail_rcu(&nc->link, &ndp->channel_queue);
	spin_unlock_irqrestore(&ndp->lock, flags);
	ncsi_process_next_channel(ndp);

The list_add_tail_rcu() writes to the list node in A, and
ncsi_process_next_channel() can fetch A from the queue. An AEN handled by the
still active rx_tasklet reaches the same code.

The missing unlink is older than this patch, but a grace period doesn't help
while the object is still on a list. Should all producers be stopped and
nc->link removed before call_rcu()?

>  }
>  
>  struct ncsi_package *ncsi_find_package(struct ncsi_dev_priv *ndp,
> @@ -320,13 +325,13 @@ void ncsi_remove_package(struct ncsi_package *np)

[ ... ]

> -	/* Remove and free package */
> +	/* Remove and free package after an RCU grace period */
>  	spin_lock_irqsave(&ndp->lock, flags);
>  	list_del_rcu(&np->node);
>  	ndp->package_num--;
>  	spin_unlock_irqrestore(&ndp->lock, flags);
>  
> -	kfree(np);
> +	kfree_rcu(np, rcu);

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but do the
netlink handlers in net/ncsi/ncsi-netlink.c also need rcu_read_lock() for the
deferred frees in ncsi_remove_package() and ncsi_remove_channel() to protect
them?

These functions walk ndp->packages or np->channels without the RCU read lock
or the list locks:

	ncsi_write_package_info()
	ncsi_pkg_info_all_nl()
	ncsi_set_interface_nl()
	ncsi_clear_interface_nl()
	ncsi_set_channel_mask_nl()

For NCSI_CMD_PKG_INFO, ncsi_pkg_info_nl() can also sleep in
genlmsg_new(GFP_KERNEL) between the ndp lookup and the walk.

If ncsi_unregister_dev() runs concurrently, can ncsi_write_package_info()
copy fw_name, version fields and vlan_filter.vids from freed memory into the
netlink reply? ncsi_set_interface_nl() and ncsi_clear_interface_nl() also
write to the package.

[ ... ]

> @@ -387,28 +394,28 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,

[ ... ]

>  	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
> +	if (driven && cmd && !--ndp->pending_req_num)
> +		wake = true;
>  	spin_unlock_irqrestore(&ndp->lock, flags);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can this
decrement in ncsi_put_request() (net/ncsi/ncsi-manage.c) be applied to a
different batch of requests than the one nr belongs to?

ncsi_probe_channel() assigns the counter without ndp->lock and without
draining earlier requests:

	ndp->pending_req_num = 8;

If a later ncsi_xmit_cmd() in that deselect loop fails, the error path
reports the link and sets the state to functional while earlier requests are
still outstanding. ncsi_start_dev() can then start a new probe, because
NCSI_DEV_PROBED is still clear.

Completions from the first batch would then decrement the count of the new
one. Can the new probe advance early, or the counter underflow?

[ ... ]

> @@ -435,33 +442,20 @@ static void ncsi_request_timeout(struct timer_list *t)

[ ... ]

> +		rcu_read_lock();
> +		cmd = (struct ncsi_cmd_pkt *)skb_network_header(nr->cmd);
> +		ncsi_find_package_and_channel(ndp, cmd->cmd.common.channel,
> +					      &np, &nc);
> +		ncsi_send_netlink_timeout(nr, np, nc);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but does
ncsi_send_netlink_timeout() (net/ncsi/ncsi-netlink.c) report the wrong
package ID when ncsi_request_timeout() passes np == NULL?

The fallback parses nr->cmd->data as an NCSI header:

	nla_put_u32(skb, NCSI_ATTR_PACKAGE_ID,
		    NCSI_PACKAGE_INDEX((((struct ncsi_pkt_hdr *)
					 nr->cmd->data)->channel)));

By then ncsi_xmit_cmd() has pushed the Ethernet header, so the channel byte
is h_dest[5], which is 0xff. User space is told package 7 whenever a
netlink-driven command to an undiscovered package times out.

Should the fallback use skb_network_header(nr->cmd), as the caller does?

> +		rcu_read_unlock();
>  	}

[ ... ]

> @@ -1966,6 +1961,52 @@ int ncsi_reset_dev(struct ncsi_dev *nd)
>  	return 0;
>  }
>  

[ ... ]

> +static void ncsi_flush_rx_events(struct ncsi_dev_priv *ndp)
> +{

[ ... ]

> +		nr = &ndp->requests[hdr->id];
> +		if (nr->rsp != skb) {
> +			WARN_ON_ONCE(1);
> +			consume_skb(skb);
> +			continue;
> +		}
> +
> +		/* The queued response owns one request reference; its
> +		 * final put releases the response skb.
> +		 */
> +		ncsi_put_request(nr);

[Severity: Medium]
Does the queued response always own a request reference when
ncsi_flush_rx_events() (net/ncsi/ncsi-manage.c) reaches this put?

While nr->xmit is set, ncsi_rcv_rsp() stashes the response without taking a
reference:

	if (nr->xmit) {
		nr->rsp = skb;
		__skb_queue_tail(&ndp->rx_events, skb);

Ownership only moves to the queued response in ncsi_xmit_cmd(), after
dev_queue_xmit() returns. Until then the single reference belongs to the
sender.

If the flush runs while a sender is still inside dev_queue_xmit(), this put
takes refs from 1 to 0 and clears nr->cmd and nr->rsp. The sender then calls
refcount_inc(), or ncsi_put_request() on error, with refs already 0.

ncsi_rx_drain() checks nr->xmit for this case. Should senders be waited for
before the flush, so that no entry can still be in that state?

> +	}
> +}
> +
>  void ncsi_unregister_dev(struct ncsi_dev *nd)
>  {
>  	struct ncsi_dev_priv *ndp = TO_NCSI_DEV_PRIV(nd);
> @@ -1974,15 +2015,20 @@ void ncsi_unregister_dev(struct ncsi_dev *nd)
>  
>  	dev_remove_pack(&ndp->ptype);
>  
> -	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
> -		ncsi_remove_package(np);
> -
>  	spin_lock_irqsave(&ncsi_dev_lock, flags);
>  	list_del_rcu(&ndp->node);
>  	spin_unlock_irqrestore(&ncsi_dev_lock, flags);
>  
>  	disable_work_sync(&ndp->work);
>  
> -	kfree(ndp);
> +	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
> +		ncsi_remove_package(np);

[Severity: High]
Can rx_tasklet still run response and AEN handlers while this loop in
ncsi_unregister_dev() (net/ncsi/ncsi-manage.c) removes packages and channels?

The commit message says:

    Disable the workqueue and RX tasklet before unlinking packages in
    ncsi_unregister_dev()

but tasklet_kill() comes after the loop. Neither dev_remove_pack() nor
disable_work_sync() waits for a tasklet that ncsi_xmit_cmd() has already
scheduled.

If a stashed Clear Initial State response is pending during probe, before
NCSI_DEV_PROBED is set:

ncsi_unregister_dev()
  ncsi_remove_package()          unlinks the package

ncsi_rx_tasklet()
  ncsi_rx_drain()
    ncsi_process_rsp()
      ncsi_rsp_handler_cis()     lookup gives np == NULL, nc == NULL
        ncsi_add_channel(np, id)
          spin_lock_irqsave(&np->lock, flags)

Would that be a NULL pointer dereference in softirq context? A stashed Select
Package response could also reach ncsi_add_package() after the loop has
finished, leaving a package that teardown never frees.

Moving tasklet_kill() up may not be enough by itself. Channel monitor timers
are only stopped inside ncsi_remove_channel(), and until then they can
reschedule the tasklet through ncsi_xmit_cmd().

> +
> +	tasklet_kill(&ndp->rx_tasklet);
> +
> +	ncsi_shutdown_requests(ndp);
> +	ncsi_flush_rx_events(ndp);

[Severity: High]
What makes ncsi_unregister_dev() (net/ncsi/ncsi-manage.c) wait for an
in-flight sender before this teardown?

The commit message and the comment in ncsi_xmit_cmd() both say device removal
waits for the sender. The only synchronous grace period is synchronize_net()
in dev_remove_pack(), which runs before ndp leaves ncsi_dev_list. A sender
entering its RCU section after that only delays the final kfree_rcu().

disable_work_sync() covers the workqueue sender, but not one coming from
ncsi_send_cmd_nl():

CPU0
ncsi_send_cmd_nl()
  ncsi_xmit_cmd()
    rcu_read_lock()
    dev_queue_xmit()

CPU1
ncsi_unregister_dev()
  tasklet_kill()
  ncsi_shutdown_requests()
  ncsi_flush_rx_events()
  kfree_rcu(ndp, rcu)

CPU0
    dev_queue_xmit() returns < 0
    ncsi_rx_schedule(ndp)
    rcu_read_unlock()

Can ndp then be freed with its embedded tasklet_struct still queued, giving a
use-after-free in tasklet_action_common()?

On the success path, the sender runs:

	refcount_inc(&nr->refs);
	mod_timer(&nr->timer, jiffies + HZ);

After timer_shutdown_sync(), __mod_timer() silently discards the request
because timer->function is NULL. Does that leak the extra reference and the
command skb?

Would it work to block new senders and call synchronize_rcu() after
list_del_rcu(&ndp->node), before the tasklet and timers are torn down?

> +
> +	kfree_rcu(ndp, rcu);

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but can
ftgmac100_remove() (drivers/net/ethernet/faraday/ftgmac100.c) use ndp after
ncsi_unregister_dev() releases it here?

	if (priv->ndev)
		ncsi_unregister_dev(priv->ndev);
	unregister_netdev(netdev);

priv->ndev is not cleared. If the interface is up, unregister_netdev() calls
ftgmac100_stop(), which only tests priv->use_ncsi:

	if (priv->use_ncsi)
		ncsi_stop_dev(priv->ndev);

ncsi_stop_dev() then walks ndp->packages, and ncsi_report_link() writes to nd
and calls nd->handler. With kfree_rcu() the result depends on whether the
grace period has already ended.

Would calling ncsi_unregister_dev() after unregister_netdev() avoid this?

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but does
ncsi_unregister_dev() (net/ncsi/ncsi-manage.c) leak the struct vlan_vid
entries on ndp->vlan_vids?

ncsi_vlan_rx_add_vid() allocates and links them, and only
ncsi_vlan_rx_kill_vid() frees them. ftgmac100_remove() calls
ncsi_unregister_dev() before unregister_netdev(), so by the time the VLANs
are removed, ncsi_find_dev() no longer finds the device and
ncsi_vlan_rx_kill_vid() returns 0 without freeing anything.

This needs VLANs configured on the interface when the driver is removed or
unbound.

>  }
>  EXPORT_SYMBOL_GPL(ncsi_unregister_dev);
> diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
> index 84cc8ac0ca2f8..f00e164d7cc2e 100644
> --- a/net/ncsi/ncsi-rsp.c
> +++ b/net/ncsi/ncsi-rsp.c
> @@ -1165,67 +1165,38 @@ static struct ncsi_rsp_handler {

[ ... ]

> +static int ncsi_process_rsp(struct ncsi_request *nr)
> +{

[ ... ]

>  	/* Validate the packet */
> -	spin_unlock_irqrestore(&ndp->lock, flags);
>  	payload = nrh->payload;
>  	if (payload < 0)
>  		payload = ntohs(hdr->length);

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but should
ncsi_process_rsp() (net/ncsi/ncsi-rsp.c) compare this payload length with
skb->len?

For response types with payload == -1 (GP, OEM, PLDM, QPNPR, SNPR and GMCMA)
the length comes from the packet, so the length check in
ncsi_validate_rsp_pkt() compares the field with itself. The function then
does:

	pchecksum = (__be32 *)((void *)(h + 1) + ALIGN(payload, 4) - 4);
	if (ntohl(*pchecksum) == 0)
		return 0;

	checksum = ncsi_calculate_checksum((unsigned char *)h,
					   sizeof(*h) + payload - 4);

With a live request ID, zero code and reason, and length = 0xffff, can this
read up to about 64 KB past the packet? Nothing on this path calls
pskb_may_pull() or checks skb->len.

ncsi_validate_aen_pkt() in net/ncsi/ncsi-aen.c has the same missing check,
bounded there by the fixed AEN payload sizes.

> @@ -1266,8 +1237,158 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
>  	}
>  
>  out:
> -	ncsi_free_request(nr);
> +	ncsi_put_request(nr);
>  	return ret;

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but should a
response that fails validation in ncsi_process_rsp() (net/ncsi/ncsi-rsp.c)
complete the request?

ncsi_rcv_rsp() claims the request before the packet is validated. When
ncsi_validate_rsp_pkt() then returns -EINVAL for a bad revision, length or
checksum, the code jumps to out and drops the reference.

That put decrements pending_req_num and can schedule ndp->work, so a probe or
configuration step advances without a valid acknowledgement. A later valid
response for the same request is rejected.

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can a
netlink-driven request reach this put in ncsi_process_rsp()
(net/ncsi/ncsi-rsp.c) without user space getting a reply or an error?

ncsi_send_cmd_nl() accepts any package_id below NCSI_MAX_PACKAGE, including
one that was never discovered. If the response carries a non-success code,
ncsi_validate_rsp_pkt() returns -EPERM and the error message is skipped:

	if (ret == -EPERM)
		goto out_netlink;

ncsi_rsp_handler_netlink() then fails its package lookup and sends nothing:

	if (!np)
		return -ENODEV;

No timeout notification follows either, because the response has already
claimed the timer.

> +}
> +
> +static void ncsi_rx_drain(struct ncsi_dev_priv *ndp)
> +{

[ ... ]

> +		__skb_unlink(skb, &ndp->rx_events);
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +
> +		if (aen)
> +			ncsi_aen_handler(ndp, skb);
> +		else
> +			ncsi_process_rsp(nr);

[Severity: Critical]
This is a pre-existing issue, not introduced by this patch, but when
ncsi_process_rsp() dispatches to ncsi_rsp_handler_gp() (net/ncsi/ncsi-rsp.c),
can that handler overflow nc->mac_filter.addrs and nc->vlan_filter.vids?

ncsi_rsp_handler_gc() sizes both arrays from the counts in the Get
Capabilities response. ncsi_rsp_handler_gp() then loops to the counts in its
own packet:

	for (i = 0; i < rsp->mac_cnt; i++, pdata += 6) {
		assign_bit(i, bitmap, enable & (0x1 << i));

		memcpy(&ncmf->addrs[i * ETH_ALEN], pdata, ETH_ALEN);
	}
	...
	for (i = 0; i < rsp->vlan_cnt; i++, pdata += 2) {
		assign_bit(i, bitmap, enable & (0x1 << i));

		ncvf->vids[i] = ntohs(*(__be16 *)pdata);
	}

mac_cnt and vlan_cnt can each be up to 255 and are never compared with the
allocated sizes, so larger counts write packet data past both allocations.
assign_bit() also goes past the u64 bitmap once i reaches 64. If no Get
Capabilities response was processed first, the arrays are NULL.

The driver doesn't need to have sent a Get Parameters command, since
ncsi_rcv_rsp() accepts any known response type for a live request ID.

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but can
ncsi_rsp_handler_cis() (net/ncsi/ncsi-rsp.c), also dispatched from here, pass
a NULL package to ncsi_add_channel()?

	ncsi_find_package_and_channel(ndp, rsp->rsp.common.channel, &np, &nc);
	if (!nc) {
		if (ndp->flags & NCSI_DEV_PROBED)
			return -ENXIO;

		id = NCSI_CHANNEL_INDEX(rsp->rsp.common.channel);
		nc = ncsi_add_channel(np, id);
	}

If a Clear Initial State response names an unknown package before
NCSI_DEV_PROBED is set, np is NULL and ncsi_add_channel() oopses on
spin_lock_irqsave(&np->lock, flags).

Should the handler return an error when np is NULL?

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but does
ncsi_rsp_handler_gc() (net/ncsi/ncsi-rsp.c) leak the previous filter arrays
when a channel gets a second Get Capabilities response?

Both pointers are overwritten without freeing the old allocation:

	nc->mac_filter.addrs = kzalloc(size, GFP_ATOMIC);
	...
	nc->vlan_filter.vids = kzalloc_objs(*nc->vlan_filter.vids,
					    rsp->vlan_cnt, GFP_ATOMIC);

ncsi_free_channel_rcu() can only free the last pair. A restarted probe, or a
Get Capabilities command sent through NCSI_CMD_SEND_CMD, would trigger this.

[ ... ]

> +void ncsi_rx_init(struct ncsi_dev_priv *ndp)
> +{
> +	skb_queue_head_init(&ndp->rx_events);
> +	tasklet_setup(&ndp->rx_tasklet, ncsi_rx_tasklet);

[Severity: Low]
This isn't a bug, but would a BH workqueue item fit better than a new tasklet
in ncsi_rx_init() (net/ncsi/ncsi-rsp.c)?

include/linux/interrupt.h marks the tasklet API as deprecated, and this is
the first tasklet in net/ncsi.

A BH work item also runs in softirq context. It would allow
disable_work_sync() at teardown, as ndp->work already does, which prevents
requeueing after shutdown. tasklet_kill() doesn't.

> +}

[ ... ]

> +int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
> +		 struct packet_type *pt, struct net_device *orig_dev)
> +{

[ ... ]

> +	/* Check if it is AEN packet */
> +	hdr = (struct ncsi_pkt_hdr *)skb_network_header(skb);
> +	if (hdr->type == NCSI_PKT_AEN) {
> +		spin_lock_irqsave(&ndp->lock, flags);
> +		__skb_queue_tail(&ndp->rx_events, skb);
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		ncsi_rx_drain(ndp);
> +		return 0;
> +	}

[Severity: High]
Is there anything that bounds the length of ndp->rx_events when
ncsi_rcv_rsp() (net/ncsi/ncsi-rsp.c) queues AEN frames here?

Every AEN-typed frame is queued before any validation. If another context is
already draining, ncsi_rx_drain() returns at once:

	if (ndp->rx_draining) {
		spin_unlock_irqrestore(&ndp->lock, flags);
		return;
	}

With the tasklet draining on one CPU, NAPI on another CPU only enqueues. For
each malformed AEN the drainer runs ncsi_aen_handler(), which emits a
netdev_warn() that is not rate limited, so it can be much slower than the
arrival rate. The queue also stalls while a stashed response with nr->xmit
set is at its head.

Can a flood of ETH_P_NCSI frames grow the queue until memory runs out?
Before this patch the handlers ran inline in the receive path, so excess
frames were dropped at the NIC ring.

The for (;;) loop in ncsi_rx_drain() has no budget either, so it can stay in
softirq context for as long as frames keep arriving. Would a queue limit and
a per-run budget with a reschedule make sense?

[ ... ]

> +	/* Associate with the request */
> +	spin_lock_irqsave(&ndp->lock, flags);
> +	nr = &ndp->requests[hdr->id];

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but should
ncsi_rcv_rsp() (net/ncsi/ncsi-rsp.c) match more than the request ID here?

IDs are 8 bits and are reused. Nothing checks that the response type equals
the command type plus 0x80, or that the package and channel match.
ncsi_validate_rsp_pkt() assumes the type was already checked:

	/* Check NCSI packet header. We don't need validate
	 * the packet type, which should have been checked
	 * before calling this function.
	 */

If a stale response from an earlier use of the same ID arrives while nr->xmit
is set, it is stashed and later applied as the answer to the new command. The
genuine response is then dropped, and the cached channel, filter and TX state
can diverge from the hardware.

Could the type be compared with the command before the response is stashed or
the timer is cancelled?

[ ... ]

> +	if (nr->xmit) {
> +		nr->rsp = skb;
> +		__skb_queue_tail(&ndp->rx_events, skb);
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		ncsi_rx_drain(ndp);
> +		return 0;
> +	}

[Severity: High]
Does ncsi_rcv_rsp() (net/ncsi/ncsi-rsp.c) need skb_share_check() now that it
links the skb onto ndp->rx_events and can leave it there after returning? The
AEN path and the normal response path queue the skb in the same way.

deliver_skb() passes a shared skb to every handler except the last:

	refcount_inc(&skb->users);
	return pt_prev->func(skb, skb->dev, pt_prev, orig_dev);

One way to get there is an NCSI NIC enslaved to a bond, with an ETH_P_NCSI
packet socket bound to the bond. NCSI gets the skb through deliver_skb() and
the packet socket is the last handler.

If the skb is still on rx_events at that point, because nr->xmit blocks the
head or another CPU is draining, __netif_receive_skb_list_core() can relink
the same skb:

	list_add_tail(&skb->list, &sublist);

skb->list aliases skb->next and skb->prev. Can that corrupt rx_events and
crash in a later __skb_unlink()?

packet_rcv() also changes skb->data and skb->len temporarily on shared skbs,
so NCSI could read modified values from another CPU.

Would calling skb_share_check(skb, GFP_ATOMIC) at the top of ncsi_rcv_rsp(),
and handling a NULL return, cover all three paths?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225053559.971389-1-xuyuqiabc%40gmail.com
