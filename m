Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223531;
	b=CtbOASkQk1wuRwcFAMhTEqnIEPWEF3s0/wZUdK/QWq5BrvS97UOT2/nO3IQMQAInPq+0
	 KcT7SwUJgzN3x7zgl6v49CY9MsmJPtI8ywEJKrpAc+/EyAuhLki3FH6QIQL7lZfYUeyoq
	 SxhtqphaBOZUqL/N/bHUZIlKuJPjzQWBLEwKx87zvGP/CEjvFY3+21vvAM3jw6USXR8N5
	 S8HW5oES4ELJHczRDsPmjA254X1dHZv/K8gl/LA8aI3Ss6TLxd0GPCtMTCDNeizdlC79y
	 Mj9goxwJMrcNvcIsSSLZasmuX3el+EGkp4nEZE+Y+/OPAgT/gi53PAB9hMNxGIzJUBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223531;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=q4PjqYMnShMU81i24fntnlVyOT6h0aJ3Ki42RqruDTg=;
	b=Zkp0GMB0t1q5vPdakRU6JKlXVGU8NeE0H1ys7YTTlstZNkspKt7Fm7h3Igz6vVERuvyj
	 nZjzp5Hkxremh0sakmfkeLPZ1TWsyX2U/yqtrS6vuj18Av1OIMXbdy7DV9/vKr93eWdIE
	 6p5wHJfdMnGPw0mxQX4hZtDtJNrqvAEKMm0gQtjz4NO4CeGM7iLms9kf9KS4AFBHeLwcM
	 WA4f9FhMYesvX8HpznSq9s//kJ2K9VhkTDeT+nXlyuqJGsKjQmC5tpUPfhwHI/+Q22RQ6
	 alZ716geWFgspMIKk7hJNCvAjtIZY4kjgJZLWE42AdZWf6C4tbEQTtlJTLWgM9Nx8tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdUi+QO4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DA9606A31D;
	Mon, 14 Dec 2026 04:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdUi+QO4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E251D1F00936;
	Mon, 14 Dec 2026 04:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797223530;
	bh=q4PjqYMnShMU81i24fntnlVyOT6h0aJ3Ki42RqruDTg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jdUi+QO4iuvEJ6yobQ7hQoSGYwPLIiqYsdqG3B/GXK24E5MxSyjUBizaaYLOvG4I6
	 /9bPrkn30AHUa2ZZvNS1BZ33EfTA+V0NwAy6QYF+Vq/f52yLtjC3tMKn6KAuTVVAXH
	 ta/xgn1+yEKSrku/TUO5I7qtmShgcokftad3dJZ7Vzkw18Xtwo6o7U07vkfmmcp6cH
	 ICaK0sa1ZU+5MmvRAfv8yW12eS75p1XaqPU5gz3GSK6+AyfmtNKwJ87W85IQxCZ+/H
	 6fPmwZHdTTush5Xt0C2x+nwKq+cUiAflIs194Z066PzOQ/P74Mw9wjvCHM95U9VQh3
	 v7jUFUDBGFyYg==
Subject:
 Re: [PATCH net 1/1] net/ncsi: hold the command skb across the response timer
From: netdev-bot+sashiko@kernel.org
To: xuyuqiabc@gmail.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, xuyq21@lenovo.com, lvsr1@lenovo.com,
 stable@vger.kernel.org
Date: Mon, 14 Dec 2026 04:45:29 +0000
Message-ID: <179722352943.3136.13202794743542277558@kernel.org>
In-Reply-To: <20261210042803.3044594-1-xuyuqiabc@gmail.com>
References: <20261210042803.3044594-1-xuyuqiabc@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete, and the commit message's ownership claim
  is false.

--

net/ncsi: hold the command skb across the response timer

This patch takes a local reference on nr->cmd in ncsi_xmit_cmd() before
the response timer is armed. It then passes that local skb pointer to
dev_queue_xmit() instead of reading nr->cmd again. This is meant to avoid
a NULL dereference in __dev_queue_xmit() when the timeout handler frees
the request between mod_timer() and dev_queue_xmit().

> diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
> index b3ff37a181d73..09a9579870661 100644
> --- a/net/ncsi/ncsi-cmd.c
> +++ b/net/ncsi/ncsi-cmd.c

[ ... ]

> @@ -389,6 +390,12 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
>  	else
>  		eth_broadcast_addr(eh->h_source);
>  
> +	/* Take a reference before the timer is armed: the timeout handler
> +	 * frees the request and clears nr->cmd, so it cannot be re-read.
> +	 */
> +	skb = nr->cmd;
> +	skb_get(skb);
> +
>  	/* Start the timer for the request that might not have
>  	 * corresponding response. Given NCSI is an internal
>  	 * connection a 1 second delay should be sufficient.
> @@ -397,8 +404,7 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
>  	mod_timer(&nr->timer, jiffies + 1 * HZ);
>  
>  	/* Send NCSI packet */
> -	skb_get(nr->cmd);
> -	ret = dev_queue_xmit(nr->cmd);
> +	ret = dev_queue_xmit(skb);
>  	if (ret < 0) {
>  		ncsi_free_request(nr);
>  		return ret;

[Severity: High]

The commit message says:

    Once the request is owned by the timer it is not used again, so
    the single reference is enough.

Is that accurate? After mod_timer() hands nr to ncsi_request_timeout(),
the error path above still calls ncsi_free_request(nr). The new comment
also says the request must not be re-read once the timer is armed.

Suppose the stall from the commit message happens here, and
dev_queue_xmit() then returns a negative value. Examples are -ENETDOWN,
or -ENOMEM from __dev_queue_xmit() when a no-queue device is down. By
then the timer may already have run:

ncsi_request_timeout()
  ncsi_free_request(nr)
    nr->cmd = NULL;
    nr->rsp = NULL;
    nr->used = false;
    consume_skb(cmd);

ncsi_xmit_cmd() would then call ncsi_free_request(nr) a second time, on
a slot it no longer owns.

ncsi_alloc_request() hands out any slot with !used. Could another sender
(netlink, ndp->work or the channel monitor) already own
&ndp->requests[i] at that point?

If so, the stale free would see the new owner's nr->enabled == true. It
would call timer_delete_sync() on the new owner's timer. It would also
call consume_skb() on the new owner's cmd and rsp, possibly while the new
owner is still building its packet.

For EVENT_DRIVEN requests, this also decrements ndp->pending_req_num one
extra time:

ncsi_free_request() {
    ...
	if (driven && cmd && --ndp->pending_req_num == 0)
		schedule_work(&ndp->work);
    ...
}

Even without slot reuse, can the error path race with the timer callback
running on another CPU? ncsi_request_timeout() clears nr->enabled under
ndp->lock, so the error path's ncsi_free_request() skips
timer_delete_sync():

ncsi_free_request() {
	if (nr->enabled) {
		nr->enabled = false;
		timer_delete_sync(&nr->timer);
	}
    ...
}

The error path then clears nr->cmd and drops the last skb reference,
because dev_queue_xmit() has already consumed the local one. At the same
time, the NETLINK_DRIVEN branch of ncsi_request_timeout() reads nr->cmd
without holding the lock:

	if (nr->flags == NCSI_REQ_FLAG_NETLINK_DRIVEN) {
		if (nr->cmd) {
			/* Find the package */
			cmd = (struct ncsi_cmd_pkt *)
			      skb_network_header(nr->cmd);
			...
			ncsi_send_netlink_timeout(nr, np, nc);

and ncsi_send_netlink_timeout() does:

	net = dev_net(nr->cmd->dev);

Could this lead to a NULL dereference or a use-after-free in timer
softirq context?

The local skb_get() keeps the skb object alive, but it does not protect
nr itself. The lockless nr->enabled check in ncsi_free_request() cannot
tell "never armed" apart from "already fired".

Would it make sense for the error path to settle ownership explicitly?
Some options:

- do not free nr from ncsi_xmit_cmd() once the timer is armed
- let the result of timer_delete() under ndp->lock decide who frees nr
- arm the timer only after a successful transmit

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210042803.3044594-1-xuyuqiabc%40gmail.com
