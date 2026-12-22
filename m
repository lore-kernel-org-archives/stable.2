Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952714;
	b=Z7QfMZHbQU4XQ/eQOKbu2p8/8+oXUUytKXN8rwrwwytXMnuMsXtobFF3B7CWTIa5ShAd
	 QC5TdtNFmBPFQqTXmQAn29BUIXxFhHrmswlKkrMiRx6y8V1x8lJIbG9Ffl/s+U+yeY3YI
	 NO5zRdUDFOMEV3rUIIa/ncbW1AsQsX1B+fEoWpfmTqqT3j9IzszSQ1gVnWxQF5CIsWvGz
	 FgPj0xTa2pKSa8H0yL9LLwTEU/mS7QzCYdFojDlCeds1qJuytGoj7eRqDP7+10gNd28re
	 B50wtSxxXcvH1tk7VzrodH6PCPTzXb94q9x5mUeydPxpdy8w4mM02CFVpg76hrYedFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952714;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dUdA0LaFIewvy8CTiO5u8lREvjEsXkDI4YtjYJJ5seY=;
	b=2mEoTxR5Q3c8A1nGJWTDE7R+L5fcZJLMt7mQvzISwoy/Rw6LD0M5H7QF2H3BQf9yY89X
	 Pk2b4JBzEdRXcyBnZbON2WdzG2A7t7B3IztoVcBZKZsYZo4Vsl9S4QcgKuckjGPCkIwWE
	 C82Nbq4pIrKQsBbEJcquWK3L9/ju6oaPSpYaA3Q5qnXEN2x0MCm6Tzms3IGkl60gFbZXN
	 LgtfniG4EAzRhq26FpbNVkJQgfA7Q/wafC8T4n+OcPwY2iJP+T5L6oqmjAh/fsXcd1E69
	 773T/OIZEguE3j005oJNRDbvZkxlHdONCfg98yP+ToB0Nd9wplhYCkYFO8luaPXSCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+ZzhIg4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A762606A31A;
	Tue, 22 Dec 2026 15:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L+ZzhIg4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B5C1F000DA;
	Tue, 22 Dec 2026 15:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952714;
	bh=dUdA0LaFIewvy8CTiO5u8lREvjEsXkDI4YtjYJJ5seY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L+ZzhIg4xzDXw25IUURYx7dyfAKiKlboeTqmFQRVw5xb7sT6NtfBWB7WYHrtzo2iI
	 0g4ORQPOf5W2g1dIgpuELy3CIn9cygFq5qzDwUhRRd4OFXkU+oMnOBfM0gEU1gE+Gg
	 qlwhF2OgrTxtzvhpxMjMmwjn6fYg6FSHT/cbYwQSF7FBXGqBzeStu8m4ixgUUNqvBN
	 T1Ylee45Pl9hnaOBgz1UiknKsjo/MqnpCTSNi43y1uSKNPTtV0zNWqFhXfQzB9lxk9
	 Qi/JnC419xfV0WGenSu1sypEshoeWVKuMCo63L67G8sZExwdds4BVKar8deFwNQeNN
	 JE9NwxzWFf2Yw==
Subject: Re: [PATCH net v4] net/ncsi: keep the request alive through transmit
From: netdev-bot+sashiko@kernel.org
To: xuyuqiabc@gmail.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gwshan@linux.vnet.ibm.com,
 joel@jms.id.au, lvsr1@lenovo.com, xuyq21@lenovo.com, stable@vger.kernel.org
Date: Tue, 22 Dec 2026 15:18:32 +0000
Message-ID: <179795271276.3133.9119162771811001073@kernel.org>
In-Reply-To: <20261221031700.1017931-1-xuyuqiabc@gmail.com>
References: <20261221031700.1017931-1-xuyuqiabc@gmail.com>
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

Critical: 0 · High: 0 (2) · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch claims that holding rcu_read_lock() in the sender
  means stashed-response processing is covered by device-removal…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but it is a high-
  severity use-after-free.
- [High] This problem wasn't introduced by this patch, but response
  packets are parsed without any bounds check against skb->len or…
