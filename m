Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360429;
	b=Sa0++nTvjsZvMXDP5/qyJE2KRNbuZ7HHbz+Fi+bcjQXpQZniAP3vurVwfSaj1++k3ehd
	 1KHRrAWRZmqFZ9uYLxX1/mNGtJOSO/0yu0ue/0bsQj0cdMFOzla4ylawYpgPYBErdNyBh
	 xnjTRzmviIgD/+EzGrASXzisVWFOR7y8YadRzqEo5t/6N7pfWjq1wmMWXn6YmnfgHnTWw
	 ccYmGESyHK2rN4FiJDzjD5IN86uuTVmxczlKs6mP3+k4Xo/4EdsDcstdQl1ydwyS1MMRP
	 Sx5RV4ypLA/flLI/92vODEtUiKbXfbhmzafs5cnskKLhIWpvp4MBNJ2IgCBHx4aJbaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360429;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hKkgIJMDonJu923uLWppiVubaLVI0LavrHFof8ThQnY=;
	b=Cvm5tHvhBvRfntKHTy7f/et8A7KlBvfQhn1uPZ7yYnQ9MiMvOsM399Y+ANLSVyFBJGBp
	 LWLlEko962kR+7fX9Zx20nfKASqVd+jiPHOSb/jQlel1ubFPxZ1yX+IDiUbZgw/0h2Ldu
	 v8BKEr5nULEQzdPBH/GtYCvqQ9+zdWXZAnx9dSzYggIvYf9YJdVKIQOYEfWa6GzL4indq
	 48wPKlINjaV8BZmuAFXYc9vHQpsljDjHAFwOzd1DAepdGgoXCjUYQqoJqZJr7iCD19wez
	 niMH32Ez+F/jdB97CjODS8y4sQNl/D9lixHMzyUAFmbRxkEB2ULqcAhsbKle8qdSs+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjDRFWV6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D1C606A339;
	Tue, 15 Dec 2026 18:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjDRFWV6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414C91F00936;
	Tue, 15 Dec 2026 18:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360428;
	bh=hKkgIJMDonJu923uLWppiVubaLVI0LavrHFof8ThQnY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fjDRFWV6mlf0NmLcycQH/meS/+BQR2ELoOLrGHUtB24LstSqgkbYrM3C23LLF0/+a
	 CHFp7n99Y+y+qpOhm63/FU0YcUZ4UXL2R4XmGQWI6eBgbi++9UoygyA2srqK9QFWx6
	 DqkMt8LHbpcVbin5LQYZ2J5MXN3omm53wq3NKHIEEAOqYfbA5bKLF1Fk9My15aAPxE
	 SfqjG/lf0uD8Wuc1EQsDGWHjslELUwzI6vIbo+J77NnVekEG/duVqYMO+Wt0aZdysy
	 WKiz6Mv0HUYXnLkimoihPqkW4j55j9gzkGOaqWhlG8OMLulllE8+GHsA0ObL+VebwX
	 +QEtDfIK3/X1A==
Subject: Re: [PATCH net v2] net/ncsi: keep the request alive through transmit
From: netdev-bot+sashiko@kernel.org
To: xuyuqiabc@gmail.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, xuyq21@lenovo.com,
 stable@vger.kernel.org
Date: Tue, 15 Dec 2026 18:47:07 +0000
Message-ID: <179736042778.3136.2716143205370423987@kernel.org>
In-Reply-To: <20261214064454.178863-1-xuyuqiabc@gmail.com>
References: <20261214064454.178863-1-xuyuqiabc@gmail.com>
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

- [Medium] ncsi_put_request() (net/ncsi/ncsi-manage.c) decrements the
  shared counter with `--ndp->pending_req_num` after…
- [Medium] net/ncsi: ncsi_xmit_cmd() returns error after RX or timeout
  claims request

Pre-existing issues:
- [High] The patch does not cause this, but it is a real use-after-free.

--

net/ncsi: keep the request alive through transmit

This patch replaces the used and enabled flags in struct ncsi_request
with a refcount. The sender now holds a reference across
dev_queue_xmit(), and the armed timer holds a second one.

