Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173104;
	b=z2LbTJ6yNbFrHQhXVjG9En6OH+ovKI8TZ5q2OvDvNDu0Juz8+0ibSLARzNa35cLfI1GS
	 8Mt9LFFNTtl/AsFiJEpg7rX24R9WKJ2r+6f8BQvbYKgFBrXoqa5Rmu2QKHXO6bqV1GqZO
	 JtZk1elDqM3quiGYpchTw9FDgdtAcp/Qc3V0/lTxiEhkdrstS7qRvCL5TddFaQ4jq0RR0
	 WzCbUugN4N2hX3NmHtKWnrgnnda4DOkwzuzMDcOK1zL8/fdD4MGY7OBmXFitm1U4XzwRl
	 1yxQ4pVAdJurZWXc/qBPMigXkPD0YajG8vz8NqX2RtGnp8YuRu9yYsUskkgQo/g7Kwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173104;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OHGnjA6STzudsz6pFb0HnzLd7vPkRghhpPj6Frg4a1w=;
	b=fshBCpOShusYiPE9CtVi/1QneZPhxB1bqrMdaFt7b3VV6xAmgl0oit5M0dt3a+Hjwuxj
	 YNdZ6e06OUWKQt58CyMYQs//GSalM4h8LjMOGQbpA6M/HMzhZAuyDdjqAhZIp6YSuqEc0
	 AY4+EEAi3b2JW0TvKVcT6MmOrsf+kC2uDYUBNDJHMyF2BH72mDkVmh3CjDC80Otbitzgg
	 XYDIjzAiXWDJmEnMQwS++aCQQk8SndlD8lv1MvXlQxzl8ca5+ycLFriODiIOcWtUcJYvn
	 6dHMIkbpXzBzh79g86EYq8A8hHdTsXJhq+FC5mxVfKDz4Cz07LzfOWi9XqrP0+sxAMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdGCpdiN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E0A606A687;
	Fri, 25 Dec 2026 04:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdGCpdiN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265671F00AE9;
	Fri, 25 Dec 2026 04:31:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798173103;
	bh=OHGnjA6STzudsz6pFb0HnzLd7vPkRghhpPj6Frg4a1w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mdGCpdiNrOubLZj6aKdj76tXMRaljaKFFtlAEWg3E8w2Bg+GL33Dnbg2jOMPSHwy3
	 E+ejcF/lSd2hVqqxE4M0y6y43Rh+IHQ9rzCqrfK4miekjHmHd8Kxb/32b3p7l3oKok
	 taIRfGx5wEQjD0UweKHX3BQRzPxyinrh5B1xfdF3fNAu9+4Csppen606Hv1exFdJyY
	 SFUQlXfqCLB7xm3A1O1tmlFhtyIBepkEGrTqYLtVmNklOAGtueBa3Ion4I3L1EhNJF
	 tPuyUfC83Qzw067283c6EiFnlgXo4rY1ifS0P/4sSzDbzly55di7PpWnfzM3XCM6P7
	 hI7kmNgXsPnMQ==
Subject: Re: [PATCH v4 06/10] can: f81604: Unregister URBs before
 close_candev() and cancelling work
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 04:31:42 +0000
Message-ID: <179817310272.3130.2284060393181044587@kernel.org>
In-Reply-To: <20261223143500.2034586-7-lee@kernel.org>
References: <20261223143500.2034586-7-lee@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 1 (4) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] f81604_close() now kills all URBs while the SJA1000 is still
  in normal mode with interrupts enabled, and enters reset mode only as…
- [Low] The commit message leaves out one of the two teardown bugs this
  patch fixes.
- [Low] The new !netif_running() early-drop branch in f81604_start_xmit()
  frees the skb with kfree_skb().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  peak_usb_ndo_stop() has the same teardown ordering bug.
- [High] This problem wasn't introduced by this patch, but the single
  echo slot priv->can.echo_skb[0] is tested, freed and cleared without a…
- [Medium] This problem wasn't introduced by this patch, but
  f81604_read_int_callback() checks urb->actual_length before…
- [Medium] This problem wasn't introduced by this patch, but
  f81604_start() does not put the controller back into reset mode when…
