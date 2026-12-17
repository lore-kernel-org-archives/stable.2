Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535544;
	b=qSTmj9um/7j/Wh5j7j+t2q1AVapLlzm2WWdwOP8W4vTbR2KlhLXCKkjHVOvkDRyaYEho
	 u5Hc3hrH5t3HJEBtWZa2GJMO+kSSfMeTZmdqg2LGDWWpY8DLA/w0Jz2VOzEF4EE/cDfU2
	 4f+BPIALTuuu513csOZge0xLUy+xoLr7xaNw5DcIbrh71JzjIJVGoswNv0Gpk9uaiaieq
	 FSYJ1YEx2jIqKTOZEgJ4gRBLQnHkAqL5Quf0ieYjLFgh4hUZ5+X5KwfTNMrATEjEBE2MQ
	 BuUXZkbXnRh/YSelIr9NTikqT5T42oaeqF3W/yWy79eumIHeeVBr21suqeRM5FnBtYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535544;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E0CWYbFx/pSb2Z975hnqrOCY2hZtQ+1fm2GE3Mp3wKs=;
	b=2Y6bUdOwybRHTtqAwJ+d1GwGwk1/RaHsXEp1FZis5omKUhMY8e252pGcwE3qmrsLDoa/
	 +20lvOmXaDyATk2y4AM0O3MHrF1zVbpYD7GIhBGpJxStx2jYI7OD2UoKtlSyNMps2koIq
	 h8HiU9U4go3cmAJ2V/n51TtFqqEBGx0s+dIRCd67gzfCWikki0NNkiLyS4YAm/2G+8Uik
	 qUmtXm3TTsnPCeJKHI7mFVnCifpMq1SttRuNYmxHIufpqhNWCGdILWoeFV0H3v2aeF3WS
	 VBOPCShGf129xVOR97IXVe6TXV7/OqGHc7aT4Dd7+PWfo3ptiT0P8bsioVqwb8I3HUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbDMLIYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3425A606A6A2;
	Thu, 17 Dec 2026 19:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbDMLIYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519DB1F000E7;
	Thu, 17 Dec 2026 19:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535544;
	bh=E0CWYbFx/pSb2Z975hnqrOCY2hZtQ+1fm2GE3Mp3wKs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HbDMLIYUz80KC5r/EpqwhlL/bqawUU7oDOHaSckkteyxS49Gg/fNKrtGUMbWV2Fb3
	 +f6svoQ3mTK78lQNpbmY7C6H1fcZo5XaL4PoNf48WcuN2skZa3rBAkU2C/ZyTkjqTf
	 LoE83NvkP5e4tHS5PsqOOil76KmOMRqL8dSASS5TSOhCuD6Cm9bf8SRKcPaOOc8Z3y
	 sz5O3aBcpJGVCyqj+rFWwmrKzi8FyaHOSjhxMBFNCpibDNgprLCbYeB7vrLLemS+9W
	 nyc1OT1f4nq2fNAIbloax6airRqUp9SqP1UTu9PtaC7qwt3Yz3r2+2KgOUdWLvSzA0
	 eP6mEQ1dU2tKw==
Subject: Re: [PATCH net v3] net/ncsi: keep the request alive through transmit
From: netdev-bot+sashiko@kernel.org
To: xuyuqiabc@gmail.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gwshan@linux.vnet.ibm.com,
 joel@jms.id.au, lvsr1@lenovo.com, xuyq21@lenovo.com, stable@vger.kernel.org
Date: Thu, 17 Dec 2026 19:25:42 +0000
Message-ID: <179753554286.3147.2293022525564440763@kernel.org>
In-Reply-To: <20261216072303.2220069-1-xuyuqiabc@gmail.com>
References: <20261216072303.2220069-1-xuyuqiabc@gmail.com>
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

- [Medium] In ncsi_xmit_cmd() (net/ncsi/ncsi-cmd.c:405-417), when
  dev_queue_xmit() returns a negative errno and timer_delete() returns…

