Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483547;
	b=gI0oDpYHodfP7imkkJnAQ74Wv+A6STQuPY0DqeZrzLdA11F5QXX5nk+kBEPqjbS84NV3
	 fJafeE2Pj6w3j+OSucFbqemgU3GFdoe3Vr1a6Z666OKXucyEVgKHJRUxWQ6dWrqneffM4
	 dp0IyWR2kvMsqE8ay61am31oVUCPqS3edU2dMpPjVPSqXDTlHu7BcBe32ShmyMu8P3Sz4
	 5csIo3SZEnCvyYF5VaVEyqlqO4laAI7Kfj+i5TI3HNUdjwY6zCunSUEVtqObOLN6VaFP6
	 Cu3yDBIyjGji8F2xeqIM8kzwoN9fspnIaAzp6EcD72odsYKScUsye5hPHnrfwQJzXlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483547;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zOdaWO44Gu8+ZQ8o7LXwLLiSPzIKyEqxQrOt1YEwv+k=;
	b=jb4PLM1aTN5Cat064jZ3fpvgxl4huo2R/8eXqYSAp9fLIoKiuRaG5vJY2PG7zwjAv9YX
	 WnhyMaUS27jajKsm9OHgMdvrzbIgTLTCf3WbsfeEZamAokjbQA/cT5PkRs6Dmc2slU7Qu
	 7fNddMeVAnNy5usEBe2ymQJKwmew5rYLXd79bcwLZa7Y/E2gPL3pGSwmDLb+D1KoZnfBp
	 oF9APagN7uKXWs6EoS61rNGlSRhHKCsbS6Nl+8gGOl2uvmYXUYjaFoUkRJG9ag8wz75uP
	 XMVvqWJPO+OuVh8cIQiHgSYths3wm4mh1ZykwHK+INu1kekhTazUGidY6JDmmaKSm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXBx2g8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F478606A327;
	Thu, 17 Dec 2026 04:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UXBx2g8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99091F01564;
	Thu, 17 Dec 2026 04:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797483547;
	bh=zOdaWO44Gu8+ZQ8o7LXwLLiSPzIKyEqxQrOt1YEwv+k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UXBx2g8y8diePhrozihViTEBt+1PdybbBHvIgFyFZz1TmkLqY8f8uWmFl1n4ZB0l4
	 eHCJZF+oSzyPzkG4gw6NBsef3Y0Ux003lC5PQKNpqwO1L3oLHmxymCPmFU3ABI/CCY
	 fweDpelfCbCAsYXDFfwVCeFwSeq9jPo7vZUrvDqlaPYF1eIoh9G/WuUoAbO0+/KkgH
	 GLRrbLZmZZCw+FtxDzhubxU3D0HwrqH6DAIbO6SJFaA3yUYhCD4LxH6FqNccUQPTuV
	 patXWK45MsqEAd0c2LTZoMBKwLIApxcA4acgNPzOwAeCHYXuu3R+z1PciUs5A1XACE
	 S7bJmp/nQoLBQ==
Subject: Re: [PATCH v11 08/15] can: peak_usb: register the netdevs only once
 all channels are set up
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, stable@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 04:59:06 +0000
Message-ID: <179748354634.3144.15482603569876903137@kernel.org>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-8-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-8-f90986b7ff65@peak-system.fr>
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

- [Medium] Opening one channel of a multi-channel adapter (PCAN-USB Pro,
  PCAN-USB Pro FD, PCAN-USB X6) now silently drops frames on its…

--

can: peak_usb: register the netdevs only once all channels are set up

This patch moves register_candev() out of peak_usb_create_dev(). It is now
called in peak_usb_probe(), once all channels of the interface are
initialized.

It also adds per-record PCAN_USB_STATE_STARTED checks to the PCAN-USB Pro
and PCAN-USB FD decoders. peak_usb_start() now sets the STARTED bit only
at the end of a successful open, and peak_usb_ndo_stop() kills the RX URBs
and waits with synchronize_net() before close_candev().

