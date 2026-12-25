Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173101;
	b=AGMeAqHCyKwOuyvfWhQpBxqjlKcZXRwy2HtiwhiX478XFJp1BgN5nrq7E377vgA3+0CY
	 7LtpGzN7IpuSYtGFj3DHL25N5UC5nWdH6f0J3OQ2BG3VVlIQ3hm2y5EdHbSJstgibL0pd
	 jaNzocusAo0C0jCUA6j/qI/ZSMX7dhxPKFbSRzOfqkfr4IHnVXgYZ4ehHff+VSMtNoGBP
	 LvbU/fNHQA4BmUdtDZ0E4DfHBFjBReL3tJ9f+HvfsQ3iHRdozP697Xd5MVexrjPJMGGUq
	 M2J3GHI1JHHGIqTpZx6Mbjxdbvrln7LLGnOCXUpEeTrRelMIpsBWsFl4qZ+GaP1ekHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173101;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lED8jcE/P433w7c9T1AlnUT4RB5mr6AJpwANwWYSdLU=;
	b=1BeYx7onpRGRRaSDSPA5PeuiKPycbA5x6BT8fXQheI7bZHpkPyEmqnCz8WsBasMAMEDC
	 KTjzvl3459nrY0URrStb/undYpxrZ2+MIADg3V3fVB+IQe3/oZRze4KnyKTVuHQvuADNx
	 G/uy5tmFUhftZZpYX/58O/bbCv/fxo303erxZUzAhV2KipThVHtNeUFLTFkDPVkRVMy4k
	 hwfs9849jTIj73EScX2S84L1XGhH/kvbaKvg2uPclN46iohQnMpEf083bFWd72oH1oxb2
	 ZVMtfMgs8yBzcuU9aXOFVAiMRW3zjS3DB/w/gcOWGglIK33o40FEXb8LsgU+Bz4TThw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMcv0Z4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D26FF606A689;
	Fri, 25 Dec 2026 04:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aMcv0Z4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5AF01F000D9;
	Fri, 25 Dec 2026 04:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798173101;
	bh=lED8jcE/P433w7c9T1AlnUT4RB5mr6AJpwANwWYSdLU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aMcv0Z4Ya+mZxHKklRlhALk1Lv2NEDbdL63YwGQYHt8hDGlCgWxdKfbG+yd51Q5hu
	 vW+BzMMAa+CWaR4W4rgQDAeN5xYF8ifNrDM0O0rzvHFcKsx1Y+ba+eRJt/bRj9/16s
	 tUcruoVJF7URAroPncTLlZybHHc1X4doEGPeALQ4TwYrzQYv0B3SCewO9XnkJdR9J1
	 /R9aGp9Dr51AM8lXjkR5/vgEip4EwnQnRQHl2f4vSsyN09CW+7rYqHH9rd8qyDES3r
	 0hpXaXuh/Qu+P9mKQpe6pA+DdYJWbES9Be/k51N/OLPhf7c09lqkhpx/Ew0L9wjq2C
	 B15PFDdS7QLsg==
Subject: Re: [PATCH v4 04/10] can: f81604: Anchor TX URBs to urbs_anchor
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 04:31:40 +0000
Message-ID: <179817310035.3130.4218603888971315896@kernel.org>
In-Reply-To: <20261223143500.2034586-5-lee@kernel.org>
References: <20261223143500.2034586-5-lee@kernel.org>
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

- [Low] The commit message overstates how the bug is reached.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  f81604_read_int_callback() checks urb->actual_length before…
- [High] This problem wasn't introduced by this patch, but bus-off
  recovery can free the echo skb twice.

--

can: f81604: Anchor TX URBs to urbs_anchor

This commit anchors the TX URB to priv->urbs_anchor in f81604_start_xmit()
before it is submitted, and unanchors it if usb_submit_urb() fails. This lets
f81604_unregister_urbs() kill in-flight TX URBs.

> f81604_start_xmit() submits write_urb without anchoring it to
> priv->urbs_anchor.  As a result, f81604_unregister_urbs() does not kill
> in-flight TX URBs on close or disconnect, allowing
> f81604_write_bulk_callback() to dereference the freed net_device after
> free_candev().

[Severity: Low]
The code change looks correct, but is this description of the trigger
accurate for an ordinary unplug or driver unbind?

f81604_driver does not set soft_unbind, so usb_unbind_interface() in
drivers/usb/core/driver.c disables the interface before calling
f81604_disconnect():

	if (!driver->soft_unbind || udev->state == USB_STATE_NOTATTACHED)
		usb_disable_interface(udev, intf, false);

	driver->disconnect(intf);

