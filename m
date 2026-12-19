Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654230;
	b=JcdNtUlimAYJO1IgDvzcl47Km3rMLAi9Xy1sX+w4zyfxrN7XqucmldJ09jeQU7M0BWXw
	 h9CkCHdqE673Fmui5faZmD7Tud5E06nUnGK/NudLbYh6JkgONjxjkj6K5V6XsG4+MeJGb
	 luR7NKuSI+6/wqiTbPL28x9pvfKwB4pEBq+i4ryyRaSYKx6VYRmyfI2sua41zkNNZYqpX
	 zgRIXWtZIXxFwYf/w8dc+FJlzJRpKxPU384kQ5lVjUh3xJ9rD43B4R/iHxiiv1W0tF+zg
	 AVD21h8EEI0Wch22+iAvjJ8rW60Zg8CTSxGUSMwUbOR5/kkUwkYhsdgMmp+QQ5xEzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654230;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zWha3u+UIzI+IYZRQMDEuEmZtRWsAduewSxpjurbkGw=;
	b=OM7nmlk54wkNKbKUUqxpuLag56FM0QXO5XJlCWKIhnAhviwZooZr25VruEi4q4+msf/n
	 K8wDSdekARGVfoG5SQnsUTGqhj6YFBlOAwObB8CTqVL9T4DuoDIFNsunz6i40GXQ4qlaw
	 obrLwlvioWu1xDNwX+WaBJ36/ArOs7axp15+HgyHTSnCrg5yESeJZVnDm15jPWxB5IjUr
	 2z9zSf8D8Xu+4udBGcyHfhjY1Ea5s3qNYplnNoVU9t6o0CLQgQ1SKzbSTUF5UlrFNw3qO
	 00bkKPyHtho75xwB2ZXdfeeTCwmHPSKrpBI4MeBYhtgoXMobt/djGnotfmj2L4/a6Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgHR9SPg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF0D606A32D;
	Sat, 19 Dec 2026 04:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QgHR9SPg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B4FD1F000D9;
	Sat, 19 Dec 2026 04:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654230;
	bh=zWha3u+UIzI+IYZRQMDEuEmZtRWsAduewSxpjurbkGw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QgHR9SPgRPRI1ZzV0EfLi4uS7srMNLjFfJJ5OifFOltydLb0XV8AkiDwE1UoUVVp0
	 auGjZgIPVLmaFxjisnH/FFTBe9Ey5J6K15VdPkpRXK8rDylQTLLIJmdkMWN3HAWu3L
	 6clWzsEv291FPQj+yX6RJpK7tUVVao0fP6qGEiO2xyTrrZyYreTUrIktZWtyoFLyrJ
	 o2YlwxnFpxWQI+A/wfrWgzy+50ddbsUX0iBgifyfQIqlErQLVvFkXIIi1Qefk2C5l4
	 3OSr9xrSsnqaFUm1XIJpsckulZlj+mHg7w1OxvLVhUxP7Myg4IoH8xyRnXOSoo9He3
	 m4wljgagGEETw==
Subject:
 Re: [PATCH v12 05/15] can: peak_usb: harden channel handling in PCAN-USB FD
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, stable@vger.kernel.org,
 kuba@kernel.org
Date: Sat, 19 Dec 2026 04:23:49 +0000
Message-ID: <179765422900.3144.7385708276606322830@kernel.org>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-5-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-5-adc1da3ca7b8@peak-system.fr>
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

Critical: 0 · High: 0 (4) · Medium: 1 (1) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, a record for a valid channel number (<
  ctrl_count) whose slot is still empty makes the FD decoders return…
- [Low] This commit carries a Fixes: tag (0a25e1f4f185, v4.0-era) and
  will be considered for stable.

Pre-existing issues:
- [High] The PCAN-USB Pro decoders were not hardened like the FD ones.
- [High] Use-after-free in the probe error path of peak_usb_create_dev()
  (pcan_usb_core.c).
- [High] Netdev is exposed before dev_init() completes.
- [High] At this commit, the FD decoders only reject empty slots.
- [Medium] At this commit, when dev_decode_buf() fails,
  peak_usb_read_bulk_callback() dumps urb->transfer_buffer_length bytes.
- [Low] When probing fails after pcan_usb_fd_init() has sent
  drv_loaded(1) and set the LEDs to PCAN_UFD_LED_DEF, the error path…

--

can: peak_usb: harden channel handling in PCAN-USB FD

This commit makes the PCAN-USB FD decoders check each record's channel
number against the adapter's controller count. It also makes them reject
records for empty usb_if->dev[] slots, and clears a channel's slot in
pcan_usb_fd_free(). Before channels are freed, on the probe error path and
in peak_usb_disconnect(), RX is now stopped on all of them: CONNECTED is
cleared under RTNL and the RX anchors are poisoned.

Link: https://lore.kernel.org/r/sashiko-outbox-270975@kernel.org

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> index a1b17e1e6fea6..4d508c68de2c7 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c

[ ... ]

