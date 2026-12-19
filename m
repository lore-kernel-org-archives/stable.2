Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656461;
	b=EjH8wVtr7t8cLvYkscztTjaJaYHlAYDtiJtET+MZcYGYpKToMydwlU2k4fp4gKOY1SD1
	 Jo0t4BM1a43VtsVTfiYzXKQScUs0q7VbzKw6TAl5AMABAJHCtxfv19MImFGYC3MJdY0my
	 qrS4jF8JOE4+IU71/BldFELuYWn4OwDkSM07TfLr9bSkZq6ER0oA+BvA5hmweqWSNn+xQ
	 En5k47wQs5GMUm8tx1hy2yKBvIUOqHptc1MCzO89AM81MLkZjDK0PgkV/+zrefVzWQc34
	 yuPVnkk5ygp5qaYeBzmDbNo6jzjzHneD41OvOfxhUHJtHsxI5y+eSWNcuVEO7h9PgiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656461;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=77LPPeZ1s47yTHipo3tJXS6SWvhj/PspoIGHAfKwzJg=;
	b=dwtNUqOtU/0Vtm/vNemDrlQsyC1OcobVObO0cBxIE6593zd+irFKRBw20LHvDq5KMIKY
	 F1Ur34JS4e1ciYfJBNHZpuFBBkWTb2g0iYc26UtBrtzryTuckNCxLDelTfTlAkDM/pfeY
	 T1va2VQJJB6NkfzgN6Pllgh7Ktv/4fOr1ecTm5p6lWZov+K3By+EME/PQeyXsTxmNcRQi
	 UB1VyA9M/8Uy2eQ+jIi+yKbt4dR2/rUa0lF2toW5x8XejonLTGLQr/LGfb4v17KPj7evB
	 sZMLZzhz9ZBReQsCEHMc9T1lGbSS4To3ILMkBZcI2bIbOoKbZiz8eojgMVeo09lh0Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHSmgS1u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF8A606A33C;
	Sat, 19 Dec 2026 05:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHSmgS1u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D46761F000D9;
	Sat, 19 Dec 2026 05:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656461;
	bh=77LPPeZ1s47yTHipo3tJXS6SWvhj/PspoIGHAfKwzJg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JHSmgS1uJBYcBo3I7/b5C/IW2ZYcqvQMz8eCMHeTQX/Pvs74bZg3ybRb96/pbpxqB
	 GcAWoDo2eFrw/pHbOyTaut5yDv3IPJgnN4o450VrHmuJw449g+rrFHl/oDHR/FylJy
	 u6NFHnXKFjLYiLCUyRpjzN6HqRXMax4ViVsXcAv/bY979ey3jd1DR9yAhOKmi+XtVK
	 wbzpIClzCABzvm5m7aHrERA77ZZlrXjHnfVwt0jTQdb24KQUKSF8WLWVjY97D5THRD
	 mDcZtC/CSwS9tRyde752fVW37zyXqnxTejiNrEw9H+Hv1iZ9z9VIXGa9I0wikWlIhi
	 dTfCUJVzThjVg==
Subject: Re: [PATCH v3 06/10] can: f81604: Unregister URBs before
 close_candev() and cancelling work
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Sat, 19 Dec 2026 05:01:00 +0000
Message-ID: <179765646044.3144.12210034434091022042@kernel.org>
In-Reply-To: <20261217140440.2825660-7-lee@kernel.org>
References: <20261217140440.2825660-7-lee@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] can: f81604: second reset on non-ENODEV errors doubles RTNL
  stalls
- [Low] In drivers/net/can/usb/f81604.c, f81604_set_mode(CAN_MODE_START)
  now returns -ENETDOWN when !netif_running(netdev).

--

can: f81604: Unregister URBs before close_candev() and cancelling work

