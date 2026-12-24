Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144559;
	b=nD515Zg+NsuAvqIND91lj6zf0ttQ8tKzvxzmb3+weINOOfcqotq/ALAkAWDJsWCEr1Dm
	 ldEAyDa7e6OCMw4eQEvVY/BEK6QKo4rNMeODS3KTvS6oyku7j6u+jWCdMVJPDU1TRS64H
	 1XjZ2RdvqNg+ONSfs74R2s3WkVNLSuGJS7ZWGeRK9ntWBOTfzvAtLR64uaQHqXe4g+vgg
	 rXcwHHW05w3R3V+vZLjMM+VycsjTiu8fg1Y71PGm7q/m0Qh/GBG2YFVPccIyO4oH77p3G
	 fp3D9iobUldtGAXVAYaospkUzK/KprfLeuFy2K14yF4a0B6OXVLZKv0pHQPwBYVVUnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144559;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+8QCZ/swF+/XrnVCStO+11ragr4yhdM54BdaE+1Cjto=;
	b=R9VLM5Ww+k1aBPrqb5fZSMoNhIdKfwJXGGjQjy9sQLSRGGu1mIzP2s77aCrQo7VOzuZG
	 XT6RF2lUPnB8G8znUKJZuRni0ud7od9tqZ6EQI0fwriNho9A8pohTtsfiKOPqXdppdy+2
	 qa7Be74Sds09B42WoEbiECt2j6jhETTimsnKS8o4q9HYiDsWPtvckAOhF6MplDSdXOvDD
	 yZJnDctv3S1WbzSjE4FJfbNBuTjEjVC2eTMD0HIKDm0FZZOg6byK7m2GvuBdQgrC/B6A5
	 srXh16CemzJHJZTlImo/y/RpL6fN9BO34iFAqYn95fYFALV7zGavGkveCNq0AypD7UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4vibgSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654EC606A33C;
	Thu, 24 Dec 2026 20:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4vibgSA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A981B1F000D9;
	Thu, 24 Dec 2026 20:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144559;
	bh=+8QCZ/swF+/XrnVCStO+11ragr4yhdM54BdaE+1Cjto=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=X4vibgSAF7fd/R/C07PVZI8ZbCWrVB9AB+rI8eXZxGIiTrsw+tjBQFpuTCK8x7xt0
	 b7BXVVDTiqBcErtKtQowlq5A4oBrvnGL3GQlSxP5Xh0Ioi8Dp5bmnlr/VHd0U+8tXv
	 DvBb6HukSK4hGPa1GYr/o1CQpR2QEJPT3ToxNhF0V0qojR33u0KZCrhx9rjsGXjSK1
	 gWKn6BEYMYM/14C06XEC5c3AdaIxPNP6l1YRhE62pXzuRWTa74W2a7O9qY2wWhEjmX
	 iXBhNGS+p9Dwv2urkMOewRKHrLffm/u+cc97n+k3U5XbUQO+V4zml2tPs4GpZRydaV
	 7HL2yfpaMywkA==
Subject: Re: [PATCH 1/2] lapb: orphan skbs in lapb_data_request to prevent UAF
From: netdev-bot+sashiko@kernel.org
To: sid753855@gmail.com
Cc: ms@dev.tdt.de, linux-x25@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 20:35:58 +0000
Message-ID: <179814455824.179043.868567742798415031@kernel.org>
In-Reply-To: <20261221143411.1737-2-sid753855@gmail.com>
References: <20261221143411.1737-2-sid753855@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes the symptom in LAPB, not the root cause in X.25,
  so the use-after-free it claims to close can still happen.
- [Medium] The early skb_orphan() in lapb_data_request()
  (net/lapb/lapb_iface.c:387) releases the sender's sk_wmem_alloc charge…
- [Low] lapb_data_request() now orphans every skb before
  skb_queue_tail(&lapb->write_queue, skb)…

--

lapb: orphan skbs in lapb_data_request to prevent UAF

This adds skb_orphan() in lapb_data_request() before the skb is queued on
lapb->write_queue. Skbs later held on the LAPB ack_queue then no longer
carry a sock_wfree destructor. The goal is to fix a slab-use-after-free in
sock_inode_cache that happens when an X.25 socket is closed before the LAPB
ack arrives.

> diff --git a/net/lapb/lapb_iface.c b/net/lapb/lapb_iface.c
> index 670e0859a3e62..6153219a5511e 100644
> --- a/net/lapb/lapb_iface.c
> +++ b/net/lapb/lapb_iface.c
> @@ -378,6 +378,13 @@ int lapb_data_request(struct net_device *dev, struct sk_buff *skb)
>  	if (lapb->state != LAPB_STATE_3 && lapb->state != LAPB_STATE_4)
>  		goto out_put;
>  
> +	/*
> +	 * Orphan the skb so that its destructor (e.g., sock_wfree) is not
> +	 * called when LAPB frees acknowledged frames in lapb_frames_acked().
> +	 * Without this, the socket may be freed before the LAPB ack arrives,
> +	 * leading to a use-after-free in sock_def_write_space().
> +	 */
> +	skb_orphan(skb);
>  	skb_queue_tail(&lapb->write_queue, skb);

