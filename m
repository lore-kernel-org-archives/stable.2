Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880577;
	b=Zk967P7C2zgP0AdM8aY7QGpghe2drx2/Td2zJVvc0K90Q2jrXq6Pi3SzZUvVNye67bkR
	 KMr1PvwqhamBFWeg18kpK3ChiCPwGlJ50aPoHdYehmzH7zyQ2nixmQQjEyUjvQ2Sw+KyI
	 DLwSd4cJyK4CrfHaqpChNXQaH8j0qiNgQGr4Es92dEEFX2rU30erAyj2ZIyMojt/uVZ44
	 cWxmwZkvHwS6lQL/nSsPHiVO37lblwOg/cn+y8zYhPEERegsMI+IwvViuFGS8FMkq+041
	 cL9MBPkLQYE2B+AVNfdU6fK2LcqvoG6P55tkKOMLq81NCKLmQlMPhsBFmHtPZ2vvnMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880577;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=P1lWU3NCJ509HFfUC4OByqdjXqP693JwENvHUGUthd4=;
	b=fuOjsk+smIsgLdlDktu/R9lCSuI43l8m5LyjWBQpDzGPRXf7lJ9QFa+ovdn6dHgpnqtT
	 GmlJcH+Ov1xmxQOxDV9tBIRIdnvp4Tna0iXaVoSOcMp3KPh5u9sL4B1Pzof+q7l90n5bW
	 VRiHk/m+R+7tM4WqmWNji/sF6fHLbVOYOJ5/i9j9hOdkcvvEGNirSbpV1kpJk/7hBRPkN
	 2xqdo7jOV6ClkspgMx+LncUEq7CGCp6cKtvNmsEkl819a6AIGRE/DgsTMHWky4vpDdFiB
	 nmwP5I2bgDl2Z/pJ1Ppa5uCd4Jxs5pCs/db0ClikTnIkR8rMjEiuzj4exfsKLGlW/hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5aKc1qq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA732606A628;
	Mon, 21 Dec 2026 19:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5aKc1qq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D27171F000DA;
	Mon, 21 Dec 2026 19:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880577;
	bh=P1lWU3NCJ509HFfUC4OByqdjXqP693JwENvHUGUthd4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=L5aKc1qqy1fDdPYyvSQ4W2ej2o0nzwzJecf9hA0BxQe0zrs6p4LmeqdrqwxFzPAzi
	 24l9pm+qnPUI56oNfCzpgjmauJGilvoiwZ44+ToS7hasRmqX6DIY8dCSdsJgu1enCf
	 YP+Z+gvoQZdZqTIgVTR6VY7MHgJXNPEznwYj0+4hsMvyVKCxRIMe/D4ImPOdWorY7f
	 XEbmTqwAzuQnvecghW0g7cwlx+ztDZjbXeO9LYNj24TLY53gHorcVaoCU8tMHSh9yQ
	 F8U8rDP/w1YRCFXXjxShi/tKhDvGECWqObxZ/6HkPBkw3N+t9SN4fYd9NEz6kfPh8U
	 7NIiafuBa33Tw==
Subject: Re: [PATCH net] can: mcba_usb: stop the RX URBs when probe fails
From: netdev-bot+sashiko@kernel.org
To: liuc63@xiaopeng.com
Cc: mkl@pengutronix.de, mailhol@kernel.org, linqj@xiaopeng.com,
 yashi@spacecubics.com, remigiusz.kollataj@mobica.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Mon, 21 Dec 2026 19:16:16 +0000
Message-ID: <179788057636.3130.14097109340254378458@kernel.org>
In-Reply-To: <20261220060847.1690659-1-liuc63@xiaopeng.com>
References: <20261220060847.1690659-1-liuc63@xiaopeng.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new mcba_urb_unlink() call on the probe error path in
  mcba_usb_probe() (drivers/net/can/usb/mcba_usb.c:887) can free the RX…
- [Low] The commit message understates what the change fixes.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  copies the pattern and its commit message cites it as the reference:…

--

can: mcba_usb: stop the RX URBs when probe fails

This commit adds a call to mcba_urb_unlink() on the
cleanup_unregister_candev error path of mcba_usb_probe(). The goal is to
kill the URBs submitted by a partially successful mcba_usb_start() before
the net device is freed. It copies the teardown order already used in
mcba_usb_disconnect().

> mcba_usb_start() submits the RX URBs and reports failure when it could not
> set up all of them, or nothing at all.  The error path in
> mcba_usb_probe() then unregisters and frees the net device without
> killing the URBs that were already submitted, so their completion handler
> can still run with a pointer to the private area of the freed device.

[Severity: Low]

This isn't a bug, but the commit message leaves out part of what the change
fixes. On the partial setup path, mcba_usb_start() also submits TX URBs
before it returns err:

