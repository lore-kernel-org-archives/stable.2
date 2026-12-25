Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173107;
	b=j4ayy2AqsTlHfOHBScVkNUIx3wtuZtZ88bGx7dgGoBbyQoyQNGsKFUbD4XJomH7AjsoJ
	 /Ny8tu9nlmL6hZE7bPKQx8eUREdOR6jU9E7iEgCrZramg4Ei/3AQH/gaBuwxVvaKxlFPM
	 1KwVtjbdo0XKOoXUQE69Fv1rDCLsspoPFNPocBk+JKBdNzrBE4tfc9ty9G1471txlvdkl
	 Mfb8oSwTWv1yMZ0r/yY49ILMeX6cQSuC9VmP451hJuwItuoUHO53LhFaN/oV+xyLWkyS+
	 FCuwIPNH/GWiG0kXWw+unqMq613PdTfV8sN3b2cqCmv31j31YiIYLLvZwkAz6aL+GrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173107;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=onYF5CTxaDIluKqAQkGS7cJn1og64tZnm/DJ+88wbk0=;
	b=bFVI0eLhT+exCe7XVPjUCGPwcetAquCP8elnOvUuBJaVKLBrlhaTrg5MeGntV6ieiQJ0
	 KQ0hvi0OTfIBHFmD+SB6OyJ8EA2bpqb9KVIookxZgdQMCudCPRtDy9LJkvTa4iq+7VNQu
	 nLydlOSXuwnfi2evcRGlfcUKPYuOg/jyCvmm3ps/bBmCDC8SIUU1JERu4t4iDYid33bq1
	 v8+Lo/8mYmsygh1YViYKAEqBWpTGXuqJ/hmY5VbMTrVYuZCxV9RC2ZCrXiPh0nSVGy3ZR
	 f7X0oUZstRYRZcVXMTd3JIAaFLUJ99VqMqhw36excyLPThn/aFbwRy4rDLmIAfc3Z/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZspDse2M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F66E606A683;
	Fri, 25 Dec 2026 04:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZspDse2M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A64BA1F00AF1;
	Fri, 25 Dec 2026 04:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798173107;
	bh=onYF5CTxaDIluKqAQkGS7cJn1og64tZnm/DJ+88wbk0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZspDse2Mf5p91/Il5z3XA6RAa+MswgBydXmCmLsFutwafKUQvAvz66pCfum60QVzp
	 /SLjvdlTFAAbjem4qBvdLlFvLeMcx8SpowPNB5JKxWMlV7YtuBWs0W+MCpLWDCTnyx
	 +0kAAUOyqLGR9vKUTFh7yda8I8V0QUwQk9gIV3gmMro/amPRP3LJjQbCMh07Pi1gOU
	 rkuYcdskPTqhwjjVP5lhqg1R9uSrEQalyaW92dwYYsh7ClLStYLqYkbSlT6XnRXFov
	 KBcymyTuCOvYHx7DpeDOTE86COd2tbU1zLIfI1LMD+IQ94SXuxXN5k1C1ZS97svDF8
	 BHmMK2b8GxGyQ==
Subject: Re: [PATCH v4 10/10] can: ems_usb: Call close_candev() before
 ems_usb_write_mode() on close
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 04:31:46 +0000
Message-ID: <179817310624.3130.106392274171106128@kernel.org>
In-Reply-To: <20261223143500.2034586-11-lee@kernel.org>
References: <20261223143500.2034586-11-lee@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 (2) · High: 1 (2) · Medium: 0 (4) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The race this patch describes, restart work against a
  synchronous command on dev->tx_msg_buffer, is closed in…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the error
  path of ems_usb_open() can lead to a use-after-free of the CAN restart…
- [Critical] This problem wasn't introduced by this patch, but the
  restart worker can race with TX URB completions on priv->echo_skb[],…
- [High] This problem wasn't introduced by this patch, but
  ems_usb_control_cmd() sends 19 bytes of uninitialized kernel stack to…
