Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343492;
	b=fsm84b/avxawCXMmhkZRtzy78gvXRPMjrThUKKeFJ/lq2DMCKmaTHg3QwsHVOk2EdpZe
	 CCEz8vhVBCzB5rcl2sxT1+Icb8bBntYa3c5PHopKxZ3BYWI8GuImpGaFph29ZHnQcIpjX
	 2+9ravsgq/0r5kdzwzM10gXWdHBUPxgcUbYO9PEqgZrN6BGn0vH3PUVUNNnHVjt5l13RX
	 eidhjPpMU5WUMkbut+OQezE+/BnJinDNJ0GfOJjHjqU9KxARZBS14PcNUpIMVl5tfFy6G
	 c8u0EjhCH2Z7sftwyQIvX1kfxasTrkhW9jj6lk6K5x+IhFT4gs0OP5gkhu7I5Zn2YfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343492;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pnKUQ6AkVcvWek3RIctNY1fdRwnjY5fPGpOV61lIXYY=;
	b=o1NIvY9xtTg33/ASdfKwvU5tf9a+WosFUXkUuAaGCuT0Z050teHH1m+y32SkcPkaQuy7
	 qsj/AlOJ0DoVL7pzf8x/uJ968P+TdMY34q/V3P23O6WAf3+V58bYSxu7qs6mndXiTozpo
	 pljhgKNSTDw4Xp/GrCKtFAi+eT9vgEBX5Z58XJPthNVIl5B4c446+iatCRGfCBgG8ZJd/
	 s0XD9n6QPhg28gPt75XldCQxR3MHUtAXS9x7ClVTrz8e2AMbT9g3QO+Uom91+BTBoaWOg
	 kfwcTeTkKUAY5gJ1d558v5GA48JQBoB3UpZnv5Y3QP8cdJ+RHm3f6teQIiF6CC7c3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXdhHoea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46970606A31F;
	Tue, 15 Dec 2026 14:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXdhHoea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9076D1F00936;
	Tue, 15 Dec 2026 14:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343492;
	bh=pnKUQ6AkVcvWek3RIctNY1fdRwnjY5fPGpOV61lIXYY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VXdhHoeasXRWN8V6gDdXuDKAfGbt++6/HjxLuVGnUjtjAtyRUTh3nY1BWuh6rBrka
	 vsUOATsJA/F9+OwaZXxjVhO4tw09FEDSkG/rSZHfDx6M8gY0AJhTTywDISm8rONBP6
	 PbQBNyXHlGzu2NTDMXb6tCkNfdNdry0UFPV1IvErYlV+ubsYDXrhZuWHsAjY9pHsjx
	 KHNY4YDkHAK3PS2BoqCij+mniADgsgVRu6SGIoxtj4rAV81/eDkrARmjxnMYKgcfAa
	 /VxmsLP8bLKrrxtm5xSWj9r1E48ttUhl7ACCAIwW/Jntfk+2iaX1NAhunTU3kQd3lI
	 ix8iKN0vB5xsQ==
Subject: Re: [PATCH net 1/4] ovpn: avoid nesting TCP transport socket locks
From: netdev-bot+sashiko@kernel.org
To: antonio@openvpn.net
Cc: netdev@vger.kernel.org, sd@queasysnail.net, kuba@kernel.org,
 pabeni@redhat.com, davem@davemloft.net, edumazet@google.com,
 andrew+netdev@lunn.ch, ralf@mandelbit.com, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 14:04:51 +0000
Message-ID: <179734349113.3136.5964409863897138949@kernel.org>
In-Reply-To: <20261214135827.1480856-2-antonio@openvpn.net>
References: <20261214135827.1480856-2-antonio@openvpn.net>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The patch makes ovpn_tcp_send_skb()
  (drivers/net/ovpn/tcp.c:416-421) queue new packets behind anything…

--

ovpn: avoid nesting TCP transport socket locks

This patch replaces the nested spin_lock in ovpn_tcp_send_skb() with
spin_trylock(). When the socket spinlock is busy, transmission is handed
to the TX worker. out_queue becomes a generic deferred TX queue with its
own lock, and new packets are queued behind deferred ones to keep
ordering.