This patch reorders f81604_close() so that all URBs are killed before
close_candev() and cancel_work_sync(&priv->clear_reg_work). Afterwards it
puts the controller back into reset mode unless the device has been
disconnected. It also adds netif_running() checks to f81604_start_xmit()
and f81604_set_mode(CAN_MODE_START) so that late transmits and bus-off
restarts are rejected while the interface is closing.

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index 14f39c582ca87..6fc79517d4360 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c
> @@ -877,8 +877,10 @@ static int f81604_set_mode(struct net_device *netdev, enum can_mode mode)
>  
>  	switch (mode) {
>  	case CAN_MODE_START:
> +		if (!netif_running(netdev))
> +			return -ENETDOWN;

[Severity: Low]
How does the CAN core handle this -ENETDOWN when it comes from the bus-off
restart worker?

Before can_restart() in drivers/net/can/dev/dev.c calls do_set_mode(), it
has already flushed the echo skb, sent a CAN_ERR_RESTARTED frame upstream
and turned the carrier on. It then treats any error as a failed restart:

drivers/net/can/dev/dev.c:can_restart() {
    ...
	can_flush_echo_skb(dev);

	/* send restart message upstream */
	skb = alloc_can_err_skb(dev, &cf);
	if (skb) {
		cf->can_id |= CAN_ERR_RESTARTED;
		netif_rx(skb);
	}

	/* Now restart the device */
	netif_carrier_on(dev);
	err = priv->do_set_mode(dev, CAN_MODE_START);
	if (err) {
		netdev_err(dev, "Restart failed, error %pe\n", ERR_PTR(err));
		netif_carrier_off(dev);
    ...
}

This path is reached when all of the following hold:

  - restart_ms is set
  - the controller goes bus-off shortly before "ip link set down" or a USB
    unplug
  - restart_work fires after __dev_close_many() has cleared
    __LINK_STATE_START, but before close_candev() runs
    cancel_delayed_work_sync(&priv->restart_work)

With the new order in f81604_close(), close_candev() now runs after the
blocking USB control transfers in f81604_set_reset_mode() and after the URB
kill. That makes the window wider:

	ret = f81604_set_reset_mode(priv);
	f81604_unregister_urbs(priv);
	close_candev(netdev);

If this race hits, the close would log a spurious "Restart failed, error
-ENETDOWN" message. The carrier would also flip on and off on an interface
that is already going down. Userspace would see a CAN_ERR_RESTARTED frame
for a restart that the driver then refuses.

Is this check needed at all? close_candev() already waits for a running
restart_work to finish. f81604_close() then calls f81604_set_reset_mode()
again, which would undo any restart that slipped through.

Could the CAN core's cancel/close ordering be relied on here, without
returning an error?

>  		ret = f81604_start(netdev, false);
> -		if (!ret && netif_queue_stopped(netdev))
> +		if (!ret && netif_running(netdev) && netif_queue_stopped(netdev))
>  			netif_wake_queue(netdev);
>  		break;

[ ... ]

> @@ -1078,14 +1086,16 @@ static int f81604_open(struct net_device *netdev)
>  static int f81604_close(struct net_device *netdev)
>  {
>  	struct f81604_port_priv *priv = netdev_priv(netdev);
> +	int ret;
>  
> -	f81604_set_reset_mode(priv);
> -
> -	netif_stop_queue(netdev);
> -	cancel_work_sync(&priv->clear_reg_work);
> +	netif_tx_disable(netdev);
> +	ret = f81604_set_reset_mode(priv);
> +	f81604_unregister_urbs(priv);
>  	close_candev(netdev);
> -
> -	f81604_unregister_urbs(priv);
> +	cancel_work_sync(&priv->clear_reg_work);
> +	netif_tx_disable(netdev);
> +	if (ret != -ENODEV)
> +		f81604_set_reset_mode(priv);
>  
>  	return 0;
>  }

[Severity: Medium]
What happens to the second f81604_set_reset_mode() call when the
first one failed with something other than -ENODEV?

f81604_close() runs as ndo_stop with rtnl_lock held. That happens
both for "ip link set down" and for f81604_disconnect(), which calls
unregister_netdev() for each of the F81604_MAX_DEV ports. Every
register access in f81604_set_reset_mode() is a synchronous
usb_control_msg_send() or usb_control_msg_recv() call. Each of
those waits up to F81604_USB_TIMEOUT, which is 2000 ms.

If the adapter is wedged or erroring, the first call can return
-ETIMEDOUT, -EPROTO, -EPIPE or -ESHUTDOWN. It can also return -EPERM
once the F81604_SET_DEVICE_RETRY loop is exhausted, which costs 21
control transfers. None of those match the ret != -ENODEV check, so
the whole sequence runs a second time and the time spent under
rtnl_lock doubles. Take a two port adapter that is unbound while it
is unresponsive. The stall grows from roughly 4 to roughly 8
seconds, and every other rtnl user in the system, plus the USB
unbind itself, is blocked for that time.

On a healthy device the cost is smaller but still there. Every
close now issues two extra control transfers, the IER write and the
MOD read, even when no restart ran between the two calls.

The second reset is only there to undo a CAN_MODE_START that raced
with close. If the first reset already failed, the device is
unlikely to accept the second one either. Would it be enough to
repeat the reset only when the first call succeeded (ret == 0)?
Alternatively, could the driver tell whether a restart actually ran
between the two calls, so the common close path skips the extra
round trip? One option might be to check whether priv->can.state is
still CAN_STATE_STOPPED, which f81604_set_reset_mode() leaves behind
on success.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217140440.2825660-1-lee%40kernel.org