- [High] This problem wasn't introduced by this patch, but
  ems_usb_start_xmit() leaks 16 to 24 bytes of stale kernel memory to…
- [Medium] This problem wasn't introduced by this patch, but other CAN
  USB drivers have the same ordering defect.
- [Medium] This problem wasn't introduced by this patch, but
  ems_usb_close() never sets dev->can.state to CAN_STATE_STOPPED.
- [Medium] This problem wasn't introduced by this patch, but
  ems_usb_set_mode(CAN_MODE_START) discards a failure from…
- [Medium] This problem wasn't introduced by this patch, but
  ems_usb_start_xmit() leaks a TX context when usb_submit_urb() fails.
- [Low] This problem wasn't introduced by this patch, but if the final
  ems_usb_write_mode(dev, SJA1000_MOD_RM) in ems_usb_close() fails, the…

--

can: ems_usb: Call close_candev() before ems_usb_write_mode() on close

This commit moves close_candev() ahead of netif_stop_queue() and
ems_usb_write_mode() in ems_usb_close(). The CAN restart work is then
cancelled before the final reset mode command uses dev->tx_msg_buffer.

Closes: https://sashiko.dev/#/bug/linux-4a4b564c-5831-4ca4-ab7b-5bebfad960f4

> diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
> index cd68d7e8e7851..c0426720d576f 100644
> --- a/drivers/net/can/usb/ems_usb.c
> +++ b/drivers/net/can/usb/ems_usb.c
> @@ -928,14 +928,14 @@ static int ems_usb_close(struct net_device *netdev)
>  	/* Stop polling */
>  	unlink_all_urbs(dev);
>  
> +	close_candev(netdev);
> +

[Severity: High]
Can the race described in the commit message still happen in the open path?

ems_usb_start() in drivers/net/can/usb/ems_usb.c submits the RX URBs first,
and then sends several synchronous commands through the same unlocked
dev->tx_msg_buffer:

	err = ems_usb_control_cmd(dev, CONTR_CAN_MESSAGE | CONTR_CONT_ON);
	...
	err = ems_usb_control_cmd(dev, CONTR_CAN_STATE | CONTR_CONT_ON);
	...
	err = ems_usb_control_cmd(dev, CONTR_BUS_ERROR | CONTR_CONT_ON);
	...
	err = ems_usb_write_mode(dev, SJA1000_MOD_NORMAL);

If restart_ms is small and the device reports bus-off while one of these
commands is outstanding, this sequence looks possible:

ems_usb_open()                        restart worker
  ems_usb_start()
    ems_usb_control_cmd()
      ems_usb_command_msg()
        usb_bulk_msg() waits
                                      can_restart()
                                        ems_usb_set_mode()
                                          ems_usb_write_mode()
                                            ems_usb_command_msg()
                                              memcpy() to tx_msg_buffer

The controller is in reset mode for most of this window, so well behaved
hardware would have to send a stale or initial bus-off report. can_bus_off()
does not check whether open has finished, though.

A retried open also looks exposed at its first
ems_usb_write_mode(dev, SJA1000_MOD_RM), because a failed open leaves the RX
URBs running.

Would it make sense to serialize ems_usb_command_msg() and the active_params
update, for example with a mutex, in addition to the cancellation on close?

[Severity: Critical]
This is a pre-existing issue, but can the restart worker race with TX URB
completions on priv->echo_skb[] and cause a use-after-free or double free of
an echo skb?

can_restart() in drivers/net/can/dev/dev.c flushes the echo skbs without
locking, on the assumption that nothing is in flight:

	/* No synchronization needed because the device is bus-off and
	 * no messages can come in or go out.
	 */
	can_flush_echo_skb(dev);

ems_usb does not kill its TX URBs on bus-off, so a completion can run at the
same time:

restart worker                        TX URB completion
can_restart()                         ems_usb_write_bulk_callback()
  can_flush_echo_skb()                  can_get_echo_skb()
    kfree_skb(priv->echo_skb[i]);
                                          reads the non-NULL slot and
                                          uses the freed skb
    priv->echo_skb[i] = NULL;