drivers/net/can/usb/mcba_usb.c:mcba_usb_start() {
    ...
	mcba_usb_xmit_read_fw_ver(priv, MCBA_VER_REQ_USB);
	mcba_usb_xmit_read_fw_ver(priv, MCBA_VER_REQ_CAN);

	return err;
}

These TX URBs are anchored on priv->tx_submitted, with
&priv->tx_context[i] as their context. Their completion handler,
mcba_usb_write_bulk_callback(), dereferences ctx->priv->netdev. Before this
patch they could also complete on freed memory.

The RX coherent buffers in priv->rxbuf[] were also leaked on this error
path before the patch.

The added mcba_urb_unlink() handles both cases, but the subject and body
mention neither. Could the message also cover the TX URBs and the rxbuf[]
leak, to help stable backporters?

> diff --git a/drivers/net/can/usb/mcba_usb.c b/drivers/net/can/usb/mcba_usb.c
> index 04170326dc7e1..0171f7dee8fbb 100644
> --- a/drivers/net/can/usb/mcba_usb.c
> +++ b/drivers/net/can/usb/mcba_usb.c
> @@ -884,6 +884,7 @@ static int mcba_usb_probe(struct usb_interface *intf,
>  
>  cleanup_unregister_candev:
>  	unregister_candev(priv->netdev);
> +	mcba_urb_unlink(priv);

[Severity: High]

Can this free the RX coherent buffers twice if the interface is already up
when mcba_usb_start() fails?

register_candev() makes the netdev visible before mcba_usb_start() runs,
and probe does not hold RTNL across mcba_usb_start(). Userspace
(iproute2, systemd-networkd and so on) can bring can0 up in that window.
mcba_usb_open() only calls open_candev() and netif_start_queue().

Suppose mcba_usb_start() submits at least one RX URB and then fails on a
later iteration. That can be a GFP_KERNEL allocation failure, or
usb_submit_urb() returning -ENODEV on unplug. The error path then runs:

mcba_usb_probe()
  unregister_candev()
    unregister_netdev()
      netif_close_many()
        mcba_usb_close()       /* ndo_stop, interface is up */
          mcba_urb_unlink()    /* frees priv->rxbuf[k] */
  mcba_urb_unlink()            /* frees priv->rxbuf[k] again */

mcba_urb_unlink() does not clear the pointers after freeing them:

	for (i = 0; i < MCBA_MAX_RX_URBS; ++i)
		usb_free_coherent(priv->udev, MCBA_USB_RX_BUFF_SIZE,
				  priv->rxbuf[i], priv->rxbuf_dma[i]);

usb_free_coherent() and hcd_buffer_free() only skip NULL addresses. The
second call therefore passes the same stale rxbuf[k]/rxbuf_dma[k] to
dma_pool_free(), gen_pool_free() or kfree() again.

With dma_pool_free(), the block ends up pointing to itself on the pool's
free list. Later usb_alloc_coherent() calls on that HCD can then return
the same block more than once.

Before this patch, mcba_usb_close() freed the buffers once when the
interface was up. Only the interface-down case left live URBs.

Would setting priv->rxbuf[i] to NULL after usb_free_coherent() in
mcba_urb_unlink() avoid this? It would also cover the disconnect and close
paths described below.

[Severity: High]

This is a pre-existing issue and was not introduced by this patch. The
commit message names mcba_usb_disconnect() as the model for this change,
and that function has the same problem:

drivers/net/can/usb/mcba_usb.c:mcba_usb_disconnect() {
    ...
	unregister_candev(priv->netdev);
	mcba_urb_unlink(priv);
	free_candev(priv->netdev);
}

If the adapter is unplugged while the interface is up, unregister_candev()
runs mcba_usb_close()->mcba_urb_unlink(). The explicit mcba_urb_unlink()
call then frees the same priv->rxbuf[] pointers a second time.

mcba_usb_start() allocates the RX buffers only once, at probe time. They
are freed on every close, and mcba_usb_open() never reallocates them or
resubmits the RX URBs:

static int mcba_usb_open(struct net_device *netdev)
{
    ...
	err = open_candev(netdev);
	if (err)
		return err;

	priv->can_speed_check = true;
	priv->can.state = CAN_STATE_ERROR_ACTIVE;

	netif_start_queue(netdev);

	return 0;
}

That means "ip link set can0 down; ip link set can0 up; ip link set can0
down" also calls mcba_urb_unlink() twice on the same stale pointers.

RX also stays dead after the first close, because the URBs are never
resubmitted.

Clearing priv->rxbuf[i] after usb_free_coherent() would make all of these
paths safe, including the new probe error path.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220060847.1690659-1-liuc63%40xiaopeng.com