Closes: https://lore.kernel.org/openvpn-devel/auJj5Ld6uMjPb2eS@fliwatuet.svr02.mucip.net/

> diff --git a/drivers/net/ovpn/tcp.c b/drivers/net/ovpn/tcp.c
> index 8fe8a8e750a40..36f3ff237990d 100644
> --- a/drivers/net/ovpn/tcp.c
> +++ b/drivers/net/ovpn/tcp.c

[ ... ]

> -void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct sock *sk,
> +void ovpn_tcp_send_skb(struct ovpn_peer *peer, struct ovpn_socket *sock,
>  		       struct sk_buff *skb)
>  {
> +	struct sock *sk = sock->sk;
>  	u16 len = skb->len;
>
>  	*(__be16 *)__skb_push(skb, sizeof(u16)) = htons(len);
>
> -	spin_lock_nested(&sk->sk_lock.slock, OVPN_TCP_DEPTH_NESTING);
> +	/* we may be called while a transport socket spinlock is held (even
> +	 * this same one): never spin, defer to the worker instead
> +	 */
> +	if (!spin_trylock(&sk->sk_lock.slock)) {
> +		if (ovpn_tcp_enqueue(peer, skb))
> +			queue_work(ovpn_wq, &sock->tcp_tx_work);
> +		return;
> +	}

[ ... ]

>  	if (sock_owned_by_user(sk)) {
> -		if (skb_queue_len(&peer->tcp.out_queue) >=
> -		    READ_ONCE(net_hotdata.max_backlog)) {
> -			ovpn_dev_dstats_tx_dropped(peer->ovpn->dev);
> -			kfree_skb(skb);
> -			goto unlock;
> +		/* flushed by ovpn_tcp_release() */
> +		ovpn_tcp_enqueue(peer, skb);
> +	} else if (!skb_queue_empty_lockless(&peer->tcp.out_queue)) {
> +		/* preserve ordering with deferred packets and drain them here */
> +		if (ovpn_tcp_enqueue(peer, skb)) {
> +			ovpn_tcp_send_sock(peer, sk);
> +			ovpn_tcp_flush_queue(peer, sk);
>  		}

[Severity: Low]
Does ovpn_tcp_sendmsg() also need to respect this ordering rule?

The commit message says "New packets are queued behind deferred ones to
keep ordering". However, the other direct caller of
ovpn_tcp_send_sock_skb() only checks out_msg.skb and never looks at
out_queue:

drivers/net/ovpn/tcp.c:ovpn_tcp_sendmsg() {
    lock_sock(sk);
    ...
	if (peer->tcp.out_msg.skb) {
		ret = -EAGAIN;
		goto peer_free;
	}
    ...
	ovpn_skb_cb(skb)->nosignal = msg->msg_flags & MSG_NOSIGNAL;
	ovpn_tcp_send_sock_skb(peer, sk, skb);
    ...
}

Before this patch, out_queue could only fill while the socket was owned
by user. The owner's release_sock()->ovpn_tcp_release() emptied it before
dropping ownership, so sendmsg always found an empty queue.

With the new trylock failure path above, out_queue can be non-empty while
nobody owns the socket. For example:

CPU A
  tcp_v4_rcv() holds sk->sk_lock.slock

CPU B
  ovpn_encrypt_post()->ovpn_tcp_send_skb()
    spin_trylock() fails
    ovpn_tcp_enqueue(), queue_work()

CPU A drops the slock, and before the worker runs:

userspace
  sendmsg()->ovpn_tcp_sendmsg()
    lock_sock()
    out_msg.skb == NULL, so ovpn_tcp_send_sock_skb() sends directly
  release_sock()->ovpn_tcp_release()->ovpn_tcp_flush_queue()
    the older deferred data packets go out afterwards

In that case, wouldn't the userspace control packet go on the wire ahead
of data packets that were deferred earlier?

I couldn't find any harm beyond the reordering itself. Each packet keeps
its own length prefix, and control and data use separate packet-ID
spaces. Still, the code doesn't match the ordering claim in the comment
and the commit message.

Would it make sense for ovpn_tcp_sendmsg() to drain out_queue, or to
append to it, before sending?

>  	} else {
>  		ovpn_tcp_send_sock_skb(peer, sk, skb);
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214135827.1480856-2-antonio%40openvpn.net