- [Medium] ndp->pending_req_num is still reset with lockless plain stores
  ('ndp->pending_req_num = 1;' / '= 8;') in ncsi_suspend_channel(),…

--

net/ncsi: keep the request alive through transmit

This patch adds a refcount to struct ncsi_request so that the request
stays alive across dev_queue_xmit(). The response timer is now armed only
after a successful transmit. An early response that arrives during the
transmit is stashed in nr->rsp, and the sender processes it while holding
an RCU read lock.

Link: https://lore.kernel.org/r/20261216072303.2220069-1-xuyuqiabc@gmail.com/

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
> -	nr->enabled = true;
> -	mod_timer(&nr->timer, jiffies + 1 * HZ);
> +	rcu_read_lock();
> +	skb = skb_get(nr->cmd);
> +	spin_lock_irqsave(&ndp->lock, flags);
> +	nr->xmit = true;
> +	spin_unlock_irqrestore(&ndp->lock, flags);
>  
> -	/* Send NCSI packet */
> -	skb_get(nr->cmd);
> -	ret = dev_queue_xmit(nr->cmd);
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
> +		rcu_read_unlock();
> +		return 0;
> +	}

[Severity: Medium]
Is the RCU argument in this comment accurate? The commit message makes the
same claim: "so deferred processing cannot outlive the network
synchronization performed at device removal".

The only grace period on the removal path is the synchronize_net() inside
dev_remove_pack(), called from ncsi_unregister_dev(). That grace period
waits only for read-side sections that already existed when it started.

Consider this ordering:

1. An RX softirq enters ncsi_rcv_rsp() before synchronize_net() starts. It
   carries a late or duplicate response whose hdr->id matches a slot.

2. A sender (the channel monitor, ncsi_dev_work, or netlink) calls
   rcu_read_lock() in ncsi_xmit_cmd() after the grace period has started.
   It gets that slot and sets nr->xmit = true.

3. RX sees nr->xmit, takes this path, and leaves its read section:

	if (nr->xmit) {
		...
		nr->rsp = skb;
		spin_unlock_irqrestore(&ndp->lock, flags);
		return 0;
	}

4. synchronize_net() returns without waiting for the sender.
   ncsi_unregister_dev() then calls ncsi_remove_package(), which does
   kfree(np) and kfree(nc) right after list_del_rcu().

5. The sender runs ncsi_process_rsp(). The handlers walk ndp->packages
   through ncsi_find_package_and_channel().

Before this patch, response processing always ran inside the RX reader's
section, so dev_remove_pack() did cover it. Senders can still run at this
point because ftgmac100_remove() calls ncsi_unregister_dev() while the
netdev is still registered.

Can the deferred ncsi_process_rsp() call touch an ncsi_package or
ncsi_channel that has already been freed?

> +	refcount_inc(&nr->refs);
> +	mod_timer(&nr->timer, jiffies + HZ);

[Severity: High]
This isn't a bug introduced by this patch, but it is a pre-existing
use-after-free that becomes more visible now that the timer owns a request
reference. Only ncsi_request_timeout() or a successful timer_delete() in
ncsi_rcv_rsp() can drop that reference.

ncsi_unregister_dev() never cancels the per-request timers before freeing
ndp, which embeds requests[256] and every timer_list:

net/ncsi/ncsi-manage.c:ncsi_unregister_dev() {
	dev_remove_pack(&ndp->ptype);
	...
	disable_work_sync(&ndp->work);

	kfree(ndp);
}

ftgmac100_remove() unregisters NCSI before the netdev:

	if (priv->ndev)
		ncsi_unregister_dev(priv->ndev);
	unregister_netdev(netdev);

As a result, the channel monitor and ncsi_dev_work can still send commands
during teardown. After dev_remove_pack(), no response can be delivered for
them.

If a request is still outstanding, ncsi_request_timeout() runs up to a
second after kfree(ndp). It reads nr->flags. For netlink-driven requests
it also dereferences nr->cmd and walks ndp->packages. Then
ncsi_put_request() takes ndp->lock and may call schedule_work(&ndp->work),
all on freed memory. The timer wheel also still links the freed timer_list.
The nr->cmd and nr->rsp skbs are leaked as well.