That reaches usb_disable_endpoint(), which flushes every queued URB on the
endpoint, anchored or not:

	ep->enabled = 0;
	usb_hcd_flush_endpoint(dev, ep);

On a plain close, f81604_close() can leave the TX URB running, but it does
not free the net_device.

The use-after-free seems reachable only on narrower paths:

- the failure_cleanup path in f81604_probe(), which calls
  f81604_disconnect() directly while the endpoints are still enabled

- a completion still queued on the HCD giveback BH list when the endpoint
  flush returns

Could the commit message describe these triggers instead, so that stable
backporters can judge the impact?

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index 22a6cfa5de9a3..fa14b6839e053 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c
> @@ -992,8 +992,10 @@ static netdev_tx_t f81604_start_xmit(struct sk_buff *skb,
>  
>  	can_put_echo_skb(skb, netdev, 0, 0);
>  

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
bus-off recovery free the echo skb stored here twice?

can_restart() in drivers/net/can/dev/dev.c flushes the echo skb from process
context, on the assumption that nothing is in flight:

	/* No synchronization needed because the device is bus-off and
	 * no messages can come in or go out.
	 */
	can_flush_echo_skb(dev);

This driver does not appear to guarantee that. can_bus_off() does not kill
the pending TX URB, and the interrupt URB keeps running.

can_flush_echo_skb() in drivers/net/can/dev/skb.c then has an unlocked window
between the free and the clear:

	if (priv->echo_skb[i]) {
		kfree_skb(priv->echo_skb[i]);
		priv->echo_skb[i] = NULL;

If the TX URB completes with an error such as -EPROTO or -EPIPE in that
window, can the same skb be freed again?

can_restart()
  can_flush_echo_skb()
    kfree_skb(priv->echo_skb[0])
                              f81604_write_bulk_callback()
                                can_free_echo_skb(netdev, 0, NULL)
                                  dev_kfree_skb_any(skb)
    priv->echo_skb[0] = NULL

f81604_handle_tx() looks able to do the same, if a further interrupt packet
moves priv->can.state out of CAN_STATE_BUS_OFF and also reports
F81604_SJA1000_IRQ_TI.

f81604_close() has a variant of this race, because it calls close_candev()
before f81604_unregister_urbs(). That variant is fixed later in the series by
"can: f81604: Unregister URBs before close_candev() and cancelling work", but
the restart path is still exposed at the end of the series.

> +	usb_anchor_urb(write_urb, &priv->urbs_anchor);
>  	ret = usb_submit_urb(write_urb, GFP_ATOMIC);
>  	if (ret) {
> +		usb_unanchor_urb(write_urb);
>  		netdev_err(netdev, "%s: failed to resubmit tx bulk urb: %pe\n",
>  			   __func__, ERR_PTR(ret));
>  

[Severity: High]
This isn't a bug introduced by this patch, but can
f81604_read_int_callback() in the same file keep resubmitting a failing
interrupt URB?

The callback checks urb->actual_length before urb->status:

	if (urb->actual_length < sizeof(*data)) {
		netdev_warn(netdev, "%s: short int URB: %u < %zu\n",
			    __func__, urb->actual_length, sizeof(*data));
		goto resubmit_urb;
	}

	switch (urb->status) {
	case 0: /* success */
		break;

	case -ENOENT:
	case -EPIPE:
	case -EPROTO:
	case -ESHUTDOWN:
		return;

An interrupt URB that fails with -EPROTO, -EPIPE or -ESHUTDOWN normally
completes with actual_length 0. It would then take the short-packet branch
and never reach the status cases that are meant to stop resubmission.

After an unplug, this looks like it repeats until the hub driver marks the
device gone. If the endpoint keeps stalling with -EPIPE, there is no
driver-side exit from the loop.

Each pass also prints one netdev_info() and one netdev_warn() from completion
context, and neither is rate limited.

Similar loops were fixed in other CAN USB drivers. Commit c7f33023308f ("can:
mcba_usb: cancel urb on -EPROTO") notes that resubmitting these URBs can
"cause stalls, especially on slower CPUs", and commit bd352e1adfe0 ("can:
ems_usb: cancel urb on -EPIPE and -EPROTO") made the same change in an
interrupt URB callback.

Should the status switch run before the length check, as it already does in
f81604_read_bulk_callback()? The code is unchanged at the end of the series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223143500.2034586-1-lee%40kernel.org
