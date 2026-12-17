Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483545;
	b=4eABC8tg5QfCSq6+uIOrCArz9wJGOL5fv/vdyslGijYOSFf/Tq1jo8GnQqPBfYTWWpqR
	 t0aXoA1Fv2eHE/PK05ab05trW6oRn3MXMzJ3Oy3YJQNM1e/M3wfgC+ZCx7oaOyAgMFg5k
	 iICQPM2DSDYR5+IgZK6VlD8BE8UtCaCa2TQ+4HnXuapMVGP5WyU6dod9IXMr0HhaXJmQx
	 qUMU5KW6Inf1AuDi0eyy0QSngK2o8N3Vtreo+a2yUiTnETSCjKELulCKGCSlN3MPoXlfA
	 U8+AS2acIALKrw0QdSHlJMN1z76BGLkvDQ2sziI8zhHSc1IxGIi8PVUW5g7SuBHzS4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483545;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PNtBLvKpBuzk2U2RoMRYDuTLNEFXyIiQJ7ufoxuvuqg=;
	b=0n5e9ePErFT2kDMRQ/KeVUxqAS5zQzEPej2TK6MWvHdGANjHGapqYNJ8lOhDr0neOZKI
	 68+uUPykBXDQurds2vSlYDjs2KrvX0GqnALWg6i1Z1mw3AVVVjcAVaGA9tcDE0/1JqNn4
	 aqNmq3S9rzh+IAd/1bQxBQE+9Tg94rr200GqSgwpoRq514VOMcLfoKacPY7mMDitnhFEw
	 wVsdoePE8Xo7PfVaveKdDvgIiP8bLkkHuDupyyJYPzffBWdlg10HeoCSdoZk5EJmV5zF9
	 vPFq4mzycvohNe7G1Zz9a1xdzcJA9dcBFjwl2oYOSkKceDmvowBu++5pKFhz6DtshxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKDwa4uU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D149606A31D;
	Thu, 17 Dec 2026 04:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKDwa4uU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3602C1F00936;
	Thu, 17 Dec 2026 04:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797483544;
	bh=PNtBLvKpBuzk2U2RoMRYDuTLNEFXyIiQJ7ufoxuvuqg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IKDwa4uUq/9NtIbhnlf1zLOwCsV1Zo0vDsruoYjukX4NOo5Icgn6IWJAmqb/yFGm+
	 icc7gdhOuJyglA0rNrIBh3xSX+zZg4aSr1aU4S2V9DqVxXlivKyPvzticasR2O4nO6
	 syOfBUr1C90gdctqjK84kSfpiEiW2A02ygalDbzsR6dygY8UgL5iDeRr1n/yhHUl58
	 VNx2ji5VQ2lLj5N0pFzg4jctaaEobfCB+KX+HbmMs6A7tyAfr1XOH01/LvR0CX21Yn
	 Ia9PzB3dv35n+aQivYE/at6BB7QHajU0LagWb5V6xFkXES8XCHOBz3qH7yTXtfIYiD
	 UrKNZnFxglU1Q==
Subject:
 Re: [PATCH v11 05/15] can: peak_usb: harden channel handling in PCAN-USB FD
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, stable@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 04:59:03 +0000
Message-ID: <179748354374.3144.10339155198450567333@kernel.org>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-5-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-5-f90986b7ff65@peak-system.fr>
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

- [Low] can: peak_usb: spurious netdev_err() on -EPERM in
  peak_usb_read_bulk_callback()

Pre-existing issues:
- [High] In peak_usb_create_dev()
  (drivers/net/can/usb/peak_usb/pcan_usb_core.c) at this commit, the…
- [High] At this commit, if pcan_usb_fd_init() fails for channel 0 after
  allocating usb_if (e.g. pcan_usb_fd_drv_loaded() fails), its…
