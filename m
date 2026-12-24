Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121976;
	b=uMjuX6a4dNULjcnaRkmEnYQ0JP40z+s6BZtfLro9fvDYntWAkQimRhSsRwmaiUWmgKLc
	 q3V6aO2oBXgFMJyAedv4W50l6fmTDaNBDsERTv4vOTfCHU2YWralDIG+EhdMWK16CM+Pi
	 anNqp7uYmuQ93n3HUIbccTk2BNninUH/Ojl1JRGMY49/aV4H35bam1tfziIeS5IbCCFQG
	 VpVlug33piQxT6Yne5AaRTyNRYSJF6SO+lGny8d5zCllpI0Z/KYlga1qndjS1pQ4MNs4E
	 KExwPCBgazLfheD1Exg0jLhcylVbD5YLktZJyhj5Y0SHCX18RdfzngI/d6kM/lHWPXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121976;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AcIKwj3N+o0n9lpzAFt4/Eunj9KLYwJ+/S0yhhC18F0=;
	b=diWCQRaS+dbA4x1BiL+FuvyZOwOcxS4IPnuqyZJzysq2ZhBpwbMD2RhN3kOZ0PokaAlZ
	 J4eh5O4bG/40wjehT+NGjfK2+YIQBk5eO7YMbwk6RSbgklSBkZnOzHn8AXUK7BJkAeDi5
	 X/NtCRZJE37R6qYOy8cp8otWtPYTKcZEuKW1ZciHs0Fp9+yPnWdW6wYM7P0fRUngSvlGh
	 Jwad408AuWel2GCaV1F/3YvKTvW66FKU+vg0m7cpnqDB9RLy5ao7anLqNL6faSWeSeESX
	 rKiNVfjvedqXPradEX49rmVHSPZxSElts+qJXaiA4Ll6HzQhXiWxEr2Nk1/lxNjcMkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONhphwiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F66606A31A;
	Thu, 24 Dec 2026 14:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONhphwiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F2C1F000DA;
	Thu, 24 Dec 2026 14:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798121975;
	bh=AcIKwj3N+o0n9lpzAFt4/Eunj9KLYwJ+/S0yhhC18F0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ONhphwiyy2IJd1qNOst7GXvj82MmqMzfeOUJe7W9B0v7N/RduR4CjEI7PeeE7OmYy
	 wrW+Z8zSVNahmtLiX56vIZ20jkVYfILqtASuX/XMY/kPVmA5Zeb+vxVie6zE60Uep5
	 aCvj0gVVAOw4VK8UnYBO9Ky2YbcJXFHVj8Lkl3A1EmEW0RYDZ6bo0oI3/4hy0nstJR
	 HsgEcFvbKcgl+t3/BGUCAX/kst/ebh1NMDt9B3gm08ez4XvrThSgpVLJ5b4lEwXKnp
	 GLfpN9ve8XNEdjK+a2/CBKM6NPYyjS9PTrsLznzaYatpzeKtbjxMaDL9ZLddD6ReYq
	 +S2DQ+g+RhH/g==
Subject: Re: [PATCH net v5] net/ncsi: keep the request alive through transmit
From: netdev-bot+sashiko@kernel.org
To: xuyuqiabc@gmail.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gwshan@linux.vnet.ibm.com,
 joel@jms.id.au, lvsr1@lenovo.com, xuyq21@lenovo.com, stable@vger.kernel.org
Date: Thu, 24 Dec 2026 14:19:34 +0000
Message-ID: <179812197457.179043.5437325537243347230@kernel.org>
In-Reply-To: <20261223021806.1409057-1-xuyuqiabc@gmail.com>
References: <20261223021806.1409057-1-xuyuqiabc@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 (1) · High: 3 (6) · Medium: 1 (7) · Low: 3 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] ncsi_remove_channel() now defers freeing struct ncsi_channel
  with kfree_rcu(), but still frees nc->mac_filter.addrs and…
- [High] The new RCU read-side section in ncsi_xmit_cmd() does not keep
  ndp alive.