- [Medium] This problem wasn't introduced by this patch, but a failed
  bus-off restart can leave a running interface that rejects further…
- [Medium] This problem wasn't introduced by this patch, but
  f81604_close() ignores the result of f81604_set_reset_mode().

--

can: f81604: Unregister URBs before close_candev() and cancelling work

This patch reorders f81604_close() so that the anchored URBs are killed before
close_candev() and before clear_reg_work is cancelled. It adds a state_lock
mutex and a closing flag to serialise f81604_set_mode() against open and
close. It also makes f81604_start_xmit() drop frames once the interface is no
longer running.

Closes: https://sashiko.dev/#/bug/linux-43317392-772f-4843-b4cf-d8287de05750

> f81604_close() resets the controller, stops the TX queue, cancels
> priv->clear_reg_work, and calls close_candev() before calling
> f81604_unregister_urbs().  Pending TX and RX URB callbacks can still
> run during teardown, call netif_wake_queue(), or reschedule
> priv->clear_reg_work after cancel_work_sync() has already returned,
> allowing a delayed worker to dereference freed device state after close
> or module unload.

[Severity: Low]
This isn't a bug in the code, but could the changelog also describe the
restart_work re-arm that this patch fixes?

In the old f81604_close(), close_candev() cancelled the CAN core's
restart_work while the interrupt URB was still live. With restart_ms set, this
path in drivers/net/can/usb/f81604.c could then arm it again, and nothing
cancelled it afterwards:

f81604_read_int_callback()
  f81604_handle_can_bus_errors()
    can_bus_off()
      schedule_delayed_work(&priv->restart_work, ...)

That is the reason the URBs have to be killed before close_candev(), but the
message only names priv->clear_reg_work as being re-armed. The restart worker
is mentioned only as a racing worker when justifying state_lock.

The text also refers to "TX and RX URB callbacks" in general, while only the
interrupt-in callback path schedules clear_reg_work.

Would spelling out both orderings help stable backporters keep both of them?

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index e59750c76b01d..6eb06a6028f7f 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c

[ ... ]

