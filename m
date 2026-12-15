Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316743;
	b=lrqnjkc0LyMGDLXQW7/M8fSPb+OsrIOeJuFAPN/FxYEfyFVMDEaVrF3SYAFEk5wTn7mz
	 MaKcNeF9OMtvtp4x9Il9Ea0Prt7HV39udaE4RQtalHkbZ572dL3TboH/2JQRfg70AVt7G
	 GE0tHwJtMmx7tSrwqKwBXsq6+jP3kJMpDDPqHG6B3/l6m1qKJBM2yhUPgIbNt/erIL5MX
	 tNd+70EKjS3AnuuBx2yZApq+Cy5NiI272J6+rAzIZAO0vk9s08UzSyl2gp6UOqKP3AVMk
	 3VsK93fzKpLVV/Jb1c+uqUp6nz+0FZhrKCQhkMEIw1hemow4l4Q7UcgA4wTi6GZt5cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316743;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rfrIM7WZWbAsZUznTiDvSVa1VtzR+4McumnUMqJu7lw=;
	b=DwShG91+tayRF0gIf6AVvIWZXAxNgcDYaDhc62fHFwcKxOkmDDcHlneZcWbu0c2kRufz
	 13iNTAXhzNrGBlpdFUhcOeYY9e7/REsZbo5JVCkqTf1Y/s/xEU5/VNcauekxS8WxFyexS
	 wVp9ftt6zzGNCe50E5n8gY7fRx2RKkrzmWUuS9vJ1wJOr6EXvW+Dz76EWXGLDG6LBVn4A
	 Jkq7mcGaHZd8WddWgq8PKR4KLdDvgQNXhx1n0XsA/3V0T6HXQgXknelkSe0kwFu9LO5YI
	 ZIQzAKhJ1j/bO4bzO2Owhk5WA45gBl/70aE5HDDJI9j3kGg6qHUUKLsyuvu72yTAYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioFL65i7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B9B606A32D;
	Tue, 15 Dec 2026 06:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioFL65i7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9333C1F01564;
	Tue, 15 Dec 2026 06:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316743;
	bh=rfrIM7WZWbAsZUznTiDvSVa1VtzR+4McumnUMqJu7lw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ioFL65i7B7fh79dtPrylXh7NwjtN5ceN4FGb+HlbYs81N6aLPRvXojNPHlSgwy/pJ
	 WI3mQq4JGi2Uyst56gHX5/fgEnKQHEMA+/9QFUqEomnMhDWL2uhHy5Tn0It1KOJvYr
	 NbvxO3EoHnfIxm+rkUN/kHbpPU1lBqpC5lO40JI9QDIFLKGob08QGF0xgLj4gnCTxK
	 +P73TPHRu8yVvnag+FY9OmMjqsDxgCBykLgvzSCjEF1HZ8fwBu6rrSddb82Wdknipq
	 kh1+x2g6k8xO0IAoQt/p5ZgbsYQUBGU/yV0/EGXp+NdBaVrLhBSVIhGbDTvajFpiQp
	 KtpV059B6UvlQ==
Subject: Re: [PATCH v2 06/10] can: f81604: Unregister URBs before
 close_candev() and cancelling work
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 15 Dec 2026 06:39:02 +0000
Message-ID: <179731674212.3133.5356929701741924294@kernel.org>
In-Reply-To: <20261213172231.3533738-7-lee@kernel.org>
References: <20261213172231.3533738-7-lee@kernel.org>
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

- [Medium] The patch moves f81604_set_reset_mode() from the first step of
  f81604_close() to the last.
- [Low] f81604_set_mode(CAN_MODE_START) now returns -ENETDOWN once
  __LINK_STATE_START is cleared (drivers/net/can/usb/f81604.c:880-881).

--

can: f81604: Unregister URBs before close_candev() and cancelling work

This patch reorders f81604_close() into these steps: disable TX, kill the
URBs, call close_candev(), cancel clear_reg_work, disable TX again, and
enter reset mode last. It also adds netif_running() checks to
f81604_start_xmit() and f81604_set_mode(). The aim is to stop late
transmits or bus-off restarts from touching the device while the
interface is closing.

