Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343606;
	b=hNLcRFjZNl55P5V4AMvN9xN67rYDdOFs/5LXdu1tKzqzCvSQxljlVrVpOnAJQT1SUH4V
	 qAQKt+FEbc1GsHgezuZrkrfZ+lRlv2fOcNQzCTxEwECzhDOQZ1/oajeNhHYVBu/5Wcpr+
	 QlhyN/p8qmP8ZCedRXI04yA4lZIP8c0yCis15HSVC7SKiv8aMuCRra2si/Lvx1YOt1+4E
	 sZiP4hzkONZhj2CIHY+viwcTCw2ddbBgEJWF0eElj0L/idHcvg3pkPgZuJpx/Rb3wN69N
	 Ebqlun25VTHJfoC4vz3lTX8mPPwBO3c0I5Y6F0JytOXY78NYWqQ3S1h6F+Zq9wUjV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343606;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aMp2rqZZLHckQ1qNSeoH7BwzE5dq4PuYTgEidKfLL/Q=;
	b=12jY+UdCnbNfYMfaRsY41kGgXCC6OLq5bGuOUdsPi37dgaYbcPJssBXEBNDpp33yW3Bx
	 A0hQRu3e3upikc4EHpHe6NsdB6nLEs6Me+A1/4q9ry4z48tyr3kTtJJgbCmUhtg6t7glU
	 doSsilro1TvHhdgYwZJbV8FcgR56zxyn84gL4LXILCJCwfrm5ut1MxykqNzYzk1re3tr4
	 dsLBKD3zBVk9sm3p2ilQ4AEcwnX0BBR16rw+hNq3iGptLejnYqtSGPvhlD3LucWK/EhiV
	 +ULHf5Wa9O/pl1JgRepWrr1B+ylrxMMRR+1IeF/LbiI0V5wk+FJG49uXUO+B407cKnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjiGuqtp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09992606A31D;
	Tue, 15 Dec 2026 14:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjiGuqtp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68AC21F00936;
	Tue, 15 Dec 2026 14:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343605;
	bh=aMp2rqZZLHckQ1qNSeoH7BwzE5dq4PuYTgEidKfLL/Q=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JjiGuqtpwYUfL4L0G1CR+HW02rbRWqJ3ZDM6AUl8oYO1JXM27YnCAxbsf94fUDtwq
	 Cci8MS2QcY6QxAB2OeH1rkGYCBiy85JbNXdnPIghQnpRsmTC3Dfad+/ArBTL9N6WI5
	 FMe94VbwB4ydS3flPjOJ1wpkZyHPFI1vsnsPoNoi1tfjF1SOjNYK2Jl46B/ataoYpW
	 BVYtYx9npRmiBvliCqIum9jX6lRIuMRMV8kiWigCCZvCoRvWlLOyB45aY5g6O1QibA
	 K9fcuItTj527uskR5p8KiQEexhPQtIg0GtwS9fyJmWKw3YjJtVQdussky0TZOzythB
	 B15WZ9oHjL/xg==
Subject:
 Re: [PATCH can] can: slcan: use spin_lock_bh() in slcan_transmit_cmd()
From: netdev-bot+sashiko@kernel.org
To: xyangxi5@gmail.com
Cc: dario.binacchi@amarulasolutions.com, mkl@pengutronix.de,
 mailhol.vincent@wanadoo.fr, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 15 Dec 2026 14:06:44 +0000
Message-ID: <179734360494.3133.6938330863832771018@kernel.org>
In-Reply-To: <20261214011807.1295292-1-xyangxi5@gmail.com>
References: <20261214011807.1295292-1-xyangxi5@gmail.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message claims a deadlock that the code cannot
  reach.

--

can: slcan: use spin_lock_bh() in slcan_transmit_cmd()

This commit changes slcan_transmit_cmd() to take sl->lock with
spin_lock_bh() instead of spin_lock(). That matches slcan_transmit() and
slcan_close(), and silences a lockdep irq lock inversion report between
sl->lock and the qdisc xmit lock.

> slcan_transmit_cmd() is called in process context from slcan_netdev_open()
> and slcan_netdev_close(), before netif_stop_queue(), but uses plain
> spin_lock(&sl->lock). If NET_TX_SOFTIRQ interrupts slcan_transmit_cmd() on
> the same CPU and runs slcan_netdev_xmit(), it deadlocks on sl->lock:

[Severity: Medium]
The code change looks fine to me. I'm less sure about the deadlock
described here. Can NET_TX_SOFTIRQ actually reach slcan_netdev_xmit() for
the same device while slcan_transmit_cmd() holds sl->lock?

slcan_transmit_cmd() has only two callers: slcan_netdev_open() (ndo_open)
and slcan_netdev_close() (ndo_stop).

On the open side, __dev_open() calls ndo_open before it attaches the real
qdisc:

net/core/dev.c:__dev_open() {
    ...
	if (!ret && ops->ndo_open)
		ret = ops->ndo_open(dev);
    ...
		dev_activate(dev);
    ...
}

At that point the TX queue is still on noop_qdisc, so sch_direct_xmit()
can't call slcan_netdev_xmit() for this device.

On the close side, __dev_close_many() clears __LINK_STATE_START and
deactivates the qdiscs before it calls ndo_stop:

net/core/dev.c:__dev_close_many() {
    ...
		clear_bit(__LINK_STATE_START, &dev->state);
    ...
	dev_deactivate_many(head, true);
    ...
		if (ops->ndo_stop)
			ops->ndo_stop(dev);
    ...
}

dev_deactivate_many() waits in some_qdisc_is_busy() until the qdisc is
neither running nor __QDISC_STATE_SCHED. So by the time
slcan_netdev_close() sends "C\r", no qdisc xmit for this device should be
running or scheduled.

Every slcan instance gets its lock from the single spin_lock_init() in
slcan_open(), so they all share one lockdep class:

drivers/net/can/slcan/slcan-core.c:slcan_open() {
    ...
	spin_lock_init(&sl->lock);
    ...
}

Lockdep can therefore pair "sl->lock taken with BH enabled during open"
with "sl->lock taken under _xmit_NONE in softirq" even when the two
involve different instances or happen at different times.

Since this carries Fixes: and Cc: stable, could the commit message say
that this fixes a lockdep inversion report rather than a reachable
same-CPU deadlock? Alternatively, could it show a concrete path on a
single instance that deadlocks?

The phrase "before netif_stop_queue()" also seems to apply only to the
close path. In slcan_netdev_open(), the slcan_transmit_cmd() calls come
before netif_start_queue():

drivers/net/can/slcan/slcan-core.c:slcan_netdev_open() {
    ...
			err = slcan_transmit_cmd(sl, "O\r");
    ...
	netif_start_queue(dev);
    ...
}

Could the wording be updated to cover the open case?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214011807.1295292-1-xyangxi5%40gmail.com
