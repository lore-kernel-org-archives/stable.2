Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654232;
	b=m5xwhf3PiaKKGFybW2yXWLzu1N0NlJ3OpSQPXoXMbgX/jPmctDxDVheyv3mKghQjmO9n
	 I7IC0DXb24zMZKIzIHpc8aGIg+jZFPlEuKNFmbzXGE0ANiNG6FD6hlTRTPDyjwAacYMu4
	 d78EZjybK3vppIt6AF+kBEOJ8ywYfFduks/RCktfPFGa7rjDMO4IHpfY7BKOmvruWTpB8
	 yk+NZl/xrFlGaeQI4pznmX0dnemOrzU2QI8FIwkr1TTJ1Q2Lk25GSkh2HriYZ/gJ0OE52
	 4UKZOoBOWV4O/X2vnhu9rBWtOWOujY0Lo9vjsHsDdU2DrsKdZxXG1FE7agcFwVCHz4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654232;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pBeBJ5UaModZRk3LlKl0EXHbRRwMVWkC8mVH0S8E/4E=;
	b=chv2dkVahUDxyF943o/rriQ237TVHYEjmUHfjPVeVpfSbaz6V+aNg3/J5dOy0xnK4mgp
	 9PBlO8KpE1FXrwvTqWxXSGp+DpbKNDwI+lXNqgFCbA7WONoZYx0RWkK56eJnDCdIckwtO
	 mTqkcO3xuKWiL7MmHB4XkOIQW6rzz1sKXhJZ5CjKMwFLvAxOb42RjZYR5eLiEb/lRQKt+
	 WpKdvkRDS2hO9O0tbNDkKD0cU4b2wRFAZAylNUhAAPushcGK4XTs34p9iOMMT30KwuYL+
	 lBuzt7Pm5DNYIeWZiDTLcCwgoHFfsL2cEbeRUPb/hIUKx86WP606jWqz/tXgUUwsKGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYQ5P1of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF25606A680;
	Sat, 19 Dec 2026 04:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYQ5P1of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70BC1F000DC;
	Sat, 19 Dec 2026 04:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654231;
	bh=pBeBJ5UaModZRk3LlKl0EXHbRRwMVWkC8mVH0S8E/4E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CYQ5P1ofvYMOAIstoQp1iVX15ZIIJDtvUjYXT9MIj4F/BqhTET9v2zJ6ExYVNz6Qx
	 iTciFRR6N5vDJY3uzz+kvLMpRIIQz0LHzP4gVGKNEl/w/onUoJjoFsfQNbnVSPaKT3
	 baHBw7rCpOoER6g8QLfaiR2X9TQdHqz6dSCXvtVGo5iN88403Vp6coBUbe6ZqcoFWa
	 RPJf+56cYUFAMJPio+ePviU+m4g6Oz2S+011WcKaH+GZEMMEhpzvYmJipzi4VYt1rZ
	 7RnOgpsyLYQymlZZwCaZxR3z+bIpxR+e1uCVZ3AS0SjHJQm7NDM6clyRC7UyKzKoEm
	 cNLBgtWKgvfHg==
Subject: Re: [PATCH v12 07/15] can: peak_usb: reject records for unset
 channels in PCAN-USB Pro
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, stable@vger.kernel.org,
 kuba@kernel.org
Date: Sat, 19 Dec 2026 04:23:50 +0000
Message-ID: <179765423042.3144.7173993787796513581@kernel.org>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-7-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-7-adc1da3ca7b8@peak-system.fr>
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

- [Low] The stable-backport guidance in the commit message states the
  patch order wrongly and contradicts itself.

Pre-existing issues:
- [High] Baseline decision: false (resolved later in the series).
- [High] Baseline decision: false (pre-existing, fixed later in the
  series).

--

can: peak_usb: reject records for unset channels in PCAN-USB Pro

This commit makes the PCAN-USB Pro decoders reject records for a channel
whose usb_if->dev[] slot is empty, and clears the slot of a channel in
pcan_usb_pro_free(). Slots are published with smp_store_release() and read
with READ_ONCE().

Link: https://lore.kernel.org/r/179713761751.3133.331873182762176585@kernel.org
Link: https://lore.kernel.org/r/179748354507.3144.3195060162573549284@kernel.org

> This patch applies on its own, without the rest of the series.
> Backported alone, it leaves one narrow window: clearing the slot does
> not wait for a decoder that has already read it. unregister_candev(),
> called right after dev_free(), waits for it with synchronize_net() when
> the host controller gives back URBs in interrupt or softirq context, as
> hardware controllers do, but not with vhci_hcd (USB/IP), which gives
> them back from a kernel thread. "harden channel handling in PCAN-USB
> FD", later in this series, closes it by stopping the RX URBs of all the
> channels before dev_free().

[Severity: Low]
Is "later in this series" accurate here? "harden channel handling in
PCAN-USB FD" (d71ac3d00f9e) is already an ancestor of this commit. It is
the commit that adds the peak_usb_stop_rx() calls this patch depends on:

peak_usb_create_dev() {
    ...
adap_dev_free:
	...
	peak_usb_stop_rx(dev);

	if (dev->adapter->dev_free)
		dev->adapter->dev_free(dev);
    ...
}

peak_usb_disconnect() {
    ...
	/* stop RX on all channels before unregistering and freeing them */
	peak_usb_stop_rx(usb_get_intfdata(intf));
    ...
}

The last paragraph of the message also says the FD decoders handle an
empty slot this way "since" that commit. That puts the commit earlier,
which contradicts "later".

The FD commit has no Cc: stable tag. This one has the tag and says it
applies on its own. Suppose a stable tree takes only this patch. On the
probe-failure path, pcan_usb_pro_free() could then clear the slot while
channel 0's RX URBs on the shared endpoint are still live. Could
pcan_usb_pro_handle_canmsg() or pcan_usb_pro_handle_error() then
dereference a channel that free_candev() has already freed?

A real unplug or unbind is not affected, because usb_unbind_interface()
calls usb_disable_interface() before driver->disconnect(). This tree has
no runtime problem either, since the FD patch is already applied.

Could the message say that the prerequisite comes earlier in the series?
It could also be listed as a stable dependency.

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
> index e38aee7834cef..9e2f48683a9d2 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
> @@ -543,7 +543,12 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
>  	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
>  		return -EINVAL;
>  
> -	dev = usb_if->dev[ctrl_idx];
> +	dev = READ_ONCE(usb_if->dev[ctrl_idx]);
> +
> +	/* reject records for a channel that is not (or no longer) set up */
> +	if (!dev)
> +		return -EINVAL;
> +
>  	netdev = dev->netdev;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The new
check covers an empty slot, but it does not cover usb_if itself being
NULL.

At this revision, peak_usb_create_dev() calls register_candev() before
dev_init(). So can0 can be opened while pcan_usb_pro_init() is still
running its synchronous control transfers. During that time pdev->usb_if
is still NULL, because alloc_candev() zeroes it. It is only set near the
end of init:

pcan_usb_pro_init() {
    ...
	pdev->usb_if = usb_if;
	/* publish dev to the decoders */
	smp_store_release(&usb_if->dev[dev->ctrl_idx], dev);
    ...
}

In that window, pcan_usb_pro_decode_buf() takes usb_if without a check
and passes it to the record handlers:

	struct pcan_usb_pro_interface *usb_if = pcan_usb_pro_dev_if(dev);

pcan_usb_pro_start() also dereferences it directly:

	if (pdev->usb_if->dev_opened_count == 0) {

If can0 is opened during channel 0's own dev_init(), can either of these
oops on a NULL usb_if?

The later commit "register the netdevs only once all channels are set up"
in this series fixes this. At the end of the series,
peak_usb_create_dev() no longer calls register_candev(), and
peak_usb_probe() registers the netdevs only after every channel's
dev_init() has set pdev->usb_if.

[ ... ]

> @@ -981,6 +992,9 @@ static void pcan_usb_pro_exit(struct peak_usb_device *dev)
>   */
>  static void pcan_usb_pro_free(struct peak_usb_device *dev)
>  {
> +	/* clear this channel's slot: dev is going to be freed */
> +	WRITE_ONCE(pcan_usb_pro_dev_if(dev)->dev[dev->ctrl_idx], NULL);
> +
>  	/* last device: can free pcan_usb_pro_interface object now */
>  	if (!dev->prev_siblings && !dev->next_siblings)
>  		kfree(pcan_usb_pro_dev_if(dev));

[Severity: High]
This isn't a bug introduced by this patch. The new WRITE_ONCE() runs
before the kfree() and is fine. But can the shared usb_if be used after
it is freed on the probe error path?

In peak_usb_create_dev(), the adap_dev_free path calls dev_free() before
unregister_candev():

adap_dev_free:
	...
	peak_usb_stop_rx(dev);

	if (dev->adapter->dev_free)
		dev->adapter->dev_free(dev);

lbl_unregister_candev:
	unregister_candev(netdev);

Channel 0 has no siblings yet, so pcan_usb_pro_free() frees the shared
usb_if. If can0 was opened meanwhile and dev_set_bus() then fails,
unregister_candev() closes the open netdev:

unregister_candev()
  ...
    peak_usb_ndo_stop()
      pcan_usb_pro_stop()
        if (pdev->usb_if->dev_opened_count == 1)
        ...
        pdev->usb_if->dev_opened_count--;

Does pcan_usb_pro_stop() then read and write the freed usb_if?

The later commit "register the netdevs only once all channels are set up"
in this series fixes the ordering. At the end of the series,
peak_usb_create_dev() never registers a netdev, so the adap_dev_free path
only runs dev_free() on an unregistered device.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8%40peak-system.fr