Closes: https://sashiko.dev/#/bug/linux-43317392-772f-4843-b4cf-d8287de05750

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index 14f39c582ca87..4e8f6517fc270 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c
> @@ -877,8 +877,10 @@ static int f81604_set_mode(struct net_device *netdev, enum can_mode mode)
>  
>  	switch (mode) {
>  	case CAN_MODE_START:
> +		if (!netif_running(netdev))
> +			return -ENETDOWN;

[Severity: Low]
Can this new -ENETDOWN return turn an ordinary ifdown into a reported
restart failure?

The caller is can_restart(), reached from can_restart_work(). It has
already done the user-visible parts of the restart before it calls
do_set_mode():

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

__dev_close_many() clears __LINK_STATE_START first. It then calls
dev_deactivate_many(), which waits for an RCU grace period, and only
after that calls ndo_stop. Inside f81604_close(), restart_work is only
cancelled in close_candev(), which runs after the sleeping
usb_kill_anchored_urbs().

Take restart_ms != 0 and a bus-off shortly before "ip link set down". A
pending restart_work can then fire in that window. Userspace gets a
CAN_ERR_RESTARTED frame for a restart that never happens, the carrier
goes on and then off, and "Restart failed, error -ENETDOWN" is logged at
error level.

The check does keep the controller from being re-enabled. Would it be
better to skip this case quietly? Alternatively, restart_work could be
cancelled earlier in f81604_close() so it cannot run in this window.

>  		ret = f81604_start(netdev, false);
> -		if (!ret && netif_queue_stopped(netdev))
> +		if (!ret && netif_running(netdev) && netif_queue_stopped(netdev))
>  			netif_wake_queue(netdev);
>  		break;

[ ... ]

> @@ -1079,13 +1087,12 @@ static int f81604_close(struct net_device *netdev)
>  {
>  	struct f81604_port_priv *priv = netdev_priv(netdev);
>  
> -	f81604_set_reset_mode(priv);
> -
> -	netif_stop_queue(netdev);
> -	cancel_work_sync(&priv->clear_reg_work);
> -	close_candev(netdev);
> -
> +	netif_tx_disable(netdev);
>  	f81604_unregister_urbs(priv);
> +	close_candev(netdev);
> +	cancel_work_sync(&priv->clear_reg_work);
> +	netif_tx_disable(netdev);
> +	f81604_set_reset_mode(priv);

[Severity: Medium]
With f81604_set_reset_mode() moved to the end, the four bulk-IN RX URBs
and the interrupt-IN URB are killed while the SJA1000 is still in
operating mode. IER still has the value set by f81604_set_normal_mode().
The bridge is still in F81604_RX_AUTO_RELEASE_BUF |
F81604_INT_WHEN_CHANGE mode from f81604_start().

For the rest of close (close_candev(), cancel_work_sync() of
clear_reg_work, netif_tx_disable()), the controller keeps receiving bus
traffic and raising status. Nothing on the host reads the endpoints
during this time.

Can RX frames and interrupt status reports that the bridge queues in
this window stay in the device's IN endpoint buffers and be delivered
after the next open?

On reopen, f81604_start() does the chip-side ECC/ALC/IR read-clears
first and only then calls f81604_register_urbs(). Nothing flushes the
endpoints:

	ret = f81604_sja1000_read(priv, F81604_SJA1000_IR, &tmp);
	if (ret)
		return ret;

	if (register_urbs) {
		ret = f81604_register_urbs(priv);
		if (ret)
			return ret;
	}

If so, frames received before the close would reach userspace through
netif_rx() as new traffic. A stale interrupt report handled by
f81604_read_int_callback() could also cause one of these on the newly
opened interface:

- a spurious overflow error frame
- a spurious f81604_handle_tx() echo, with tx_packets accounting and
  netif_wake_queue()
- can_bus_off()

In the old order the chip was quiesced while the URBs were still alive,
so the endpoints were drained. The driver doesn't show whether the
F81604 firmware drops buffered IN data on reset or on the
CTRL_MODE_REG write.

Is the reorder needed for the race being fixed? Entering reset mode
first and then killing the URBs before close_candev() and
cancel_work_sync() seems to close the same race. The new
netif_running() checks already block late TX and restarts.

>  
>  	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213172231.3533738-1-lee%40kernel.org