- [High] ncsi_xmit_cmd() drops the RCU read lock and only then calls
  ncsi_put_request(nr), on both the transmit-failure path and the normal…
- [Medium] Stashing an early response for the sender lets a later AEN be
  processed before an earlier GLS response.
- [Low] The commit message attributes the NULL nr->cmd only to the
  response timer expiring before dev_queue_xmit().
- [Low] The new comment in ncsi_xmit_cmd() says the response timer is
  armed only after the packet has been queued, but the code tests only…
- [Low] The new comment in ncsi_request_timeout() says "The timer
  expired, so neither RX nor TX cancelled it." No TX path cancels the…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_gp() uses mac_cnt and vlan_cnt from the received…
- [High] This problem wasn't introduced by this patch, but
  ncsi_unregister_dev() frees ndp without shutting down the 256 request…
- [High] This problem wasn't introduced by this patch, but the NCSI
  netlink handlers look up and use ndp, packages and channels without…
- [High] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_cis() can call ncsi_add_channel() with np == NULL.
- [High] This problem wasn't introduced by this patch, but
  ncsi_unregister_dev() removes and frees all packages and channels…
- [High] This problem wasn't introduced by this patch, but the NCSI
  response path never checks that the received skb contains the bytes it…
- [High] This problem wasn't introduced by this patch, but
  ncsi_rsp_handler_gc() stores the controller-supplied vlan_cnt (up to…
- [Medium] This problem wasn't introduced by this patch, but when a
  netlink command times out and its package was never discovered,…
- [Medium] This problem wasn't introduced by this patch, but a GLS
  response processed before ncsi_xmit_cmd() returns to…
- [Medium] This problem wasn't introduced by this patch, but
  ncsi_rcv_rsp() matches a response to an outstanding command only by…
- [Medium] This problem wasn't introduced by this patch, but a netlink-
  driven command can complete without the requester receiving a…
- [Medium] This problem wasn't introduced by this patch, but requests
  left over from an aborted probe can decrement the pending count of the…
- [Medium] This problem wasn't introduced by this patch, but the places
  that set ndp->pending_req_num still use plain stores without…
- [Medium] This problem wasn't introduced by this patch, but a response
  handled before ncsi_xmit_cmd() returns can schedule ndp->work before…
- [Low] This problem wasn't introduced by this patch, but
  ncsi_alloc_request() can hand out the same ID twice in a row.

--

net/ncsi: keep the request alive through transmit

This commit replaces the used/enabled flags in struct ncsi_request with a
refcount held across dev_queue_xmit(), and arms the response timer only after
a nonnegative transmit result. A response that arrives during the transmit is
stashed in nr->rsp and processed by the sender under rcu_read_lock().
Packages and channels are now freed with kfree_rcu(), and pending_req_num is
decremented under ndp->lock.

Link: https://lore.kernel.org/r/20261221031700.1017931-1-xuyuqiabc@gmail.com/

> A NULL pointer dereference in __dev_queue_xmit() was reported on a
> shared NCSI port in the field. ncsi_xmit_cmd() arms the response timer
> before passing nr->cmd to dev_queue_xmit(). If the timer expires first,
> the timeout handler can clear nr->cmd. Taking a local skb reference

[Severity: Low]
Is the response timer the only way nr->cmd could become NULL in this window?

Before this patch, ncsi_rcv_rsp() in net/ncsi/ncsi-rsp.c checked only
nr->used, so any recognised response whose ID matched a used slot also
reached ncsi_free_request():

	nr->rsp = skb;
	if (!nr->enabled) {
		spin_unlock_irqrestore(&ndp->lock, flags);
		ret = -ENOENT;
		goto out;
	}

ncsi_free_request() then cleared nr->cmd, while ncsi_xmit_cmd() still had to
re-read it:

	skb_get(nr->cmd);
	ret = dev_queue_xmit(nr->cmd);

A stale or duplicate response could therefore trigger the same crash without
the timer expiring. The patch closes that path too, so could the commit
message mention it as a second cause?

[ ... ]

> diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
> index b3ff37a181d73..a2ecbaded1fac 100644
> --- a/net/ncsi/ncsi-cmd.c
> +++ b/net/ncsi/ncsi-cmd.c

[ ... ]

> @@ -389,20 +393,41 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
>  	else
>  		eth_broadcast_addr(eh->h_source);
>  
> -	/* Start the timer for the request that might not have
> -	 * corresponding response. Given NCSI is an internal
> -	 * connection a 1 second delay should be sufficient.
> +	/* Hold the RCU read lock from before the transmit until any
> +	 * deferred response processing is done. RX can stash one early
> +	 * response in nr->rsp while the transmit result is not known
> +	 * yet, and the lock keeps that handoff inside one read-side
> +	 * critical section, so the network synchronization performed
> +	 * at device removal still covers the processing. Arm the
> +	 * response timer only after the packet has been queued.
>  	 */

[Severity: Low]
Is the last sentence of this comment accurate when dev_queue_xmit() returns
NET_XMIT_DROP?

That code is positive and means the skb was dropped. __dev_xmit_skb() in
net/core/dev.c can return it, for example when the qdisc is deactivated.

ncsi_xmit_cmd() tests only ret < 0, so in that case it still arms the timer
(or processes a stashed response) and returns 0. The dropped command is then
recovered only by the one second timeout.

The ret < 0 test itself is unchanged from before. Could the comment be
reworded, or NET_XMIT_DROP be handled separately from NET_XMIT_CN?

> -	nr->enabled = true;
> -	mod_timer(&nr->timer, jiffies + 1 * HZ);
> +	rcu_read_lock();

[Severity: High]
Does this read-side section keep ndp alive for netlink senders?

ncsi_unregister_dev() in net/ncsi/ncsi-manage.c frees ndp with plain kfree()
and has no grace period after the unlink:

	dev_remove_pack(&ndp->ptype);
	...
	list_del_rcu(&ndp->node);
	spin_unlock_irqrestore(&ncsi_dev_lock, flags);

	disable_work_sync(&ndp->work);

	kfree(ndp);

The only synchronize_net() is inside dev_remove_pack(), which runs first and
covers only read-side sections that already existed at that point.
disable_work_sync() covers only senders running from ndp->work.

ncsi_send_cmd_nl() in net/ncsi/ncsi-netlink.c gets ndp from
ndp_from_ifindex() without holding a reference, so this looks possible:

CPU0 (ncsi_send_cmd_nl)            CPU1 (ncsi_unregister_dev)
                                   dev_remove_pack()
ncsi_xmit_cmd()
  rcu_read_lock()
  dev_queue_xmit(skb)
                                   list_del_rcu(&ndp->node)
                                   disable_work_sync(&ndp->work)
                                   kfree(ndp)
  spin_lock_irqsave(&ndp->lock)
  nr->xmit = false

Can CPU0 then take ndp->lock, write nr->xmit and arm nr->timer in freed
memory? The kfree(ndp) predates this patch, but the new comment says the
synchronization at device removal covers this processing.

> +	skb = skb_get(nr->cmd);
> +	spin_lock_irqsave(&ndp->lock, flags);
> +	nr->xmit = true;
> +	spin_unlock_irqrestore(&ndp->lock, flags);

[ ... ]

> +	ret = dev_queue_xmit(skb);
> +
> +	spin_lock_irqsave(&ndp->lock, flags);
> +	nr->xmit = false;
>  	if (ret < 0) {
> -		ncsi_free_request(nr);
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		rcu_read_unlock();
> +		ncsi_put_request(nr);
>  		return ret;
>  	}
> +	if (nr->rsp) {
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		ncsi_process_rsp(nr);

[Severity: Medium]
This is a pre-existing issue, but can a netlink-driven command complete here
without the requester receiving a response, an error or a timeout?

ncsi_send_cmd_nl() accepts any package_id below NCSI_MAX_PACKAGE, including
one that was never discovered. When a response arrives for such a package,
ncsi_rsp_handler_netlink() in net/ncsi/ncsi-rsp.c returns before sending
anything:

	if (!np)
		return -ENODEV;

ncsi_process_rsp() only logs that error and releases the request. This branch
then ignores the return value and returns 0, so ncsi_send_cmd_nl() sends no
error either. The old ncsi_rcv_rsp() path had the same outcome.

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to the monitor
state when a GLS response is processed before ncsi_xmit_cmd() returns to
ncsi_channel_monitor()?

ncsi_rsp_handler_gls() in net/ncsi/ncsi-rsp.c resets the state:

	nc->monitor.state = NCSI_CHANNEL_MONITOR_START;

ncsi_channel_monitor() in net/ncsi/ncsi-manage.c then resumes and increments
it unconditionally:

	spin_lock_irqsave(&nc->lock, flags);
	nc->monitor.state++;
	spin_unlock_irqrestore(&nc->lock, flags);

That leaves the state at NCSI_CHANNEL_MONITOR_RETRY. If the next poll goes
unanswered, does the monitor move to NCSI_CHANNEL_MONITOR_WAIT without a
second attempt and later report the channel as timed out?

Before this patch, a response handled on the RX CPU during the transmit had
the same ordering.

[Severity: Medium]
This is a pre-existing issue, but can completing the request at this point
schedule ndp->work before the caller has published its next state?

ncsi_configure_channel() in net/ncsi/ncsi-manage.c does this only after
ncsi_xmit_cmd() returns:

	nd->state = ncsi_dev_state_config_cis;

If it was entered directly in process context, for example through
ncsi_vlan_rx_add_vid()->ncsi_process_next_channel(), the SP response
completes the only pending request and ncsi_put_request() calls
schedule_work().

Could the worker then run while nd->state is still ncsi_dev_state_config and
repeat the select-package step? The old RX path could call schedule_work()
just as early.

> +		rcu_read_unlock();
> +		return 0;
> +	}
> +	refcount_inc(&nr->refs);
> +	mod_timer(&nr->timer, jiffies + HZ);

[Severity: High]
This isn't a bug introduced by this patch, but what cancels nr->timer when
the device is unregistered with a command outstanding?

The timer is embedded in ndp->requests[], and ncsi_unregister_dev() in
net/ncsi/ncsi-manage.c frees ndp without touching the request timers:

	disable_work_sync(&ndp->work);

	kfree(ndp);

The only cancellation of nr->timer in net/ncsi is the timer_delete() in
ncsi_rcv_rsp(). dev_remove_pack() has already run by then, so no later
response can reach it.

ftgmac100_remove() in drivers/net/ethernet/faraday/ftgmac100.c calls
ncsi_unregister_dev() before unregister_netdev(), so the interface can still
be up with GLS polls or netlink commands in flight.

Can ncsi_request_timeout() then run within one second on a freed request? The
nr->cmd skb and the timer's request reference also have no teardown path
other than that callback.

> +	spin_unlock_irqrestore(&ndp->lock, flags);
> +	rcu_read_unlock();
>  
> +	ncsi_put_request(nr);

[Severity: High]
Can this put operate on freed memory, given that it runs after
rcu_read_unlock()?

Both nr and ndp->lock are embedded in ndp. For a netlink sender coming from
ncsi_send_cmd_nl(), nothing holds ndp once the read lock is dropped:

CPU0 (ncsi_xmit_cmd)               CPU1 (ncsi_unregister_dev)
rcu_read_unlock()
<preempted>
                                   dev_remove_pack() completes
                                   ncsi_remove_package()
                                   disable_work_sync(&ndp->work)
                                   kfree(ndp)
ncsi_put_request(nr)
  refcount_dec_and_lock_irqsave(&nr->refs, &ndp->lock, &flags)

The ret < 0 path above has the same ordering. Before this patch, the success
path returned right after dev_queue_xmit() without touching nr or ndp, so
this access is new.

Moving both puts inside the read-side section would narrow the race. Would
pinning ndp, or deferring its free, also be needed for senders that start
later?

>  	return 0;
>  }
> diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
> index 2c228e7c05f88..74371cfbae419 100644
> --- a/net/ncsi/ncsi-manage.c
> +++ b/net/ncsi/ncsi-manage.c
> @@ -257,13 +257,13 @@ static void ncsi_remove_channel(struct ncsi_channel *nc)
>  	spin_unlock_irqrestore(&nc->lock, flags);
>  	ncsi_stop_channel_monitor(nc);
>  
> -	/* Remove and free channel */
> +	/* Remove and free channel after an RCU grace period */
>  	spin_lock_irqsave(&np->lock, flags);
>  	list_del_rcu(&nc->node);
>  	np->channel_num--;
>  	spin_unlock_irqrestore(&np->lock, flags);
>  
> -	kfree(nc);
> +	kfree_rcu(nc, rcu);