With the new order in ems_usb_close(), unlink_all_urbs() still forces TX
completions before close_candev() cancels the work, so the window remains
during close.

Could close kill the RX URBs, cancel restart_work, kill the TX URBs, and then
flush the echo skbs?

The runtime bus-off case would also need the TX URBs quiesced before the
flush, or locking around echo_skb[].

[Severity: Critical]
This isn't a bug introduced by this patch, but can the error path in
ems_usb_open() lead to a use-after-free of the CAN restart work?

If ems_usb_start() fails after submitting the RX URBs, for example because a
control command stalls or times out, it returns without killing them.
ems_usb_open() in drivers/net/can/usb/ems_usb.c then only does this:

	err = ems_usb_start(dev);
	if (err) {
		...
		close_candev(netdev);

		return err;
	}

The RX URBs keep resubmitting themselves. With restart_ms set, a later
bus-off CAN_STATE message can arm restart_work again after it was cancelled:

ems_usb_read_bulk_callback()
  ems_usb_rx_err()
    can_bus_off()
      schedule_delayed_work(&priv->restart_work, ...)

If the device is then unplugged, ndo_stop is not called because the interface
never came up. ems_usb_disconnect() frees the memory while the work may still
be pending or running:

	kfree(dev->tx_msg_buffer);

	free_candev(dev->netdev);

A retried open also overwrites rxbuf[] and rxbuf_dma[] while the old URBs are
live, which leaks the old coherent buffers. It fails with -EBUSY if intr_urb
is still active.

Should this error path call unlink_all_urbs() before close_candev(), as
ems_usb_close() does?

[Severity: Medium]
This is a pre-existing issue in files this patch does not touch, but do other
CAN USB drivers need the same reordering?

These close functions send the controller stop command before close_candev()
cancels restart_work:

drivers/net/can/usb/ucan.c:ucan_close()
	ret = ucan_ctrl_command_out(up, UCAN_COMMAND_STOP, 0, 0);

drivers/net/can/usb/usb_8dev.c:usb_8dev_close()
	err = usb_8dev_cmd_close(priv);

drivers/net/can/usb/nct6694_canfd.c:nct6694_canfd_close()
	nct6694_canfd_stop(ndev);

If a bus-off restart is pending or running at that point, can it restart the
controller after the stop command and wake the TX queue again?

>  	netif_stop_queue(netdev);
>  
>  	/* Set CAN controller to reset mode */
>  	if (ems_usb_write_mode(dev, SJA1000_MOD_RM))
>  		netdev_warn(netdev, "couldn't stop device");

[Severity: Low]
This is a pre-existing issue, but if this ems_usb_write_mode() call in
ems_usb_close() (drivers/net/can/usb/ems_usb.c) fails or times out while the
device stays connected, can the controller remain active on the CAN bus with
the interface down?

The failure is only logged, and ems_usb_close() returns 0.

ems_usb_write_mode() also updates the cached mode before the device has
accepted the command, so the two can differ until the next mode change:

	dev->active_params.msg.can_params.cc_params.sja1000.mode = mode;

	return ems_usb_command_msg(dev, &dev->active_params);

Would a retry be worthwhile here?

[Severity: Medium]
This isn't a bug introduced by this patch, but should ems_usb_set_mode() in
drivers/net/can/usb/ems_usb.c return the error when the same helper fails
during a bus-off restart?

	case CAN_MODE_START:
		if (ems_usb_write_mode(dev, SJA1000_MOD_NORMAL))
			netdev_warn(netdev, "couldn't start device");

		if (netif_queue_stopped(netdev))
			netif_wake_queue(netdev);
		break;