Link: https://lore.kernel.org/r/179633953785.3146.2072007949033451924@kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-252922@kernel.org
Link: https://lore.kernel.org/r/179713761617.3133.10991727130789855106@kernel.org
Link: https://lore.kernel.org/r/179713761896.3133.14123232738441270694@kernel.org

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> index f5c39b43b0fa1..4d77cfd6b2f1b 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -263,14 +264,21 @@ static void peak_usb_read_bulk_callback(struct urb *urb)
>  
>  	/* protect from any incoming empty msgs */
>  	if ((urb->actual_length > 0) && (dev->adapter->dev_decode_buf)) {
> -		/* handle these kinds of msgs only if _start callback called */
> -		if (test_bit(PCAN_USB_STATE_STARTED, &dev->state)) {
> +		/* handle these kinds of msgs only if _start callback called.
> +		 * The decoders of the multi-channel adapters also check that
> +		 * the channel each record is for is started, and
> +		 * peak_usb_ndo_stop() waits for the end of this RCU read-side
> +		 * section once its channel is no longer started.
> +		 */
> +		rcu_read_lock();
> +		if (test_bit_acquire(PCAN_USB_STATE_STARTED, &dev->state)) {
>  			err = dev->adapter->dev_decode_buf(dev, urb);
>  			if (err)
>  				pcan_dump_mem("received usb message",
>  					      urb->transfer_buffer,
>  					      urb->transfer_buffer_length);
>  		}
> +		rcu_read_unlock();
>  	}

[ ... ]

> @@ -538,8 +546,6 @@ static int peak_usb_start(struct peak_usb_device *dev)
>  			goto err_adapter;
>  	}
>  
> -	set_bit(PCAN_USB_STATE_STARTED, &dev->state);
> -
>  	/* can set bus on now */
>  	if (dev->adapter->dev_set_bus) {
>  		err = dev->adapter->dev_set_bus(dev, 1);
> @@ -549,6 +555,16 @@ static int peak_usb_start(struct peak_usb_device *dev)
>  
>  	dev->can.state = CAN_STATE_ERROR_ACTIVE;
>  
> +	/* mark the channel started only once its open can no longer fail,
> +	 * so that the decoders never handle the records of a channel whose
> +	 * open has failed (the records received until then are dropped, as
> +	 * before the open). Make what dev_start() did and the state above
> +	 * visible to the RX decoders before they see this channel started
> +	 * (paired with test_bit_acquire()).
> +	 */
> +	smp_mb__before_atomic();
> +	set_bit(PCAN_USB_STATE_STARTED, &dev->state);
> +

[Severity: Medium]
Will this make an open of one channel drop frames on its siblings that are
already running, for longer than before?

On PCAN-USB Pro, PCAN-USB Pro FD and PCAN-USB X6, all channels of an
interface share the same bulk-IN endpoint. peak_usb_start() submits the RX
URBs of the channel being opened at the top of the function. Until
STARTED is set, peak_usb_read_bulk_callback() skips the whole buffer of
those URBs, and that includes records for siblings that are started.

Before this patch the bit was set before dev_set_bus(dev, 1). Now it is set
after it, and dev_set_bus() is synchronous. On the FD adapters it waits in
pcan_usb_fd_send_cmd():

    err = usb_bulk_msg(dev->udev,
                       usb_sndbulkpipe(dev->udev,
                                       fw_info->cmd_out_ep),
                       packet_ptr, packet_len,
                       NULL, PCAN_UFD_CMD_TIMEOUT_MS);

On PCAN-USB Pro, pcan_usb_pro_set_bus() sends two blocking commands:

    if (onoff) {
        ...
        pcan_usb_pro_set_bitrate(dev, pdev->cached_ccbt);
    }
    ...
    return pcan_usb_pro_send_cmd(dev, &um);

So the drop window now also covers one USB command round-trip on the FD
adapters and two on Pro. The CAN frames and status records lost in that
window are not counted in rx_dropped.

This patch also adds per-record STARTED checks to the Pro and FD decoders,
so records for a channel that is not started are already ignored there.
For these adapters, it looks like the per-URB check in
peak_usb_read_bulk_callback() now only discards valid records for
siblings that are running.

The close side was shortened on purpose with usb_kill_anchored_urbs()
right after clear_bit(). Could the per-URB check be relaxed on the
multi-channel adapters, so that the open side does not get longer?

>  	return 0;
>  
>  err_adapter:

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-canfd_check_channel_idx-v11-0-f90986b7ff65%40peak-system.fr
