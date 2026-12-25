Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173102;
	b=jQ7FdBkopvWk7jBqYnabZqCRenGS5WgxA3vZf/eVRAqQIwDeFJ9vzKzpbkELVs85RXky
	 YodXLwKmchY3OdKufjuhk5vd+CC96m4uQVzjKhhHnxUHyd8OlZNxiJaPBgMHDBTH2Dbpt
	 VYcFzyBNwnp7qSL4lq6JA6MymPc+dUGHI0dAr9OelB1uTPZfRnF1eVlqC10ZmJg3ejB/f
	 HrvZO/CYZN1W4MoF4tUcngrolIrYMcG3aR2IKhTLpEGITstnkUdrwgvxiuVhIJsKcEqTF
	 3AhiJ3nufJlt/F+MmISVSmuxveRRwXXJGmZGXmA3Dkc75E3h389Gzxn+wo6cuD7ngpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173102;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yQnzTNceJ0aNSCNFdVC42lNwI6547roJL6ZBNPISets=;
	b=ePdpUES4KX5DTdhBNc8nqCaNgNIXrSqWG3J5+8hEQOFqY59/HHgRT7+2LTwbQrYtRJLt
	 DG7IkJLC2eObnKiXY1+Rl8hmFhCbpculSIFBusUBP0PqXYugwy49Yl51Zs5g6vc14zaJE
	 4rCkOAgKw0jlx2sQy0AyMLwJipSTqq27gS87Vll+VUwjil/ne/l+47I12q+j96AW9DJo1
	 f2CowiA/M5nHyRvFPFddXrPDx+tS9pqQflIz1AOLwyhj+K2OeaMQMj+Xp0LsGcDz0Fjn5
	 S2bCsczDMHq2sQAoz05pfUOB5NGuGT+6bS3Fs7TUAWfQUke8b3A6mD2IhhA9ybU0r6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mW/kxLHB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C512D606A338;
	Fri, 25 Dec 2026 04:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW/kxLHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00D431F000D9;
	Fri, 25 Dec 2026 04:31:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798173102;
	bh=yQnzTNceJ0aNSCNFdVC42lNwI6547roJL6ZBNPISets=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mW/kxLHBEQCQ2OwzAXOI8+D+2WjMGCq4ERbkRavK6hi+PxAx/eRiEXZtL36mGdSMx
	 GlzALPtS1dfJRuXzWULNEgcqbmf3/S2cDsmsI6dCwTEK5r5hQ3UHEaVczBr1msMSQX
	 L2uadf8Qyp2QIRk0IUp9cV11uhRCcz9t7nm8lhxLiSJB1b78pwxCaEn3hsIer6RSP3
	 7tD8n2tgfUTnIgHFjziZuPDqRZOd/6VmaQRRRPvpmxivO+H9seBrTKUrd3tejToKAB
	 8pcvkLyRyu8ZnHcrQ/xtuRhjZX7fs46+pIrWDx+ioUy3U9LsnZQ8td7hbqarHzZRGB
	 5I8vmhHUYUMaw==
Subject: Re: [PATCH v4 05/10] can: f81604: Register URBs only on open and
 cancel work on start error
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 04:31:41 +0000
Message-ID: <179817310156.3130.12210835130763486062@kernel.org>
In-Reply-To: <20261223143500.2034586-6-lee@kernel.org>
References: <20261223143500.2034586-6-lee@kernel.org>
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

Critical: 0 (1) · High: 0 · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Bus-off recovery through f81604_set_mode(CAN_MODE_START) now
  calls f81604_start(netdev, false), which skips f81604_register_urbs()…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but during
  bus-off recovery can_restart() calls can_flush_echo_skb() while the…
- [Medium] This problem wasn't introduced by this patch, but
  f81604_read_int_callback() checks urb->actual_length before…
- [Medium] This problem wasn't introduced by this patch, but a bus-off
  restart that fails partway leaves priv->can.state as CAN_STATE_STOPPED…
- [Medium] This problem wasn't introduced by this patch, but when
  f81604_set_normal_mode() fails after clearing the SJA1000 MOD.RM bit,…

--

can: f81604: Register URBs only on open and cancel work on start error

This commit adds a register_urbs flag to f81604_start() so that URBs are only
submitted from f81604_open() and not again during bus-off recovery through
f81604_set_mode(). It also cancels clear_reg_work and clears clear_flags when
f81604_set_normal_mode() fails on the open path.

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index fa14b6839e053..e59750c76b01d 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c

[ ... ]