If usb_bulk_msg() times out or returns -EPIPE here, the queue is woken and 0
is returned. can_restart() in drivers/net/can/dev/dev.c then counts the
restart as successful and never reaches its recovery branch:

	err = priv->do_set_mode(dev, CAN_MODE_START);
	if (err) {
		netdev_err(dev, "Restart failed, error %pe\n", ERR_PTR(err));
		netif_carrier_off(dev);

The carrier stays on although the MOD_NORMAL command failed.

[Severity: High]
This is a pre-existing issue, but does ems_usb_control_cmd() in
drivers/net/can/usb/ems_usb.c send uninitialized kernel stack to the device?

	struct ems_cpc_msg cmd;

	cmd.type = CPC_CMD_TYPE_CONTROL;
	cmd.length = CPC_MSG_HEADER_LEN + 1;

	cmd.msgid = 0;

	cmd.msg.generic[0] = val;

ems_usb_command_msg() copies msg->length + CPC_MSG_HEADER_LEN bytes, which is
23 bytes here, and only 4 of them are initialized. The other 19 bytes are
ts_sec, ts_nsec and the rest of the generic[] payload.

ems_usb_start() does this three times on each successful open. Builds with
INIT_STACK_ALL_ZERO hide the problem.

Could cmd be zero-initialized?

[Severity: High]
This isn't a bug introduced by this patch, but can ems_usb_start_xmit() in
drivers/net/can/usb/ems_usb.c send stale kernel memory to the device with
every CAN frame?

The TX buffer is allocated without zeroing:

	buf = usb_alloc_coherent(dev->udev, size, GFP_ATOMIC, &urb->transfer_dma);

Only msg->type, msg->length, can_msg.id, can_msg.length and up to cf->len
data bytes are then written, but the full size is transmitted:

	usb_fill_bulk_urb(urb, dev->udev, usb_sndbulkpipe(dev->udev, 2), buf,
			  size, ems_usb_write_bulk_callback, context);

That leaves 16 to 24 of the 31 bytes uninitialized: the CPC header, msgid,
ts_sec, ts_nsec, unused data bytes and tail padding.

When the buffer comes from a DMA pool, some of those bytes overlap the
struct dma_block free list metadata in mm/dmapool.c, so parts of a kernel
pointer and a DMA address may be included. init_on_alloc hides this when it
is enabled.

Could the buffer be zeroed after allocation?

[Severity: Medium]
This is a pre-existing issue, but does ems_usb_start_xmit() in
drivers/net/can/usb/ems_usb.c leak a tx_contexts[] slot when usb_submit_urb()
fails, for example with -ENOMEM?

The slot is claimed before submission:

	context->echo_index = i;

The error branch releases everything else, but does not set echo_index back
to MAX_TX_URBS:

	err = usb_submit_urb(urb, GFP_ATOMIC);
	if (unlikely(err)) {
		can_free_echo_skb(netdev, context->echo_index, NULL);

		usb_unanchor_urb(urb);
		usb_free_coherent(dev->udev, size, buf, urb->transfer_dma);

		atomic_dec(&dev->active_tx_urbs);

The completion handler never runs for a URB that was not submitted, so the
slot stays in use until unlink_all_urbs() runs.

After 10 such failures, every transmit takes the "couldn't find free context"
branch and returns NETDEV_TX_BUSY without stopping the queue.

>  
> -	close_candev(netdev);
> -
>  	return 0;
>  }

[Severity: Medium]
This isn't a bug introduced by this patch, but should ems_usb_close() in
drivers/net/can/usb/ems_usb.c set dev->can.state to CAN_STATE_STOPPED before
returning?

The only place the driver assigns that state is ems_usb_probe(). After the
interface is brought down, can_fill_info() in drivers/net/can/dev/netlink.c
still exports the last operational state:

	nla_put_u32(skb, IFLA_CAN_STATE, state) ||

So after ip link set canX down, ip -details link show canX can keep reporting
ERROR_ACTIVE, ERROR_WARNING or BUS_OFF. Other drivers such as usb_8dev, ucan,
mcba_usb and esd_usb set CAN_STATE_STOPPED when stopping.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223143500.2034586-1-lee%40kernel.org