Pre-existing issues:
- [High] ncsi_unregister_dev() (net/ncsi/ncsi-manage.c:1937-1955) frees
  ndp with kfree(ndp) at line 1954.
- [High] ncsi_rcv_rsp() and ncsi_validate_rsp_pkt() (net/ncsi/ncsi-rsp.c)
  never check the received frame length.

--

net/ncsi: keep the request alive through transmit

This patch replaces the used/enabled flags in struct ncsi_request with a
refcount. The sender holds one reference and the response timer holds a
second, and a response or a transmit error claims the timer reference
only if timer_delete() succeeds. The pending_req_num accounting moves
under ndp->lock on the final put.

> diff --git a/net/ncsi/ncsi-cmd.c b/net/ncsi/ncsi-cmd.c
> index b3ff37a181d73..636cce7636602 100644
> --- a/net/ncsi/ncsi-cmd.c
> +++ b/net/ncsi/ncsi-cmd.c

[ ... ]

> @@ -389,20 +392,27 @@ int ncsi_xmit_cmd(struct ncsi_cmd_arg *nca)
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
> +	skb = skb_get(nr->cmd);
> +	spin_lock_irqsave(&ndp->lock, flags);
> +	refcount_inc(&nr->refs);
> +	mod_timer(&nr->timer, jiffies + HZ);
> +	spin_unlock_irqrestore(&ndp->lock, flags);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but
what happens to a pending request timer when the device is torn down?

ncsi_unregister_dev() frees ndp, which embeds requests[] and every
request timer_list. It does not cancel any of the request timers first:

net/ncsi/ncsi-manage.c:ncsi_unregister_dev() {
	dev_remove_pack(&ndp->ptype);
	...
	disable_work_sync(&ndp->work);

	kfree(ndp);
}

With this patch the timer holds its own reference on nr, which keeps
nr->cmd alive. Only the timer callback or a successful timer_delete()
can drop that reference. dev_remove_pack() runs first, so no response
can arrive to cancel the timer.

If a request is still in flight at teardown, can ncsi_request_timeout()
run up to 1s after kfree(ndp)? Examples are a channel monitor GLS, a
netlink command, or a probe to an absent package, which always waits
the full second. The callback would then touch freed memory:

ncsi_request_timeout()
    skb_network_header(nr->cmd)            <- freed nr
    ncsi_find_package_and_channel(ndp,...) <- freed package list
    ncsi_put_request(nr)
        refcount_dec_and_lock_irqsave(&nr->refs, &ndp->lock, &flags)
        schedule_work(&ndp->work)
        consume_skb(cmd)

The timer wheel would also still link the freed timer_list. Any cmd or
rsp skbs still attached at teardown would leak.

ftgmac100_remove() calls ncsi_unregister_dev() before
unregister_netdev(), while the interface may still be up:

drivers/net/ethernet/faraday/ftgmac100.c:ftgmac100_remove() {
	if (priv->ndev)
		ncsi_unregister_dev(priv->ndev);
	unregister_netdev(netdev);
}

Now that the timer owns a reference, would it be enough to call
timer_shutdown_sync() on each request timer before kfree(ndp)? When the
timer was still pending, its reference would also need to be dropped.