> @@ -874,13 +879,24 @@ static int f81604_set_bittiming(struct net_device *dev)
>  
>  static int f81604_set_mode(struct net_device *netdev, enum can_mode mode)
>  {
> +	struct f81604_port_priv *priv = netdev_priv(netdev);
>  	int ret;
>  
>  	switch (mode) {
>  	case CAN_MODE_START:
> -		ret = f81604_start(netdev, false);
> -		if (!ret && netif_queue_stopped(netdev))
> -			netif_wake_queue(netdev);
> +		mutex_lock(&priv->state_lock);
> +		if (priv->closing || !netif_running(netdev)) {
> +			ret = -ENETDOWN;

[Severity: High]
This is a pre-existing issue, but can the restart worker and a failing
bulk-out URB both free the skb in priv->can.echo_skb[0]?

The echo slot is tested, freed and cleared without a lock. In
drivers/net/can/dev/dev.c, can_restart() flushes it before calling
f81604_set_mode(), so state_lock and the closing flag taken here do not cover
that access:

can_restart()
	/* No synchronization needed because the device is bus-off and
	 * no messages can come in or go out.
	 */
	can_flush_echo_skb(dev);
	...
	err = priv->do_set_mode(dev, CAN_MODE_START);

In this driver the bulk-out URB stays live across bus-off. If the device
reports bus-off and later fails that URB with -EPIPE or -EPROTO while the
restart is running, this seems possible:

CPU1                                  CPU2
can_restart()                         f81604_write_bulk_callback()
  can_flush_echo_skb()                  can_free_echo_skb(netdev, 0, NULL)
    kfree_skb(priv->echo_skb[i]);         dev_kfree_skb_any(skb);
    priv->echo_skb[i] = NULL;             priv->echo_skb[idx] = NULL;

Both helpers free the skb before clearing the slot. A malicious or faulty USB
device can influence both events.

f81604_handle_tx() also consumes the same slot through can_get_echo_skb() from
the interrupt URB completion, again without a lock.

Should the driver take a lock around echo slot access, or stop outstanding TX
URBs before the flush?

> +		} else {
> +			ret = f81604_start(netdev, false);
> +			if (!ret) {
> +				if (!netif_running(netdev))
> +					ret = -ENETDOWN;
> +				else if (netif_queue_stopped(netdev))
> +					netif_wake_queue(netdev);
> +			}
> +		}

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens to the CAN state
in f81604_set_mode() when f81604_start(netdev, false) fails part way through a
bus-off restart?

f81604_start() calls f81604_set_reset_mode(), which changes priv->can.state
from CAN_STATE_BUS_OFF to CAN_STATE_STOPPED. If a later step fails, for
example a control transfer in f81604_chipset_init(), the error is returned
without restoring the state.

can_restart() then turns the carrier off, and with restart_ms set to 0 the
next manual restart is rejected in drivers/net/can/dev/dev.c:

can_restart_now()
	if (priv->state != CAN_STATE_BUS_OFF)
		return -EBUSY;

Does recovery then need an interface down/up cycle? Could the bus-off state be
restored when the restart fails?

> +		mutex_unlock(&priv->state_lock);
>  		break;
>  
>  	default:
> @@ -951,6 +967,12 @@ static netdev_tx_t f81604_start_xmit(struct sk_buff *skb,
>  	struct urb *write_urb;
>  	int ret;
>  
> +	if (!netif_running(netdev)) {
> +		kfree_skb(skb);
> +		stats->tx_dropped++;
> +		return NETDEV_TX_OK;
> +	}
> +

[Severity: Low]
Should this new branch in f81604_start_xmit() use dev_kfree_skb_any() instead
of kfree_skb()?

Documentation/networking/netdevices.rst says ndo_start_xmit can be called with
interrupts disabled by netconsole, and include/linux/netdevice.h says
kfree_skb() is not allowed with hardware interrupts disabled.

__netpoll_send_skb() checks netif_running() once and may retry before calling
netpoll_start_xmit(). If the interface starts closing in between, this branch
would be entered with interrupts off.

The next check in the same function, can_dev_dropped_skb(), already frees the
skb with dev_kfree_skb_any().

>  	if (can_dev_dropped_skb(netdev, skb))
>  		return NETDEV_TX_OK;
>  
> @@ -1056,14 +1078,17 @@ static int f81604_get_berr_counter(const struct net_device *netdev,
>  /* Open USB device */
>  static int f81604_open(struct net_device *netdev)
>  {
> +	struct f81604_port_priv *priv = netdev_priv(netdev);
>  	int ret;
>  
>  	ret = open_candev(netdev);
>  	if (ret)
>  		return ret;
>  
> +	mutex_lock(&priv->state_lock);
>  	ret = f81604_start(netdev, true);
>  	if (ret) {
> +		mutex_unlock(&priv->state_lock);
>  		if (ret == -ENODEV)
>  			netif_device_detach(netdev);
>  

[Severity: Medium]
This is a pre-existing issue, but can the controller be left active on the CAN
bus when f81604_set_normal_mode() fails inside f81604_start()?

f81604_set_normal_mode() clears MOD.RM, reads MOD back and then writes IER,
each as a separate USB control transfer. If the MOD write takes effect and a
later transfer fails, the unwind in f81604_start() only does software cleanup:

	ret = f81604_set_normal_mode(priv);
	if (ret) {
		if (register_urbs) {
			f81604_unregister_urbs(priv);
			cancel_work_sync(&priv->clear_reg_work);
			priv->clear_flags = 0;
		}
		return ret;
	}

f81604_open() then calls close_candev() and returns the error, and ndo_stop is
not called after a failed ndo_open.

If the IER write is the one that failed, priv->can.state has also already been
set to CAN_STATE_ERROR_ACTIVE.

Would it make sense to call f81604_set_reset_mode() in this error path?

[ ... ]

> @@ -1080,13 +1108,17 @@ static int f81604_close(struct net_device *netdev)
>  {
>  	struct f81604_port_priv *priv = netdev_priv(netdev);
>  
> -	f81604_set_reset_mode(priv);
> -
> -	netif_stop_queue(netdev);
> -	cancel_work_sync(&priv->clear_reg_work);
> -	close_candev(netdev);
> +	mutex_lock(&priv->state_lock);
> +	priv->closing = true;
> +	mutex_unlock(&priv->state_lock);
>  
> +	netif_tx_disable(netdev);
>  	f81604_unregister_urbs(priv);

[Severity: Medium]
Does removing the initial f81604_set_reset_mode() call from f81604_close()
leave the SJA1000 on the bus with no URB to service it?

The old code reset the controller first. Now all URBs are killed here while
the chip is still in normal mode with interrupts enabled, and reset mode is
entered only as the last step.

In between, unless it is in listen-only mode, the controller acknowledges
frames that the host will never read.

It may also still transmit a frame it has already accepted. TX completion is
accounted for in f81604_handle_tx() from the interrupt URB, which is dead by
then, while close_candev()->can_flush_echo_skb() has counted that frame as
dropped and aborted.

The window is usually short, but cancel_work_sync() can wait for
f81604_clear_reg_work(), which issues up to three USB control transfers.

The v4 notes describe the initial reset as redundant, but it stopped the event
source before its consumers were removed. Could f81604_set_reset_mode() be
called before f81604_unregister_urbs(), and again at the end to cover a racing
restart worker?

[Severity: Medium]
This isn't a bug introduced by this patch, but should
f81604_read_int_callback() check urb->status before urb->actual_length?

An interrupt URB that completes with an error and no data takes the
short-length path and never reaches the cases that are meant to return:

	if (urb->actual_length < sizeof(*data)) {
		netdev_warn(netdev, "%s: short int URB: %u < %zu\n",
			    __func__, urb->actual_length, sizeof(*data));
		goto resubmit_urb;
	}

	switch (urb->status) {
	...
	case -ENOENT:
	case -EPIPE:
	case -EPROTO:
	case -ESHUTDOWN:
		return;

When f81604_unregister_urbs() kills an idle interrupt URB here, this logs a
short int URB warning followed by a failed to resubmit int urb error. The
resubmit itself fails because the URB is being killed.

After an error such as -EPROTO on unplug, the URB is resubmitted repeatedly
until disconnect, with log output that is not ratelimited.

f81604_read_bulk_callback() already checks the status first.

> +	close_candev(netdev);

[Severity: High]
This is a pre-existing issue in a different driver, but does
peak_usb_ndo_stop() in drivers/net/can/usb/peak_usb/pcan_usb_core.c need the
same reordering?

It calls close_candev() before killing the URBs:

peak_usb_ndo_stop()
	dev->state &= ~PCAN_USB_STATE_STARTED;
	netif_stop_queue(netdev);

	close_candev(netdev);

	dev->can.state = CAN_STATE_STOPPED;

	/* unlink all pending urbs and free used memory */
	peak_usb_unlink_all_urbs(dev);

peak_usb_read_bulk_callback() tests PCAN_USB_STATE_STARTED only once, so an RX
completion already past that test can still reach can_bus_off() through
dev_decode_buf(), for example in pcan_usb_decode_error().

If restart_ms is set, that arms restart_work after close_candev() has
cancelled it, and peak_usb_unlink_all_urbs() does not cancel it again.

When the interface goes down as part of peak_usb_disconnect(), free_candev()
follows unregister_candev(). Can the delayed work then run can_restart() on a
freed net_device?

Could a follow-up patch kill the URBs before calling close_candev() there?

> +	cancel_work_sync(&priv->clear_reg_work);
> +	priv->clear_flags = 0;
> +	netif_tx_disable(netdev);
> +	f81604_set_reset_mode(priv);

[Severity: Medium]
This isn't a bug introduced by this patch, but what happens if
f81604_set_reset_mode() fails here in f81604_close()? The return value is
discarded, as it was before.

The helper returns immediately if the IER write fails, so the MOD.RM write
that takes the controller off the bus is never attempted:

f81604_set_reset_mode()
	/* disable interrupts */
	ret = f81604_sja1000_write(priv, F81604_SJA1000_IER,
				   F81604_SJA1000_IRQ_OFF);
	if (ret)
		return ret;

It can also return -EPERM without logging anything once its retries run out.

In either case the port may stay active on the bus after the interface is
down. priv->can.state also keeps its old running value, which can_fill_info()
still reports to userspace.

Could the MOD.RM write be attempted even when the IER write fails, and a
failed reset be logged?

>  
>  	return 0;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223143500.2034586-1-lee%40kernel.org
