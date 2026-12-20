Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747440;
	b=WvYpT6vP8M4bVHm3OcvunXaL/pr9Z6W6kMtFw5Wf820/t9T6YHWITtdDyMTqdr3TqE6N
	 PNDR9QEXxvlY41pK73q/dIPwc/LteoGgprxdoY2D0IJIZJL2iIvfDYX8emVIi78zehuuq
	 vDEAv0LpMzWGtgJBsIzWTYk50W3tOxX/I/U9xHq8nhY8dYcVNKNVJKCoiOT7XtSUDQUvU
	 v02cNm9sptRK0RvaLJzCkaWuw3GjoDKWgG6cq2pS6BVXnY27zZbLP8ccbaSSeUoKhMpss
	 lVzw6w7a3D77rwa86F9DQyO/szeo1vbTRARJl89+RI9q2LWiOZF0fI784bQenWgp1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747440;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G1B0SWLqfwD7ZkCnW09WhDQDqmxCJ9hmozajRnIiz9s=;
	b=jL8O+7W8Mm5H6X+t0irbwoaTFaQu+bvzOUALAIHDo/GV5kQZjX4HGcFMy2iWladCJbjX
	 k1nsaScQwzHK+HmUMltoVqiCUgFT0/ci13Mr4SBd13wA3HalXMYx7zQG0ZlYw/ytAiCxP
	 WKIkialX3zRy7/5irgxyYppVLsn8G1hn7XLg943EpvuQTKPsnlObB+WMEizaGwBsdsGOK
	 m6NycDRt6P876vg6qoYVC2n5JxMcbcuFy6X8+MFVNiXeCqVJJziacOG47rPW1D11v0vKv
	 rmLCnw8dwp6raqez4Q89P1VDTTWwcppY82GGGU0ZjjevubY/TrrXDlG2ElDsdt9WtIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STgjcZmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E61606A335;
	Sun, 20 Dec 2026 06:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STgjcZmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442631F000D9;
	Sun, 20 Dec 2026 06:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747440;
	bh=G1B0SWLqfwD7ZkCnW09WhDQDqmxCJ9hmozajRnIiz9s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=STgjcZmnhnAzbwMhz8lH3wFsrzjAlZvJEsPThF9zDk819SW+qI+gBVkljPFk2HPcp
	 Me3taq+0hl9lKJoO3C5YGQIA6PHzLuFwlOtIwPHCGd5ijBDrEDtzuTQq39e3rFJYSa
	 mkultbEyMweb/TfAtxVb2KP1sQwrBZuQ0CIWUR9oK1c599Hy/eBYBzWh5Dt6t7e7ID
	 zLNHCXc4xdLcerc0It9Nnc6HluuASy4wdwUOhU/fWcngKb3ULW4yYeGCXVA4iUqwew
	 ot/DrWWixsc/zELWwstnthW/wNWqpMPopE8t7Wr3E5j9UISaA7OzwsJ5JZ/o3YTmB/
	 bVSDqGVNAhoUQ==
Subject:
 Re: [PATCH net-next 6/8] can: bcm: Document cyclic transmission failures
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org,
 byu@xidian.edu.cn, wencheng@xidian.edu.cn
Date: Sun, 20 Dec 2026 06:17:18 +0000
Message-ID: <179774743878.3144.17122981064166069681@kernel.org>
In-Reply-To: <20261218111320.787409-7-mkl@pengutronix.de>
References: <20261218111320.787409-7-mkl@pengutronix.de>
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

- [Low] The new paragraph in Documentation/networking/can.rst (lines
  895-902) makes three claims about any CAN frame that 'cannot be passed…
- [Low] The new can.rst paragraph says that when a frame cannot be passed
  to the configured interface, 'The transmission sequence continues as…
- [Low] The new can.rst paragraph gives 'the interface being down' as an
  example of a failure that 'is not reported to user space'.

--

can: bcm: Document cyclic transmission failures

This commit adds text to the broadcast manager documentation. The text
says that a CAN frame which cannot be passed to the network interface is
not reported to user space, and that the cyclic schedule continues
anyway: the frame is not retried, the timing is unchanged and count is
still decremented. It concludes that TX_EXPIRED with TX_COUNTEVT only
means the transmissions were processed, not that they were sent.

Link: https://patch.msgid.link/75785AF83A9D9B09+20261118091938.3365557-1-raoxu@uniontech.com

> diff --git a/Documentation/networking/can.rst b/Documentation/networking/can.rst
> index 51bc70748f753..d6289851fc4a0 100644
> --- a/Documentation/networking/can.rst
> +++ b/Documentation/networking/can.rst
> @@ -892,6 +892,15 @@ only one timer is needed 'count' is set to zero and only 'ival2' is used.
>  When SET_TIMER and START_TIMER flag were set the timers are activated.
>  The timer values can be altered at runtime when only SET_TIMER is set.
>  
> +If a CAN frame cannot be passed to the configured CAN network interface
> +(e.g. due to a full transmit queue or the interface being down), this
> +failure is not reported to user space. The transmission sequence