[Severity: High]
Does this fully close the use-after-free described in the commit message?

The object reported in sock_inode_cache looks like the struct socket (and
its embedded socket_wq), not the struct sock. In x25_release(), the
X25_STATE_0/X25_STATE_2 and X25_STATE_5 cases jump past the only
sock_orphan() call:

net/x25/af_x25.c:x25_release() {
    ...
	case X25_STATE_0:
	case X25_STATE_2:
		x25_disconnect(sk, 0, 0, 0);
		__x25_destroy_socket(sk);
		goto out;
    ...
	case X25_STATE_5:
		x25_write_internal(sk, X25_CLEAR_REQUEST);
		x25_disconnect(sk, 0, 0, 0);
		__x25_destroy_socket(sk);
		goto out;
	}

	sock_orphan(sk);
out:
    ...
}

While sk_has_allocations() is true, __x25_destroy_socket() keeps the sock
alive, but it never clears sk->sk_wq. So sk->sk_wq still points into the
struct socket, which is freed after ->release() returns.

X.25 clones are still charged to the socket before they reach LAPB:

net/x25/x25_out.c:x25_kick() {
    ...
		skb_set_owner_w(skbn, sk);
    ...
}

These clones go through x25_send_frame()->dev_queue_xmit(). They can sit
in the qdisc of the ARPHRD_X25 device, because lapbeth_setup() does not
set IFF_NO_QUEUE.

Suppose the peer sends a clear request, which moves the socket to
X25_STATE_0, and the user then closes the socket while such a clone is
still in the qdisc. What happens when the clone is dequeued?

If LAPB is connected, wouldn't the new skb_orphan() here run
sock_wfree()->sock_def_write_space()->rcu_dereference(sk->sk_wq) on freed
memory? That would make this line the new use-after-free site.

If LAPB is not connected, lapbeth_xmit() and the hdlc_x25 x25_xmit() free
the skb while it is still owned:

drivers/net/wan/lapbether.c:lapbeth_xmit() {
    ...
drop:
	kfree_skb(skb);
    ...
}

drivers/net/wan/hdlc_x25.c:x25_xmit() {
    ...
		result = lapb_data_request(dev, skb);
		if (result != LAPB_OK)
			dev_kfree_skb(skb);
    ...
}

skb_queue_purge(&nb->queue) in x25_link_terminated() is another
destructor path outside LAPB. It is a weaker path, since the neighbour
state transitions also call x25_kill_by_neigh().

The later patch in the series, "x25: re-validate neighbour and state after
release_sock in sendmsg", only changes x25_sendmsg(). This gap is still
there after the full series.

Would it be better to orphan the sock on every x25_release() path, or
inside __x25_destroy_socket(), rather than orphaning in the LAPB layer?

[Severity: Medium]
Can this let lapb->write_queue grow without limit?

skb_orphan() drops the sender's sk_wmem_alloc charge as soon as the frame
enters LAPB. lapb_data_request() queues the frame unconditionally in
LAPB_STATE_3/4. lapb_kick() only drains the queue while the peer is not
RX busy and the window is open:

net/lapb/lapb_out.c:lapb_kick() {
    ...
	if (!(lapb->condition & LAPB_PEER_RX_BUSY_CONDITION) &&
	    start != end && skb_peek(&lapb->write_queue)) {
    ...
}

lapbeth_xmit() and the hdlc_x25 x25_xmit() always return NETDEV_TX_OK and
never call netif_stop_queue(). The qdisc therefore drains straight into
write_queue.

Before this patch, an skb from a non-X.25 sender such as packet_snd()
stayed charged to its socket until LAPB freed it after the ack. Once
sk_sndbuf was reached, sock_alloc_send_skb() would block or return
-EAGAIN. That charge was the only bound on write_queue.

Now the charge is dropped early. An AF_PACKET writer with CAP_NET_RAW on a
lapbether or hdlc-x25 device is never throttled when the link drains
slower than it writes. Examples are a slow serial line, a closed LAPB
window, or a peer that keeps signalling receiver not ready.

X.25 sockets stay bounded, since their original skbs remain charged on
x25->ack_queue.

If the skbs are orphaned here, is some other limit needed on write_queue?

[Severity: Low]
This isn't a bug, but now that every write_queue skb is orphaned here, can
the ownership propagation in lapb_kick() still be reached?

net/lapb/lapb_out.c:lapb_kick() {
    ...
			if (skb->sk)
				skb_set_owner_w(skbn, skb->sk);
    ...
}

The only other producer for write_queue is lapb_requeue_frames(). It moves
skbs back from ack_queue, and those skbs originally came from write_queue.
So skb->sk should always be NULL in this branch.

Should this branch be removed, so that the two sites agree that LAPB skbs
never carry socket ownership? Keeping it also hides the fact that the
transmitted copies no longer have wmem accounting.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221143411.1737-1-sid753855%40gmail.com