> @@ -574,6 +576,9 @@ static int peak_usb_ndo_open(struct net_device *netdev)
>  	struct peak_usb_device *dev = netdev_priv(netdev);
>  	int err;
>  
> +	if (!test_bit(PCAN_USB_STATE_CONNECTED, &dev->state))
> +		return -ENODEV;
> +

[Severity: Low]
This patch has a Fixes: tag for 0a25e1f4f185, so it is likely to be
picked up for stable. Does it depend on the preceding commit, "can:
peak_usb: replace open-coded bitmask operations with bitops"?

In the baseline tree, PCAN_USB_STATE_CONNECTED is a mask and the state
field is a u32:

#define PCAN_USB_STATE_CONNECTED	0x00000001
...
	u32 state;

and peak_usb_disconnect() does:

	dev->state &= ~PCAN_USB_STATE_CONNECTED;

On its own, this patch would not apply there. If someone resolved the
conflict by hand, test_bit() and clear_bit() would be passed a u32
pointer and would treat the mask values as bit numbers.

The prerequisite has no Fixes: tag. Only its own commit message says "The
next patch relies on this". Could this commit message mention the
dependency too?

[Severity: High]
This isn't a bug introduced by this patch, but does this CONNECTED test
cover the window where the netdev is registered but dev_init() has not
run yet?