[Severity: Low]
Is "the interface being down ... not reported to user space" correct for
bound sockets?

For a socket bound with connect(), bcm_notify() does report it:

net/can/bcm.c:bcm_notify() {
    ...
	case NETDEV_DOWN:
		if (READ_ONCE(bo->bound) &&
		    READ_ONCE(bo->ifindex) == dev->ifindex) {
			sk->sk_err = ENETDOWN;
			if (!sock_flag(sk, SOCK_DEAD))
				sk_error_report(sk);
		}
    ...
}

The application sees POLLERR, and the next socket call returns -ENETDOWN.

The statement does hold in three cases:

- per frame, since the -ENETDOWN that can_send() returns in bcm_can_tx()
  only affects the tx stats
- for unbound sockets that pass the ifindex via sendto()
- for an interface that is already down when TX_SETUP is issued

Could the wording be narrowed, so applications don't ignore an error the
kernel actually delivers?

> +continues as configured: the frame is not retried by the broadcast
> +manager, the timing remains unchanged, and a non-zero ``count`` is
> +decremented anyway. Therefore, a ``TX_EXPIRED`` notification (requested

[Severity: Low]
Does this hold for every way bcm_can_tx() can fail to hand the frame to
the interface?

bcm_can_tx() only updates currframe and count after it has called
can_send(), whatever can_send() returns:

net/can/bcm.c:bcm_can_tx() {
    ...
	err = can_send(skb, 1);
    ...
	if (!cyclic || op->currframe == idx) {
		op->currframe++;
    ...
		if (op->count > 0)
			op->count--;
	}

	spin_unlock_bh(&op->bcm_tx_lock);
out:
	dev_put(dev);
}

Three earlier exits skip that update:

	dev = dev_get_by_index(sock_net(op->sk), op->ifindex);
	if (!dev) {
		/* RFC: should this bcm_op remove itself here? */
		return;
	}

	skb = alloc_skb(op->cfsiz, gfp_any());
	if (!skb)
		goto out;

	csx = can_skb_ext_add(skb);
	if (!csx) {
		kfree_skb(skb);
		goto out;
	}

On these paths currframe does not advance and count is not decremented.
bcm_tx_timeout_handler() then sees a non-zero count and does not send
TX_EXPIRED. bcm_tx_set_expiry() also keeps selecting kt_ival1:

	if (op->kt_ival1 && op->count)
		ival = op->kt_ival1;

So the next expiry sends the same frame again and count is not consumed.
Each such failure delays the end of the ival1 phase, and TX_EXPIRED, by
one interval. That seems to contradict "not retried", "the timing remains
unchanged" and "decremented anyway".

The alloc_skb() failure can happen under memory pressure, since this runs
in hrtimer softirq context with GFP_ATOMIC. The dev_get_by_index() failure
can happen while the tx_op timer is still armed, in the window between
unlist_netdevice() and the NETDEV_UNREGISTER notifier.

The later commit "can: bcm: add TX_TIMER_FORWARD for phase stable cyclic
transmissions" renames bcm_tx_set_expiry() to bcm_tx_get_ival() but keeps
the same logic. The rest of the series changes neither this paragraph nor
the bookkeeping in bcm_can_tx().

Should the text cover only can_send() errors? Or should bcm_can_tx()
update currframe and count on all of its failure paths?

> +with ``TX_COUNTEVT``) only indicates that the ``count`` transmissions
> +at ``ival1`` have been processed, not that they were successfully sent.

[Severity: Low]
What happens here when the configured interface is unregistered?

The paragraph says the sequence "continues as configured" and that
TX_EXPIRED arrives once the count transmissions have been processed.
However, on NETDEV_UNREGISTER, bcm_notify() stops the tx_op for good:

net/can/bcm.c:bcm_notify() {
    ...
		list_for_each_entry(op, &bo->tx_ops, list)
			if (op->ifindex == dev->ifindex)
				hrtimer_cancel(&op->timer);
    ...
}

The remaining count is never processed and TX_EXPIRED is never sent.
Bound sockets get sk_err = ENODEV. Unbound sockets that passed the ifindex
via sendto() get no notification at all.

An application that waits for TX_EXPIRED to mark the end of the ival1
phase could wait forever, for example after a USB CAN adapter is
unplugged. Should this case be documented here too? Later patches in the
series don't cover it either.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218111320.787409-2-mkl%40pengutronix.de