- [Medium] PCAN-USB Pro decoders (pcan_usb_pro_handle_canmsg(),
  pcan_usb_pro_handle_error() in…

--

can: peak_usb: harden channel handling in PCAN-USB FD

This patch makes the PCAN-USB FD decoders check the record channel number
against the adapter's ctrl_count, and reject records for empty dev[] slots.
It also clears the slot in pcan_usb_fd_free() and stops RX on the channel
and its siblings before freeing them on the probe error path.
peak_usb_disconnect() now stops RX on all channels before it unregisters
any of them.

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> index a1b17e1e6fea6..f5c39b43b0fa1 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -1014,6 +1041,13 @@ static int peak_usb_create_dev(const struct peak_usb_adapter *peak_usb_adapter,
>  	return 0;
>  
>  adap_dev_free:
> +	/* the whole interface is released when probing a channel fails:
> +	 * stop RX on this channel, which may already be open, and on the
> +	 * channels already created, since their RX URBs may carry records
> +	 * for this one.
> +	 */
> +	peak_usb_stop_rx(dev);
> +
>  	if (dev->adapter->dev_free)
>  		dev->adapter->dev_free(dev);
>  

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The new
comment says this channel "may already be open", but the error path still
calls dev_free() before unregister_candev():

adap_dev_free:
	peak_usb_stop_rx(dev);
	if (dev->adapter->dev_free)
		dev->adapter->dev_free(dev);

lbl_unregister_candev:
	unregister_candev(netdev);

This applies to channel 0: a single-channel PCAN-USB FD or PCAN-Chip USB,
or the first channel of a two-channel adapter. For that channel,
pcan_usb_fd_free() finds no siblings and calls kfree() on
pdev->cmd_buffer_addr and pdev->usb_if.

register_candev() runs before dev_init(), so userspace may open the netdev
during that window. If dev_set_bus(dev, 0) then fails, unregister_candev()
closes the open device:

unregister_candev()
  peak_usb_ndo_stop()
    pcan_usb_fd_stop()
      reads and decrements pdev->usb_if->dev_opened_count
      pcan_usb_fd_set_options() -> builds a command in cmd_buffer_addr
    pcan_usb_fd_set_bus(dev, 0) -> builds a command in cmd_buffer_addr

Does this lead to a use-after-free of usb_if and the command buffer? The
new peak_usb_stop_rx() call does not change this ndo_stop path.

This appears to be fixed later in the series by "can: peak_usb: register
the netdevs only once all channels are set up". That commit moves
register_candev() into peak_usb_probe(), after all channels are created,
and removes unregister_candev() from peak_usb_create_dev().

[Severity: High]
This is also a pre-existing issue and was not introduced by this patch. A
dev_init() failure jumps past the new peak_usb_stop_rx() call:

	if (dev->adapter->dev_init) {
		err = dev->adapter->dev_init(dev);
		if (err)
			goto lbl_unregister_candev;
	}

pcan_usb_fd_init() can fail for channel 0 after usb_if has been allocated,
for example when pcan_usb_fd_drv_loaded() fails. Its error labels then free
both objects without clearing pdev->usb_if:

err_out_2:
	kfree(pdev->cmd_buffer_addr);
err_out_1:
	kfree(pdev->usb_if);

Suppose userspace opened can0 after register_candev() returned. Would its
RX URBs keep running, with pcan_usb_fd_decode_buf() reading the freed
usb_if until unregister_candev() closes the device? The later
peak_usb_ndo_stop()->pcan_usb_fd_stop() call would also access the freed
usb_if.

The same later commit, "can: peak_usb: register the netdevs only once all
channels are set up", seems to resolve this too. After it, no netdev is
registered while dev_init() runs, and a dev_init() failure jumps to
lbl_restore_intf_data.

[ ... ]

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_fd.c b/drivers/net/can/usb/peak_usb/pcan_usb_fd.c
> index 729d294f71e55..43c16e743c155 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_fd.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_fd.c

[ ... ]

> @@ -536,10 +537,16 @@ static int pcan_usb_fd_decode_canmsg(struct pcan_usb_fd_if *usb_if,
>  	struct sk_buff *skb;
>  	const u16 rx_msg_flags = le16_to_cpu(rm->flags);
>  
> -	if (pucan_msg_get_channel(rm) >= ARRAY_SIZE(usb_if->dev))
> -		return -ENOMEM;
> +	/* Reject invalid channel numbers reported by the firmware */
> +	if (pucan_msg_get_channel(rm) >= usb_if->adapter->ctrl_count)
> +		return -EINVAL;
> +
> +	dev = READ_ONCE(usb_if->dev[pucan_msg_get_channel(rm)]);
> +
> +	/* reject records for a channel that is not (or no longer) set up */
> +	if (!dev)
> +		return -EINVAL;
>  
> -	dev = usb_if->dev[pucan_msg_get_channel(rm)];
>  	netdev = dev->netdev;

[Severity: Medium]
This isn't a bug introduced by this patch, but the PCAN-USB Pro decoders in
drivers/net/can/usb/peak_usb/pcan_usb_pro.c still use the old checks.
pcan_usb_pro_handle_canmsg() and pcan_usb_pro_handle_error() check the
index only against the array size, then dereference the slot without a
NULL check:

	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
		return -EINVAL;
	...
	netdev = usb_if->dev[ctrl_idx]->netdev;

pcan_usb_pro_free() also never clears usb_if->dev[dev->ctrl_idx].

Suppose channel 0 is open and a record for channel 1 arrives before
channel 1's slot is set. Could that cause the same NULL pointer dereference
in URB completion context? The bound itself is fine there, because
ARRAY_SIZE(usb_if->dev) equals the Pro ctrl_count of 2.

This looks like it is handled later in the series by "can: peak_usb:
reject records for unset channels in PCAN-USB Pro". That commit adds
READ_ONCE() and a NULL check to both decoders, publishes the slot with
smp_store_release() in pcan_usb_pro_init(), and clears it with WRITE_ONCE()
in pcan_usb_pro_free().

[ ... ]

> @@ -904,6 +908,29 @@ int pcan_get_ts_info(struct net_device *dev, struct kernel_ethtool_ts_info *info
>  	return 0;
>  }
>  
> +/*
> + * stop RX on dev and on all its previous siblings: clearing CONNECTED makes
> + * peak_usb_ndo_open() fail, then poisoning the RX anchors waits for running
> + * completion handlers and makes any later submission on them fail.
> + *
> + * peak_usb_ndo_open() runs under RTNL: clearing CONNECTED under RTNL ensures
> + * that no ndo_open() is in progress (so no RX URB is anchored but not yet
> + * submitted, which usb_poison_anchored_urbs() would busy-wait on) and that
> + * any later one fails.
> + */
> +static void peak_usb_stop_rx(struct peak_usb_device *dev)
> +{
> +	struct peak_usb_device *d;
> +
> +	rtnl_lock();
> +	for (d = dev; d; d = d->prev_siblings)
> +		clear_bit(PCAN_USB_STATE_CONNECTED, &d->state);
> +	rtnl_unlock();
> +
> +	for (d = dev; d; d = d->prev_siblings)
> +		usb_poison_anchored_urbs(&d->rx_submitted);
> +}
> +
>  /*
>   * create one device which is attached to CAN controller #ctrl_idx of the
>   * usb adapter.

[Severity: Low]
peak_usb_stop_rx() now poisons dev->rx_submitted. Before this patch,
that anchor was only ever killed. Can this make the teardown paths log
a spurious error?

Suppose peak_usb_read_bulk_callback() is already running for a URB
that completed with status 0 when usb_poison_anchored_urbs() marks the
anchor poisoned. The callback then carries on to resubmit_urb. There,
usb_anchor_urb() on the poisoned anchor increments urb->reject, and
usb_submit_urb() fails in usb_hcd_link_urb_to_ep() with -EPERM.

The resubmit error handling in peak_usb_read_bulk_callback() only
special-cases -ENODEV, by calling netif_device_detach(). Every other
error goes to netdev_err(), so this case prints "failed resubmitting
read bulk urb: -1" during an otherwise normal teardown.

This is most likely on the peak_usb_create_dev() adap_dev_free path.
There the USB core has not disabled the interface, and the RX URBs of
the sibling channels are still completing normally. The URB is
unanchored and released, so nothing leaks. It is only log noise, but it
looks like a real failure.

Poisoning is now the intended way to stop RX. Should
peak_usb_read_bulk_callback() treat -EPERM as an expected teardown
result and stay silent, as several other USB drivers do? Or would you
rather avoid the resubmit once PCAN_USB_STATE_CONNECTED has been
cleared?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-canfd_check_channel_idx-v11-0-f90986b7ff65%40peak-system.fr