RX, TX error and timeout decide who owns the timer's reference through
timer_delete(). The last ncsi_put_request() detaches the skbs and
updates pending_req_num.

> diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
> index b3ff37a181d73..7bea1fc732947 100644
> --- a/net/ncsi/ncsi-cmd.c
> +++ b/net/ncsi/ncsi-cmd.c

[ ... ]

> @@ -389,20 +392,20 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
>  	else
>  		eth_broadcast_addr(eh->h_source);
>  
> -	/* Start the timer for the request that might not have
> -	 * corresponding response. Given NCSI is an internal
> -	 * connection a 1 second delay should be sufficient.
> +	/* Keep the sender's reference until dev_queue_xmit() returns.
> +	 * The timer owns a second reference which a response or a transmit
> +	 * error can claim by cancelling the timer before it expires.
>  	 */
> -	nr->enabled = true;
> -	mod_timer(&nr->timer, jiffies + 1 * HZ);
> -
> -	/* Send NCSI packet */
> -	skb_get(nr->cmd);
> -	ret = dev_queue_xmit(nr->cmd);
> -	if (ret < 0) {
> -		ncsi_free_request(nr);
> -		return ret;
> -	}
> -
> -	return 0;
> +	skb = skb_get(nr->cmd);
> +	spin_lock_irqsave(&ndp->lock, flags);
> +	refcount_inc(&nr->refs);
> +	mod_timer(&nr->timer, jiffies + HZ);
> +	spin_unlock_irqrestore(&ndp->lock, flags);
> +
> +	ret = dev_queue_xmit(skb);
> +	if (ret < 0 && timer_delete(&nr->timer))
> +		ncsi_put_request(nr);
> +	ncsi_put_request(nr);

[Severity: Medium]
The sender's reference is now held across dev_queue_xmit(). Can this
final ncsi_put_request() race with an RX softirq put on
ndp->pending_req_num?

Suppose ncsi_rcv_rsp() handles the response for this request before the
sender gets here. That can happen with RX on another CPU, or if the
kworker is preempted after dev_queue_xmit(). Then timer_delete() succeeds
in ncsi_rcv_rsp() and only the timer's reference is dropped.

The put above then becomes the last put. It runs in process context from
ncsi_dev_work with IRQs and BH enabled. ncsi_put_request() does the
decrement after dropping the lock:

net/ncsi/ncsi-manage.c:ncsi_put_request() {
    ...
	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
	spin_unlock_irqrestore(&ndp->lock, flags);

	if (driven && cmd && --ndp->pending_req_num == 0)
		schedule_work(&ndp->work);
    ...
}

In the ncsi_dev_state_probe_deselect state, ncsi_dev_probe() sets
pending_req_num = 8 and sends 8 event-driven DP commands in a loop.

The sender's final put for command k might run at the same time as an
RX softirq final put for an earlier command j. That could happen on
another CPU, or if the softirq interrupts the sender between the load
and the store. Wouldn't one of the two decrements be lost?

If so, pending_req_num would never reach 0 and schedule_work(&ndp->work)
would never be called. The probe and config state machine would then
stall.

Before this patch, the success path of ncsi_xmit_cmd() never did the
final put, so the decrement only ran from RX or timer softirq.

ncsi_put_request() already holds ndp->lock at this point. Could the
decrement and the zero test be moved inside the lock?

> +
> +	return ret < 0 ? ret : 0;
>  }
> diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
> index c5cf2ca0385c1..514271950125e 100644
> --- a/net/ncsi/ncsi-manage.c
> +++ b/net/ncsi/ncsi-manage.c

[Severity: Medium]
If dev_queue_xmit() fails but timer_delete() returns 0, the timer
reference already belongs to ncsi_rcv_rsp() or ncsi_request_timeout(),
and that path will complete the request. Should ncsi_xmit_cmd() still
return the negative ret to its caller in that case?

For a netlink driven request, ncsi_send_cmd_nl() treats any non-zero
return from ncsi_xmit_cmd() as a send failure. It then calls
ncsi_send_netlink_err() with the same snd_seq and snd_portid.