[Severity: High]
Should the filter arrays get the same grace period as the channel?

Earlier in ncsi_remove_channel(), they are still freed immediately, before
list_del_rcu() and without clearing the pointers or counts:

	/* Release filters */
	kfree(nc->mac_filter.addrs);
	kfree(nc->vlan_filter.vids);

The channel stays reachable with dangling pointers. ncsi_unregister_dev()
removes packages before disable_work_sync(&ndp->work), so the worker can
still be running clear_one_vid() in net/ncsi/ncsi-manage.c:

	index = find_first_bit(bitmap, ncf->n_vids);
	...
	vid = ncf->vids[index];

	clear_bit(index, bitmap);
	ncf->vids[index] = 0;

Taking nc->lock there does not help, because n_vids and the bitmap are left
unchanged by the removal. Can this read and write the freed vids[] array?

set_one_vid(), the SVF, SMA and GP response handlers, and
ncsi_write_channel_info() in net/ncsi/ncsi-netlink.c use the same arrays. The
last of these can copy freed vids[] contents to a netlink requester.

The immediate frees predate this patch, but the commit message says a lookup
that started before removal finishes before the memory is released, and that
does not hold for these two arrays.

>  }
>  
>  struct ncsi_package *ncsi_find_package(struct ncsi_dev_priv *ndp,
> @@ -320,13 +320,13 @@ void ncsi_remove_package(struct ncsi_package *np)
>  	list_for_each_entry_safe(nc, tmp, &np->channels, node)
>  		ncsi_remove_channel(nc);
>  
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
This is a pre-existing issue, but do the netlink readers in
net/ncsi/ncsi-netlink.c benefit from this kfree_rcu()?

None of them hold rcu_read_lock(). ndp_from_ifindex() drops the netdev
reference and returns a bare pointer:

	dev_put(dev);
	return ndp;

ncsi_pkg_info_nl(), ncsi_pkg_info_all_nl(), ncsi_write_package_info(),
ncsi_set_interface_nl() and ncsi_clear_interface_nl() then use ndp and walk
the package and channel lists in preemptible context. ncsi_pkg_info_nl() may
also sleep in genlmsg_new() with GFP_KERNEL between the lookup and the walk.

If ncsi_unregister_dev() runs concurrently, can these handlers use ndp, np or
nc after they are freed, and copy freed contents to user space? ndp itself is
freed with plain kfree(), and NCSI_CMD_PKG_INFO has .flags = 0, so the reader
can be unprivileged.

[Severity: High]
This isn't a bug introduced by this patch, but can ndp->work still be using
the package and channel after this grace period ends?

ncsi_unregister_dev() removes every package before it stops the worker:

	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
		ncsi_remove_package(np);
	...
	disable_work_sync(&ndp->work);

ncsi_configure_channel() and ncsi_suspend_channel() load their pointers from
ndp->active_package and ndp->active_channel at entry, and use them across
ncsi_xmit_cmd() calls outside any read-side section. kfree_rcu() does not
wait for them.

The worker can also reach this call in ncsi_configure_channel() after
ncsi_remove_channel() has already stopped the monitor:

	ncsi_start_channel_monitor(nc);

Would that arm nc->monitor.timer inside a channel already queued for freeing,
with nothing left to cancel it? Could disable_work_sync() be moved ahead of
the package removal?

>  }