Should ncsi_unregister_dev() shut down each ndp->requests[i].timer, for
example with timer_shutdown_sync(), and release the references those
timers hold before kfree(ndp)?

> +	spin_unlock_irqrestore(&ndp->lock, flags);
> +	rcu_read_unlock();
>  
> +	ncsi_put_request(nr);
>  	return 0;
>  }
> diff --git a/net/ncsi/ncsi-manage.c b/net/ncsi/ncsi-manage.c
> index c5cf2ca0385c1..5846cd52b5410 100644
> --- a/net/ncsi/ncsi-manage.c
> +++ b/net/ncsi/ncsi-manage.c

[ ... ]

> @@ -387,28 +389,28 @@ struct ncsi_request *ncsi_alloc_request(struct ncsi_dev_priv *ndp,
>  	return nr;
>  }
>  
> -void ncsi_free_request(struct ncsi_request *nr)
> +void ncsi_put_request(struct ncsi_request *nr)
>  {

[ ... ]

> -	nr->used = false;
> +	nr->xmit = false;
>  	driven = !!(nr->flags & NCSI_REQ_FLAG_EVENT_DRIVEN);
> +	if (driven && cmd && !--ndp->pending_req_num)
> +		wake = true;
>  	spin_unlock_irqrestore(&ndp->lock, flags);

[Severity: Medium]
This is a pre-existing issue, but the decrement now happens under
ndp->lock while every reset of the counter is still a plain store without
the lock. ncsi_suspend_channel(), ncsi_configure_channel() and
ncsi_probe_channel() all contain stores like these:

	ndp->pending_req_num = 1;
	...
	ndp->pending_req_num = 8;

ncsi_process_next_channel() calls ncsi_configure_channel() and
ncsi_suspend_channel() directly. The AEN handlers call it from RX softirq.
A store there can race with a locked decrement in ncsi_put_request() on
another CPU, from a completion or timeout of an earlier request.

Can the counter value and the resulting schedule_work() decision be wrong
in that case? The commit message says "concurrent completions cannot lose
an update". That covers two completions racing, but not a reset racing
with a decrement. Taking the lock around the stores alone would also not
help if a stray decrement lands after a reset.

> -	if (driven && cmd && --ndp->pending_req_num == 0)
> +	if (wake)
>  		schedule_work(&ndp->work);

[ ... ]

> diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
> index 84cc8ac0ca2f8..77e20e27c4bc9 100644
> --- a/net/ncsi/ncsi-rsp.c
> +++ b/net/ncsi/ncsi-rsp.c
> @@ -1165,67 +1165,38 @@ static struct ncsi_rsp_handler {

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

[ ... ]

>  	/* Validate the packet */
> -	spin_unlock_irqrestore(&ndp->lock, flags);
>  	payload = nrh->payload;
>  	if (payload < 0)
>  		payload = ntohs(hdr->length);

[Severity: High]
This isn't a bug introduced by this patch, but the response is never
bounds checked against the skb length. ncsi_rcv_rsp() reads hdr->type and
hdr->id from skb_network_header(skb) without calling pskb_may_pull().

The GP, OEM, PLDM, QPNPR, SNPR and GMCMA response types have payload -1.
For those, payload comes from ntohs(hdr->length) and can be as large as
65535.

ncsi_validate_rsp_pkt() compares h->common.length only against that same
value, and then does this:

	pchecksum = (__be32 *)((void *)(h + 1) + ALIGN(payload, 4) - 4);
	if (ntohl(*pchecksum) == 0)
		return 0;

	checksum = ncsi_calculate_checksum((unsigned char *)h,
					   sizeof(*h) + payload - 4);

Can a short ETH_P_NCSI frame that claims a large length make both reads
run up to about 64KiB past the end of the skb data? This code moves into
ncsi_process_rsp(), which can now also run in sender context, and no
length check was added along the way.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221031700.1017931-1-xuyuqiabc%40gmail.com