> @@ -819,13 +819,19 @@ static int f81604_start(struct net_device *netdev)
>  	if (ret)
>  		return ret;
>  
> -	ret = f81604_register_urbs(priv);
> -	if (ret)
> -		return ret;
> +	if (register_urbs) {
> +		ret = f81604_register_urbs(priv);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can bus-off recovery now report success with no bulk-in or interrupt-in URBs
left to service the port?

With register_urbs false, f81604_start() in drivers/net/can/usb/f81604.c no
longer submits any URBs, and nothing checks that the ones submitted at open
are still queued. They can be lost while the device is still attached.

f81604_read_bulk_callback() drops a bulk-in URB for good on these errors:

	case -EPIPE:
	case -EPROTO:
	case -ESHUTDOWN:
		return;

f81604_read_int_callback() drops the only interrupt URB if resubmission
fails, for example with -ENOMEM from xhci_urb_enqueue():

	ret = usb_submit_urb(urb, GFP_ATOMIC);
	if (!ret)
		return;
	usb_unanchor_urb(urb);

By that point f81604_handle_can_bus_errors() may already have called
can_bus_off() and scheduled the restart.

If all bulk-in URBs are gone, the port receives nothing after the restart. If
the interrupt URB is gone, TX stalls after one frame, because
f81604_start_xmit() stops the queue for every frame and
f81604_write_bulk_callback() does not wake it on success. Either state lasts
until the interface is taken down and up.

The old unconditional registration replaced lost URBs as a side effect of the
duplicate URB bug, and the commit message does not mention losing that.

Would it work to kill the anchored URBs and register a fresh set on restart,
or to replenish only the missing ones?

>  
>  	ret = f81604_set_normal_mode(priv);
>  	if (ret) {
> -		f81604_unregister_urbs(priv);
> +		if (register_urbs) {
> +			f81604_unregister_urbs(priv);
> +			cancel_work_sync(&priv->clear_reg_work);
> +			priv->clear_flags = 0;
> +		}
>  		return ret;
>  	}

[Severity: Medium]
This is a pre-existing issue, but should this error path in f81604_start()
(drivers/net/can/usb/f81604.c) also put the controller back into reset mode?

f81604_set_normal_mode() takes the chip out of reset with this write:

	ret = f81604_sja1000_write(priv, F81604_SJA1000_MOD, mod_reg);

It then reads MOD back and writes IER. If either of those USB control
transfers fails, for example with -ETIMEDOUT or -EPROTO, an error is returned
with the controller already active.

On the open path, the cleanup here and close_candev() in f81604_open() do not
touch the hardware. The controller then stays on the bus and acknowledges
traffic, unless in listen-only mode, while the interface is reported as down.

On the restart path, can_restart() only turns the carrier off. One part of
this is new: since this patch no longer kills the URBs there, received frames
can keep being delivered after a restart that was reported as failed.

Could a best-effort f81604_set_reset_mode() call be added here?

>  
> @@ -872,7 +878,7 @@ static int f81604_set_mode(struct net_device *netdev, enum can_mode mode)
>  
>  	switch (mode) {
>  	case CAN_MODE_START:
> -		ret = f81604_start(netdev);
> +		ret = f81604_start(netdev, false);

[Severity: Critical]
This isn't a bug introduced by this patch, but can the echo skb be used after
free, or freed twice, during bus-off recovery?

Before reaching f81604_set_mode(), can_restart() in drivers/net/can/dev/dev.c
calls can_flush_echo_skb() while the TX and interrupt URBs are still live.
can_flush_echo_skb() in drivers/net/can/dev/skb.c frees the skb before it
clears the slot, and no lock is held:

	if (priv->echo_skb[i]) {
		kfree_skb(priv->echo_skb[i]);
		priv->echo_skb[i] = NULL;

With a frame in flight at bus-off, a completion on another CPU can pick up the
same pointer:

CPU0
can_restart()
  can_flush_echo_skb()
    kfree_skb(priv->echo_skb[0])

CPU1, before the slot is cleared
f81604_write_bulk_callback()		TX URB failed, e.g. -EPROTO
  can_free_echo_skb(netdev, 0, NULL)	second free

or
f81604_read_int_callback()
  f81604_handle_tx()
    can_get_echo_skb(netdev, 0, NULL)	freed skb passed to netif_rx()

The CAN_STATE_BUS_OFF check ahead of f81604_handle_tx() does not appear to
prevent the second case. An interrupt packet with both EI and TI set and the
bus-off status bit clear makes f81604_handle_can_bus_errors() move the state
out of bus-off first.

There is also a case that needs no concurrency. If an old TX URB fails after
the restart has reused slot 0, its callback frees the echo skb of the new
frame.

The same race in f81604_close() is resolved later in this series by "can:
f81604: Unregister URBs before close_candev() and cancelling work". The
restart path still looks exposed at the end of the series, since the
state_lock added there is only taken inside f81604_set_mode(), after
can_restart() has already flushed the slot.

[Severity: Medium]
This is a pre-existing issue, but can a restart that fails partway leave the
interface refusing any later manual restart?

In drivers/net/can/usb/f81604.c, f81604_set_reset_mode() sets
CAN_STATE_STOPPED early in f81604_start(), and f81604_set_normal_mode() sets
CAN_STATE_ERROR_ACTIVE before its final IER write. If a later USB control
transfer fails, f81604_set_mode() returns the error without restoring
CAN_STATE_BUS_OFF.

can_restart() then only calls netif_carrier_off(). With restart_ms set to 0,
the next manual restart is rejected in can_restart_now():

	if (priv->state != CAN_STATE_BUS_OFF)
		return -EBUSY;

This happens even if the USB error was transient, so the interface needs a
down/up cycle to recover. Should the bus-off state be restored when
f81604_start() fails on this path?

[Severity: Medium]
This isn't a bug introduced by this patch, but it affects the interrupt URB
that restart now relies on. Should f81604_read_int_callback() in
drivers/net/can/usb/f81604.c check urb->status before urb->actual_length?

	if (urb->actual_length < sizeof(*data)) {
		netdev_warn(netdev, "%s: short int URB: %u < %zu\n",
			    __func__, urb->actual_length, sizeof(*data));
		goto resubmit_urb;
	}

	switch (urb->status) {
	...
	case -EPIPE:
	case -EPROTO:
	case -ESHUTDOWN:
		return;

A transfer that fails with -EPROTO, -EPIPE or -ESHUTDOWN and carries fewer
than sizeof(*data) bytes takes the short URB branch and is resubmitted, so
the cases meant to stop on those errors are never reached.

Each pass also prints a netdev_info() and a netdev_warn() message without rate
limiting. Can a failing or malicious device keep this cycling and flood the
kernel log until it is disconnected or the interface is closed?

Short packets with status 0 trigger the same warning on every poll.

>  		if (!ret && netif_queue_stopped(netdev))
>  			netif_wake_queue(netdev);
>  		break;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223143500.2034586-1-lee%40kernel.org