[ ... ]

> @@ -360,24 +360,26 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,

[ ... ]

>  	/* Fail back to check from the starting cursor */
>  	for (i = NCSI_REQ_START_IDX; i < ndp->request_id; i++) {
> -		if (ndp->requests[i].used)
> +		if (refcount_read(&ndp->requests[i].refs))
>  			continue;

[Severity: Low]
This is a pre-existing issue, but can this fallback loop in
ncsi_alloc_request() hand out the same ID twice in a row?

Both allocation branches store the next search position:

	ndp->request_id = i + 1;

so the range here includes the ID that was allocated last. If every other
eligible slot is busy and that one has just been freed, it is returned again.
The comment above the function says consecutive commands should not share an
ID.

The field comment in net/ncsi/internal.h also describes request_id as "Last
used request ID", which does not match what is stored.

[ ... ]

> +	/* Keep the slot unavailable until the last user detaches both skbs. */
> +	if (!refcount_dec_and_lock_irqsave(&nr->refs, &ndp->lock, &flags))
> +		return;
>  
> -	spin_lock_irqsave(&ndp->lock, flags);
>  	cmd = nr->cmd;
>  	rsp = nr->rsp;
>  	nr->cmd = NULL;
>  	nr->rsp = NULL;
> -	nr->used = false;
> +	nr->xmit = false;
>  	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
> +	if (driven && cmd && !--ndp->pending_req_num)
> +		wake = true;

[Severity: Medium]
This isn't a bug introduced by this patch, but can requests left over from an
aborted probe decrement the count of the next probe here?

ncsi_probe_channel() in net/ncsi/ncsi-manage.c sets the count for the whole
batch before its deselect loop:

	ndp->pending_req_num = 8;

If an allocation or transmit fails partway through the loop, the commands
already queued stay outstanding for up to a second. ncsi_start_dev() can
restart the probe in that window, which stores 8 again.

The decrement in ncsi_put_request() does not identify which batch a request
belongs to. Could the late completions advance the new probe while one of its
own commands is still outstanding?

[Severity: Medium]
This is a pre-existing issue, but should the stores to pending_req_num also
take ndp->lock?

The decrement is now locked, but ncsi_probe_channel(),
ncsi_configure_channel() and ncsi_suspend_channel() still use plain stores
such as:

	ndp->pending_req_num = 1;

A late completion from an earlier batch could load the old value, have the
worker store 8 or 1, and then write back the old value minus one.

Operations can also overlap from other contexts. For example,
ncsi_aen_handler_cr() in net/ncsi/ncsi-aen.c calls
ncsi_process_next_channel(), which drops ndp->lock before configuring or
suspending the channel.

Can this leave a wrong count and schedule the NCSI work early or not at all?

[ ... ]

> @@ -435,33 +437,16 @@ static void ncsi_request_timeout(struct timer_list *t)

[ ... ]

> +	/* The timer expired, so neither RX nor TX cancelled it. */

[Severity: Low]
This isn't a runtime bug, but which TX path does this comment in
ncsi_request_timeout() refer to?

The only place that cancels the request timer is ncsi_rcv_rsp() in
net/ncsi/ncsi-rsp.c:

	if (!timer_delete(&nr->timer)) {

ncsi_xmit_cmd() only arms it, and its error path returns before the timer is
armed. Could the comment mention RX only?

>  	if (nr->flags == NCSI_REQ_FLAG_NETLINK_DRIVEN) {
> -		if (nr->cmd) {
> -			/* Find the package */
> -			cmd = (struct ncsi_cmd_pkt *)
> -			      skb_network_header(nr->cmd);
> -			ncsi_find_package_and_channel(ndp,
> -						      cmd->cmd.common.channel,
> -						      &np, &nc);
> -			ncsi_send_netlink_timeout(nr, np, nc);
> -		}
> +		cmd = (struct ncsi_cmd_pkt *)skb_network_header(nr->cmd);
> +		ncsi_find_package_and_channel(ndp, cmd->cmd.common.channel,
> +					      &np, &nc);
> +		ncsi_send_netlink_timeout(nr, np, nc);

[Severity: Medium]
This isn't a bug introduced by this patch, but does
ncsi_send_netlink_timeout() report the wrong package when np is NULL?

In that case net/ncsi/ncsi-netlink.c falls back to:

		nla_put_u32(skb, NCSI_ATTR_PACKAGE_ID,
			    NCSI_PACKAGE_INDEX((((struct ncsi_pkt_hdr *)
						 nr->cmd->data)->channel)));

ncsi_xmit_cmd() has already done skb_push() for the Ethernet header, so
nr->cmd->data points at h_dest, which is filled with 0xff. The channel field
is at offset 5, so it reads 0xff and the package index is always 7.

This happens when a netlink command addressed to an undiscovered package
times out. Should it use skb_network_header(nr->cmd), as the caller does?

[ ... ]

> diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
> index 84cc8ac0ca2f8..77e20e27c4bc9 100644
> --- a/net/ncsi/ncsi-rsp.c
> +++ b/net/ncsi/ncsi-rsp.c

[ ... ]

> +int ncsi_process_rsp(struct ncsi_request *nr)
> +{
> +	struct ncsi_dev_priv *ndp = nr->ndp;
> +	struct ncsi_rsp_handler *nrh;
> +	struct ncsi_pkt_hdr *hdr;
> +	int payload, ret;
>  
> +	hdr = (struct ncsi_pkt_hdr *)skb_network_header(nr->rsp);
> +	nrh = ncsi_find_rsp_handler(hdr->type);

[Severity: High]
This is a pre-existing issue, but can the CIS handler selected here call
ncsi_add_channel() with a NULL np?

ncsi_rsp_handler_cis() in net/ncsi/ncsi-rsp.c checks only nc:

	ncsi_find_package_and_channel(ndp, rsp->rsp.common.channel, &np, &nc);
	if (!nc) {
		if (ndp->flags & NCSI_DEV_PROBED)
			return -ENXIO;

		id = NCSI_CHANNEL_INDEX(rsp->rsp.common.channel);
		nc = ncsi_add_channel(np, id);
	}

If the response names a package that is not in ndp->packages while
NCSI_DEV_PROBED is clear, np is NULL too. ncsi_add_channel() in
net/ncsi/ncsi-manage.c then does:

	spin_lock_irqsave(&np->lock, flags);

During the initial deselect phase no packages exist yet, and the response
type is not compared with the outstanding command. Would any CIS response
carrying a live request ID trigger the NULL dereference at that point?

[Severity: Critical]
This isn't a bug introduced by this patch, but can a Get Parameters response
write past the end of mac_filter.addrs[] and vlan_filter.vids[]?

ncsi_rsp_handler_gp() in net/ncsi/ncsi-rsp.c takes both loop bounds straight
from the packet:

	for (i = 0; i < rsp->mac_cnt; i++, pdata += 6) {
		assign_bit(i, bitmap, enable & (0x1 << i));

		memcpy(&ncmf->addrs[i * ETH_ALEN], pdata, ETH_ALEN);
	}
	...
	for (i = 0; i < rsp->vlan_cnt; i++, pdata += 2) {
		assign_bit(i, bitmap, enable & (0x1 << i));

		ncvf->vids[i] = ntohs(*(__be16 *)pdata);
	}

The arrays were sized by ncsi_rsp_handler_gc() from the counts in an earlier
response, and the GP handler never compares against those sizes. Both counts
can be up to 255, so i >= 64 also runs assign_bit() past the u64 bitmap. If
no GC response was handled, both array pointers are NULL.

A GP response is accepted for any live request ID, including a periodic GLS
poll. Should mac_cnt and vlan_cnt be checked against the allocated table
sizes and the bitmap width?

[Severity: High]
This is a pre-existing issue, but what limits n_vids to the 64 bits available
in vlan_filter.bitmap?

ncsi_rsp_handler_gc() in net/ncsi/ncsi-rsp.c stores the controller's count
as is:

	nc->vlan_filter.bitmap = U64_MAX;
	nc->vlan_filter.n_vids = rsp->vlan_cnt;

The vids pointer directly follows the bitmap in struct
ncsi_channel_vlan_filter. If vlan_cnt is above 64, clear_one_vid() in
net/ncsi/ncsi-manage.c first clears bits 0 to 63 over successive calls. After
that, find_first_bit() finds set bits inside the vids pointer:

	index = find_first_bit(bitmap, ncf->n_vids);
	...
	clear_bit(index, bitmap);
	ncf->vids[index] = 0;

Does this clear bits of the vids pointer and then write through it?

ncsi_rsp_handler_svf() can set or clear bits up to n_vids - 1 in the same
way, and ncsi_write_channel_info() in net/ncsi/ncsi-netlink.c scans that
range for an unprivileged netlink request. The mac_filter counts have the
same mismatch with their u64 bitmap.

>  	if (!nrh) {

[ ... ]

>  	/* Validate the packet */
> -	spin_unlock_irqrestore(&ndp->lock, flags);
>  	payload = nrh->payload;
>  	if (payload < 0)
>  		payload = ntohs(hdr->length);

[Severity: High]
This isn't a bug introduced by this patch, but where is the received skb
checked to contain the bytes being parsed?

For the GP, OEM, PLDM, QPNPR, SNPR and GMCMA types, payload comes from
hdr->length, and ncsi_validate_rsp_pkt() then compares that same field with
itself. After that it computes an address from it:

	pchecksum = (__be32 *)((void *)(h + 1) + ALIGN(payload, 4) - 4);
	if (ntohl(*pchecksum) == 0)
		return 0;

With a large hdr->length, can this read up to about 64 KB past the header?
If the word is nonzero, ncsi_calculate_checksum() reads the whole range.

With a small length, ncsi_rsp_handler_gmcma() still loops up to
rsp->address_count, logs the bytes and may adopt an entry as the pending MAC
address.

There is no pskb_may_pull() or skb_linearize() in net/ncsi, and nothing in
ncsi_rcv_rsp(), ncsi_process_rsp() or ncsi_validate_rsp_pkt() looks at
skb->len.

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
This is a pre-existing issue, but should ncsi_rcv_rsp() also compare the
response with nr->cmd before accepting it?

The request is selected only by the 8-bit ID. Nothing checks that hdr->type
is the command type + 0x80, or that the package and channel match.
ncsi_validate_rsp_pkt() skips the type because it assumes the caller did it:

	/* Check NCSI packet header. We don't need validate
	 * the packet type, which should have been checked
	 * before calling this function.
	 */

ncsi_process_rsp() then picks the handler from the response's own type. For
example, a DCNT response to an ECNT command has the same payload length,
passes validation and clears the cached NCSI_MODE_TX_ENABLE state.

Can a mismatched or stale response with a live ID complete the command early
and leave the cached state different from the controller's?

> +
> +	/* While the transmit result is unknown, keep one early
> +	 * response for the sender to process after a successful send.
> +	 */
> +	if (nr->xmit) {
> +		if (nr->rsp) {
> +			spin_unlock_irqrestore(&ndp->lock, flags);
> +			ret = -ENOENT;
> +			goto err_free_skb;
> +		}
> +		nr->rsp = skb;
> +		spin_unlock_irqrestore(&ndp->lock, flags);
> +		return 0;
> +	}

[Severity: Medium]
Can this stash cause an older GLS response to be applied after a newer AEN?

AEN packets are handled earlier in ncsi_rcv_rsp() and never wait for the
sender, so this ordering looks possible:

RX                                 sender (ncsi_xmit_cmd)
                                   in dev_queue_xmit()
GLS response, link up
  nr->rsp = skb
LSC AEN, link down
  ncsi_aen_handler_lsc()
    data[2] = down
                                   ncsi_process_rsp(nr)
                                     ncsi_rsp_handler_gls()
                                       data[2] = up

ncsi_rsp_handler_gls() writes the link state without nc->lock or any ordering
check:

	ncm->data[2] = ntohl(rsp->status);

In addition, if the stored state was already down when the AEN arrived,
ncsi_aen_handler_lsc() in net/ncsi/ncsi-aen.c returns without acting:

	if ((had_link == has_link) || chained)
		return 0;

Could a link-down event be masked, or a failover missed, until a later
monitor poll corrects the value? The old RX path processed both packets in
arrival order.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223021806.1409057-1-xuyuqiabc%40gmail.com
