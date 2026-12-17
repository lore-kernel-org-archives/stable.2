Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483546;
	b=oTi5qnSdmzHgMtB82lxKelwi7YpmYgvqS+zDTyyxfGmNft/GSuhObI4s79OLKeo/1o9O
	 zoXFzbsIBjhPtoZIDGgkCOtGtGWigv5XJExK+OAW393uJZqJQ8mlfCJoq7xlMaNA5/vFa
	 KfJxo/nrehzNyvGmfGDKLFPqc50mWOGXS3v9NKKnKBqT7owV6e0xGau0qKrldjgeBhPzL
	 FwCGQT5Zhf25p2NQ2I0JPwkg8LtwKV2TVPooQkkLAi9SMi7vqHTagTf8BUXQAPyhwkhI/
	 JpAlRG8PnLnO3CoLmG1KQqhX7oylQy53g+DeZGKi8xZbuFwJrCimthMLU9jdjqWiAqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483546;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8shaSAkCQuF4ou4tAeNCDNfGzylUGarOLAYrtdsYNiY=;
	b=SXDBkX3xZxu5nbnSo7/7WuBGurAp+JE+f37YNObc4qpKWiQzW1lFpX0X4lsrbTq08l5u
	 2DGfRCEgmsTtOS41NUHNrxjG271wrR6Gd8cdE9JkIuyLBV3TdL8dkLVR9GfJW6XJ4bXCc
	 P14oLxH4KYfxgyoyTLNyGhudHXQPlAyTeGz9Qr1ePpDpglgjABZ5WUTAmXF9pHlQrk6/S
	 +fNTIszhnxoaPKB7x0HGk1k3cknf5hcZ8b/v5TnLRoyvTZ0MGUn2k0UVJxKsM3nIfA0Aj
	 n9j+EuG5/l0njrFaOseqQYlTqFAjPQuunHqpyrdYmw6LTUSKMxe+yCY3RAeAAMmPYYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMiRqbKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670DE606A32D;
	Thu, 17 Dec 2026 04:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CMiRqbKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D461F01564;
	Thu, 17 Dec 2026 04:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797483546;
	bh=8shaSAkCQuF4ou4tAeNCDNfGzylUGarOLAYrtdsYNiY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CMiRqbKjebtH90yJwXFrGbjf/FJOF0ZcrP/p1HiFI0e6tmsGtRLN8BirS7Z5O9ntP
	 GWMUgfjKqT1El27LUVJ1+OwfIi5nWNfD00NgIJu0tcZOjWSrCzFyfO5ckGkVA1qwVU
	 ScSQ5o827u4AE6B9UnOF6XaBiM4sBQEnN4wj/CissfE+X/fQwwzXZYArKrN8Fe6te2
	 eJmbz4GZmIMDt3eAGEvv9n7fp0XfujaOXDSJsNs7oaDlYrHKf0kB96z9bxowelm1R+
	 iVSFwHbsixZ0M1cZo5ECNJsqFQ5bms+uP91EdNcEShV7k++dVMw4g9b2Suxak7vLcr
	 /eLAE45oiesww==
Subject: Re: [PATCH v11 07/15] can: peak_usb: reject records for unset
 channels in PCAN-USB Pro
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, stable@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 04:59:05 +0000
Message-ID: <179748354507.3144.3195060162573549284@kernel.org>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-7-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-7-f90986b7ff65@peak-system.fr>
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

- [Medium] The commit says it "does not depend on the rest of the series,
  so that it can be backported alone" (Cc: stable).

--

can: peak_usb: reject records for unset channels in PCAN-USB Pro

With this patch, the PCAN-USB Pro decoders reject records whose channel
slot in usb_if->dev[] is NULL. pcan_usb_pro_init() now publishes the slot
with smp_store_release(), and pcan_usb_pro_free() clears it. The patch is
tagged for stable and is described as backportable on its own.

Link: https://lore.kernel.org/r/179713761751.3133.331873182762176585@kernel.org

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
>  
>  	skb = alloc_can_skb(netdev, &can_frame);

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

[Severity: Medium]
Is clearing the slot here enough when this patch is backported to stable
by itself? The commit message says:

  This patch does not depend on the rest of the series, so that it can be
  backported alone.

The WRITE_ONCE() only unpublishes the slot. It does not wait for a decoder
that has already loaded the pointer. After dev_free() returns,
peak_usb_create_dev() frees the channel with unregister_candev() and
free_candev().

In this tree, the peak_usb_stop_rx() call before dev_free() covers that:

drivers/net/can/usb/peak_usb/pcan_usb_core.c:peak_usb_create_dev() {
    ...
adap_dev_free:
	...
	peak_usb_stop_rx(dev);

	if (dev->adapter->dev_free)
		dev->adapter->dev_free(dev);
    ...
}

peak_usb_stop_rx() poisons the RX anchors of channel 1 and channel 0. It
was added by "harden channel handling in PCAN-USB FD", which is not tagged
for stable. Without that commit, the code looks like the baseline:

drivers/net/can/usb/peak_usb/pcan_usb_core.c:peak_usb_create_dev() {
    ...
adap_dev_free:
	if (dev->adapter->dev_free)
		dev->adapter->dev_free(dev);

lbl_unregister_candev:
	unregister_candev(netdev);
    ...
lbl_free_candev:
	free_candev(netdev);
    ...
}

In such a backport, a channel 0 RX completion could race with a channel 1
probe that fails in dev_set_bus(dev, 0):

channel 0 RX completion
pcan_usb_pro_handle_canmsg()
    dev = READ_ONCE(usb_if->dev[1]);   /* gets ch1 */
    <preempted>

                         channel 1 probe failure
                         peak_usb_create_dev()
                             dev_free() -> pcan_usb_pro_free()
                                 WRITE_ONCE(...->dev[1], NULL);
                             unregister_candev(netdev);
                             free_candev(netdev);

    netdev = dev->netdev;              /* ch1 already freed */
    alloc_can_skb(netdev, ...);
    netif_rx(skb);

pcan_usb_pro_handle_error() follows the same pattern and can also reach
can_bus_off(netdev).

The synchronize_net() in unregister_netdevice_many_notify() only waits out
completions that run in softirq or hardirq context. Host controllers
without HCD_BH can give back URBs from task context.

vhci_hcd (USB/IP) is one example. It calls usb_hcd_giveback_urb() from its
RX kthread, so the decoder can be preempted and runs outside any RCU
read-side section. A remote USB/IP server could pose as a PCAN-USB Pro and
fail the channel 1 control transfer to reach adap_dev_free.

This is still better than the baseline, where every later record uses the
stale slot. Could the commit message say that clearing the slot relies on
peak_usb_stop_rx()? Or could "harden channel handling in PCAN-USB FD" go
to stable as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-canfd_check_channel_idx-v11-0-f90986b7ff65%40peak-system.fr