>  
> -	/* Send NCSI packet */
> -	skb_get(nr->cmd);
> -	ret = dev_queue_xmit(nr->cmd);
> +	ret = dev_queue_xmit(skb);
>  	if (ret < 0) {
> -		ncsi_free_request(nr);
> -		return ret;
> +		/* If the timer was already claimed, RX or the timeout
> +		 * handler owns completion and will report the outcome.
> +		 */
> +		if (timer_delete(&nr->timer))
> +			ncsi_put_request(nr);
> +		else
> +			ret = 0;

[Severity: Medium]
Can this report success for a command that was never sent?

Every negative return from __dev_queue_xmit() is a drop path (-EINVAL,
-ENOMEM or -ENETDOWN). The skb is freed without being transmitted, so
the Network Controller never sees this command.

If RX won timer_delete() in ncsi_rcv_rsp(), the frame it matched cannot
be a reply to this command. It would have to be a stale or foreign
frame with the same 8-bit IID.

ncsi_rcv_rsp() matches on hdr->id only and picks the handler from the
response's own type. ncsi_validate_rsp_pkt() never compares that type
with nr->cmd. So the stale response's handler has already changed
channel state by the time this path returns 0.

Before this patch the TX error was always returned to the caller. For
example, ncsi_suspend_channel() has this on its error path:

error:
	nd->state = ncsi_dev_state_functional;

With ret forced to 0, ncsi_suspend_channel(), ncsi_configure_channel()
and ncsi_probe_channel() skip their error branches. They continue as if
the dropped command (Select Package, Enable Channel, Set MAC and so on)
had executed.

For netlink-driven requests, userspace can get a successful reply built
from a response that does not belong to its command.

The same applies when the timeout handler claimed the timer. That path
only reports a timeout or advances the state machine, while
ncsi_xmit_cmd() returns 0 for a frame that was dropped.

>  	}
> +	ncsi_put_request(nr);
>  
> -	return 0;
> +	return ret < 0 ? ret : 0;
>  }

[ ... ]

> diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
> index 84cc8ac0ca2f8..43282684cbfea 100644
> --- a/net/ncsi/ncsi-rsp.c
> +++ b/net/ncsi/ncsi-rsp.c
> @@ -1211,18 +1211,19 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
>  	/* Associate with the request */
>  	spin_lock_irqsave(&ndp->lock, flags);
>  	nr = &ndp->requests[hdr->id];
> -	if (!nr->used) {
> +	if (!refcount_read(&nr->refs)) {
>  		spin_unlock_irqrestore(&ndp->lock, flags);
>  		ret = -ENODEV;
>  		goto err_free_skb;
>  	}
>  
> -	nr->rsp = skb;
> -	if (!nr->enabled) {
> +	/* Only the caller that stops the timer owns its reference. */
> +	if (!timer_delete(&nr->timer)) {
>  		spin_unlock_irqrestore(&ndp->lock, flags);
>  		ret = -ENOENT;
> -		goto out;
> +		goto err_free_skb;
>  	}
> +	nr->rsp = skb;
>  
>  	/* Validate the packet */
>  	spin_unlock_irqrestore(&ndp->lock, flags);

[Severity: High]
This isn't a bug introduced by this patch, but since this function is
being reworked: is the received frame length checked anywhere before
ncsi_validate_rsp_pkt() reads the payload and checksum?

Several response types have payload -1 in ncsi_rsp_handlers[]: GP,
OEM, PLDM, QPNPR, SNPR and GMCMA. For these, the payload comes straight
from the wire:

	payload = nrh->payload;
	if (payload < 0)
		payload = ntohs(hdr->length);
	ret = ncsi_validate_rsp_pkt(nr, payload);

The length check in ncsi_validate_rsp_pkt() then compares that value
with itself:

	if (ntohs(h->common.length) != payload) {

The checksum code then reads at offsets derived from it:

	pchecksum = (__be32 *)((void *)(h + 1) + ALIGN(payload, 4) - 4);
	if (ntohl(*pchecksum) == 0)
		return 0;

	checksum = ncsi_calculate_checksum((unsigned char *)h,
					   sizeof(*h) + payload - 4);

There is no skb->len, skb_headlen() or pskb_may_pull() check anywhere
in ncsi-rsp.c. ftgmac100 allocates RX buffers of RX_BUF_SIZE, which is
1536 bytes.

Could a short frame with a large length field read up to about 64KB
past the skb data in RX softirq context? The frame only needs an IID
that matches an outstanding request and must win timer_delete(). Probe
and netlink requests keep their timers pending for up to 1s.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216072303.2220069-1-xuyuqiabc%40gmail.com