By then ncsi_request_timeout() may already have sent
ncsi_send_netlink_timeout() for this request. Alternatively,
ncsi_rcv_rsp() may have replied through ncsi_rsp_handler_netlink() or
ncsi_send_netlink_err(). User space would get two contradictory replies
for one command.

For an event driven request, the callers in ncsi_probe_channel(),
ncsi_configure_channel() and ncsi_suspend_channel() take their error
paths on a negative return. For example, in
ncsi_dev_state_config_oem_gma, ncsi_configure_channel() moves nd->state
to ncsi_dev_state_config_clear_vids and calls schedule_work(&ndp->work)
right away. The other callers jump to error and set nd->state to
ncsi_dev_state_functional.

timer_delete() does not wait for a running callback, so the timeout
handler or RX may still hold the last reference when the sender
returns. Its final ncsi_put_request() later decrements
ndp->pending_req_num and calls schedule_work(&ndp->work) again.

The next state may already have set pending_req_num = 1 for a new
command. In that case the stale decrement takes it to 0 early, and the
real completion of the new command then underflows it. Doesn't that
put the state machine out of step?

With this patch the transmit error path no longer always owns
completion of the request. The return value still assumes that it does.

The window is narrow. It needs a negative errno from dev_queue_xmit()
after the timer has fired or a response has been matched.

Would it make sense to return 0 when timer_delete() fails? Then only
the path that owns the timer reference reports the outcome. Or is there
a reason the caller has to see the transmit error here?

[ ... ]

> @@ -435,33 +432,16 @@ static void ncsi_request_timeout(struct timer_list *t)
>  	struct ncsi_cmd_pkt *cmd;
>  	struct ncsi_package *np;
>  	struct ncsi_channel *nc;
> -	unsigned long flags;
> -
> -	/* If the request already had associated response,
> -	 * let the response handler to release it.
> -	 */
> -	spin_lock_irqsave(&ndp->lock, flags);
> -	nr->enabled = false;
> -	if (nr->rsp || !nr->cmd) {
> -		spin_unlock_irqrestore(&ndp->lock, flags);
> -		return;
> -	}
> -	spin_unlock_irqrestore(&ndp->lock, flags);
>  
> +	/* The timer expired, so neither RX nor TX cancelled it. */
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
>  	}
>  
> -	/* Release the request */
> -	ncsi_free_request(nr);
> +	ncsi_put_request(nr);
>  }

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. Now
that an armed timer holds a request reference, what happens if
ncsi_unregister_dev() runs while a command is outstanding?

ncsi_register_dev() sets up the 256 request timers in ndp->requests[]
with timer_setup(). ncsi_unregister_dev() frees ndp, timers included,
without shutting any of them down:

net/ncsi/ncsi-manage.c:ncsi_unregister_dev() {
	dev_remove_pack(&ndp->ptype);

	list_for_each_entry_safe(np, tmp, &ndp->packages, node)
		ncsi_remove_package(np);

	spin_lock_irqsave(&ncsi_dev_lock, flags);
	list_del_rcu(&ndp->node);
	spin_unlock_irqrestore(&ncsi_dev_lock, flags);

	disable_work_sync(&ndp->work);

	kfree(ndp);
}

Say ncsi_xmit_cmd() armed nr->timer within the last second, for a
netlink NCSI_CMD_SEND_CMD or for an event-driven command from
ncsi_dev_work. Can ncsi_request_timeout() then fire after kfree(ndp)?

If it does, it reads nr->ndp and nr->flags from freed memory. For
netlink requests it also reads nr->cmd and walks the freed package list
through ncsi_find_package_and_channel().

It then calls ncsi_put_request(). That takes ndp->lock, writes nr->cmd
and nr->rsp, and may call schedule_work(&ndp->work), all inside the
freed ndp.

The outstanding nr->cmd skb (including the extra skb_get() reference)
and any nr->rsp also appear to be leaked.

Triggering this needs a privileged driver unbind or module removal
within about a second of an outstanding command.

Would it help to call timer_shutdown_sync() on each request timer and
release the pinned skbs before kfree(ndp)?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214064454.178863-1-xuyuqiabc%40gmail.com