peak_usb_create_dev() sets CONNECTED and calls register_candev() before
dev->adapter->dev_init():

	set_bit(PCAN_USB_STATE_CONNECTED, &dev->state);
	...
	err = register_candev(netdev);
	...
	if (dev->adapter->dev_init) {
		err = dev->adapter->dev_init(dev);

During that window, userspace can open or configure the netdev under RTNL
while pdev->usb_if and pdev->cmd_buffer_addr are still NULL. Then
pcan_usb_fd_cmd_buffer() returns NULL, and pcan_usb_fd_start() and
pcan_usb_fd_send_cmd() dereference usb_if.

Suppose the open succeeds and pcan_usb_fd_init() then fails. The
err_out_1/err_out_2 labels kfree() usb_if while this channel's RX URBs
may still be decoding through it. The lbl_unregister_candev path does
not call peak_usb_stop_rx() first.

The later patch in this series, "can: peak_usb: register the netdevs only
once all channels are set up", looks like it closes this window. It moves
register_candev() into peak_usb_probe(), after all channels are created.

[ ... ]

> @@ -1014,6 +1042,13 @@ static int peak_usb_create_dev(const struct peak_usb_adapter *peak_usb_adapter,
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
This isn't a bug introduced by this patch, but can this error path still
touch freed memory if the channel has already been opened?

For channel 0, or the only channel of a single-channel adapter,
pcan_usb_fd_free() sees no siblings and frees the shared objects:

	if (!dev->prev_siblings && !dev->next_siblings) {
		kfree(pdev->cmd_buffer_addr);
		...

Execution then falls through to:

lbl_unregister_candev:
	unregister_candev(netdev);

If userspace opened the netdev before dev_set_bus(dev, 0) failed,
unregister_candev() closes it:

unregister_candev()
  peak_usb_ndo_stop()
    pcan_usb_fd_stop()
      reads/writes pdev->usb_if->dev_opened_count
    pcan_usb_fd_set_bus(dev, 0)
      writes into the command buffer

Clearing CONNECTED in peak_usb_stop_rx() only makes the USB send return
early. The accesses to the freed usb_if and command buffer happen before
that check.

The later patch "can: peak_usb: register the netdevs only once all
channels are set up" removes register_candev() from
peak_usb_create_dev(). After that, this path only frees a device that was
never registered or opened.

[Severity: Low]
This is a pre-existing issue, but should this error path also undo what
pcan_usb_fd_init() told the firmware?

pcan_usb_fd_init() sends pcan_usb_fd_drv_loaded(dev, 1) and sets the LEDs
to PCAN_UFD_LED_DEF. Only pcan_usb_fd_exit() undoes this, with
drv_loaded(0) and PCAN_UFD_LED_OFF.

Neither adap_dev_free nor the probe-time peak_usb_disconnect() calls
dev_exit(), so the adapter stays in its "driver loaded" state until it is
replugged.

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

[Severity: Medium]
This is a pre-existing issue, but this new device-controlled -EINVAL
return reaches the dump in peak_usb_read_bulk_callback():

	err = dev->adapter->dev_decode_buf(dev, urb);
	if (err)
		pcan_dump_mem("received usb message",
			      urb->transfer_buffer,
			      urb->transfer_buffer_length);

Doesn't this print the whole rx_buffer_size buffer, including stale heap
bytes past urb->actual_length? It is printed at KERN_INFO with no rate
limit. A device sending short URBs with an invalid channel nibble could
trigger this on every URB.

The later patch "can: peak_usb: dump undecodable URBs once and rate limit
decode errors" changes this to a rate-limited dump of urb->actual_length
bytes. It also removes the decoder-side dump.

> +
> +	dev = READ_ONCE(usb_if->dev[pucan_msg_get_channel(rm)]);
> +
> +	/* reject records for a channel that is not (or no longer) set up */
> +	if (!dev)
> +		return -EINVAL;

[Severity: Medium]
When the channel number is valid but its slot is still empty, this
-EINVAL propagates out of pcan_usb_fd_decode_buf(), and the rest of the
URB is skipped. Can that drop valid records for a running sibling channel
that are multiplexed in the same URB?

The same URB is also dumped twice with no rate limit. pcan_usb_fd_decode_buf()
dumps it with urb->actual_length:

fail:
	if (err)
		pcan_dump_mem("received msg",
			      urb->transfer_buffer, urb->actual_length);

Then peak_usb_read_bulk_callback() dumps it again with
urb->transfer_buffer_length.

The commit message describes aborting the URB as intended ("Such a record
makes the decoder stop processing the rest of the URB").

Later patches in this series address this:

  - "register the netdevs only once all channels are set up" makes the
    empty-slot case unreachable. Channels that are set up but not started
    are skipped by returning 0.
  - "dump undecodable URBs once and rate limit decode errors" leaves a
    single rate-limited dump.

>  
> -	dev = usb_if->dev[pucan_msg_get_channel(rm)];
>  	netdev = dev->netdev;
>  
>  	if (rx_msg_flags & PUCAN_MSG_EXT_DATA_LEN) {
> @@ -605,10 +612,16 @@ static int pcan_usb_fd_decode_status(struct pcan_usb_fd_if *usb_if,
>  	struct can_frame *cf;
>  	struct sk_buff *skb;
>  
> -	if (pucan_stmsg_get_channel(sm) >= ARRAY_SIZE(usb_if->dev))
> -		return -ENOMEM;
> +	/* Reject invalid channel numbers reported by the firmware */
> +	if (pucan_stmsg_get_channel(sm) >= usb_if->adapter->ctrl_count)
> +		return -EINVAL;
> +
> +	dev = READ_ONCE(usb_if->dev[pucan_stmsg_get_channel(sm)]);
> +
> +	/* reject records for a channel that is not (or no longer) set up */
> +	if (!dev)
> +		return -EINVAL;
>  
> -	dev = usb_if->dev[pucan_stmsg_get_channel(sm)];
>  	pdev = container_of(dev, struct pcan_usb_fd_device, dev);
>  	netdev = dev->netdev;
>  

[Severity: High]
This isn't a bug introduced by this patch, but a non-NULL slot here can
still belong to a channel that is closed or closing.

What happens if a BUSOFF status record for channel 1 arrives on channel
0's RX URB after channel 1's peak_usb_ndo_stop() has already called
close_candev()? It would reach:

pcan_usb_fd_decode_status()
	if (new_state == CAN_STATE_BUS_OFF)
		can_bus_off(netdev);

With restart_ms set, can_bus_off() re-arms restart_work on the closed
netdev. free_candev() can later free the netdev while that work is still
pending. The writes to dev->can.state and pdev->bec are also not
synchronized with open/close.

The later patch "register the netdevs only once all channels are set up"
makes each decoder ignore channels without PCAN_USB_STATE_STARTED, with
decoding under rcu_read_lock(). It also makes peak_usb_ndo_stop() call
synchronize_net() before close_candev(), which closes this window.

> @@ -662,10 +675,16 @@ static int pcan_usb_fd_decode_error(struct pcan_usb_fd_if *usb_if,
>  	struct pcan_usb_fd_device *pdev;
>  	struct peak_usb_device *dev;
>  
> -	if (pucan_ermsg_get_channel(er) >= ARRAY_SIZE(usb_if->dev))
> +	/* Reject invalid channel numbers reported by the firmware */
> +	if (pucan_ermsg_get_channel(er) >= usb_if->adapter->ctrl_count)
> +		return -EINVAL;
> +
> +	dev = READ_ONCE(usb_if->dev[pucan_ermsg_get_channel(er)]);
> +
> +	/* reject records for a channel that is not (or no longer) set up */
> +	if (!dev)
>  		return -EINVAL;

[Severity: High]
This isn't a bug introduced by this patch, but the PCAN-USB Pro decoders
have the same pattern.

In pcan_usb_pro.c, pcan_usb_pro_handle_canmsg() and
pcan_usb_pro_handle_error() only check ctrl_idx against the array size:

	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
		return -EINVAL;

	dev = usb_if->dev[ctrl_idx];
	netdev = dev->netdev;

pcan_usb_pro_free() never clears the slot either. register_candev() runs
before dev_init(), so channel 0 can already be open while dev[1] is still
NULL.

Could a channel 1 record arriving on channel 0's RX URB in that window
dereference NULL in URB completion context?

The later patch in this series, "can: peak_usb: reject records for unset
channels in PCAN-USB Pro", adds the same READ_ONCE() and NULL checks to
both Pro decoders. It also publishes the slot with smp_store_release()
and clears it with WRITE_ONCE() in pcan_usb_pro_free().

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8%40peak-system.fr
