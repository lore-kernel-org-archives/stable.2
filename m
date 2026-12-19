Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656463;
	b=W/VA7zEYbOcpineVgINpDqUd3INeQA2bByHO1Rq3f7J1mEjhedO6HDIaZ2DkE/jzWmYT
	 TLwAgOq/pYyvHpi4U8QRcCqrGJhzuryOUr3AYtICXUhd4cW4/eSg1up4iIsD+XzWxul0x
	 D8xBbjd4QLyhs+FOy1M2DNoyBVQgPr9dEGHmssL7GFMXOBZRsNvCxr+yeX0DsToSXsvdy
	 vdGSseH3W8yEvZc8zU8rt/8jHK1cd+ASppRUMW7f02RdZdV9DbnBgRzfWiqngQt+wRRZW
	 99oPw6Xa239cDccYFRuWyrqY6N1t/xylrNPoTZSsCFxFx7tAtXzDqnp3mK/CO868HsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656463;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eokjE7Vj2whjSWjVux3CZ6wXfOg5cJCa8o4uMbiOzO4=;
	b=RIY2Lx/VTmwI/ZXFjZkWyfD2YS8IpoRo85CNV2qV9csbu8ct9iRIkRk7d9HDUyHCXPhq
	 7XBqVexcyBwR9pQJuWqjEdHy77Tonnq0UOvNg0hw78RgdwpzeAm3qktLfL1uwFs9kBnZc
	 sIzfQvS5n3GQYo8EsyqTWOOlSv4jIwQBtiKaR7wjMW9YNyuy4J4aoXF4oeF8fK6ZP5bf1
	 ClnyN56IG6DS8snkijXCSaKZnAuKD62SVKIwR27vfe6UpKGH+PgbrHLHNy7eej/cjbvWN
	 q9H/qVhV4hvQvBKTcyRrw463J7oprEJDTq2ufIXGenvUhHGd+MUHYxIWW9+2xrQUcyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBjyGezz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F76606A683;
	Sat, 19 Dec 2026 05:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBjyGezz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1417C1F000DE;
	Sat, 19 Dec 2026 05:01:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656462;
	bh=eokjE7Vj2whjSWjVux3CZ6wXfOg5cJCa8o4uMbiOzO4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=cBjyGezzwrnjCKYwLR6qCFTtNSJBuAtaKuSOn2kNqb9aUDZZzIwZhpA40PgBuLTqw
	 7IgRQgqvcWz+jG4ngsnoilVBcLbSRC8HCE490KbnD8mdyQD+JjrTyN5sSMy9efpRDT
	 kEez0bBj4jD01hQCCjyUOyPcB7lldcbgae0Tz4Vrndlh4w4UhYPv3zsRvX9KxW+H5F
	 dIE03Z8HHqOZMAJa814E3d6bAKF4OABLOSZtLWvW20lEe5Caj13gBBNG0K/cN0eBOf
	 w9LlmZRDMLn4lgFc5LxhEggX11J0AInD/wC/5iaizOhTfK1qeLDuEY5fQhkgzaYEfh
	 F+VnJClh5m4oA==
Subject: Re: [PATCH v3 09/10] can: ems_usb: Prevent double-free of RX DMA
 buffers in unlink_all_urbs()
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Sat, 19 Dec 2026 05:01:01 +0000
Message-ID: <179765646158.3144.1135049471613660032@kernel.org>
In-Reply-To: <20261217140440.2825660-10-lee@kernel.org>
References: <20261217140440.2825660-10-lee@kernel.org>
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

- [Low] The commit message describes only one trigger: disconnecting
  while the interface is up, so that unregister_netdev() calls…

Pre-existing issues:
- [High] This patch fixes the RX DMA buffer double free in ems_usb, but
  two sibling CAN USB drivers still have exactly the same bug, and…

--

can: ems_usb: Prevent double-free of RX DMA buffers in unlink_all_urbs()

This patch changes unlink_all_urbs() in ems_usb so it skips NULL RX
buffers and clears dev->rxbuf[i] after usb_free_coherent(). This stops
a double free when ems_usb_disconnect() calls unlink_all_urbs() after
unregister_netdev() has already run ems_usb_close().

Closes: https://sashiko.dev/#/bug/linux-35ae4a6a-479c-4f7d-973a-6522202db4b4

> ems_usb_disconnect() calls unregister_netdev(), which invokes
> ems_usb_close() and unlink_all_urbs(), and then calls
> unlink_all_urbs() a second time.  Because unlink_all_urbs() does not
> clear dev->rxbuf[i] after calling usb_free_coherent(), each RX buffer
> is freed twice.

[Severity: Low]
This isn't a bug, but is this the only way to trigger the double free?

Before this patch, bringing the interface up, taking it down and then
unplugging seems to hit it as well:

ems_usb_close()
    unlink_all_urbs()     <- frees dev->rxbuf[], pointers left stale

ems_usb_disconnect()
    unregister_netdev()   <- no ndo_stop, the interface is already down
    unlink_all_urbs()     <- frees the same dev->rxbuf[] again

If a later ems_usb_start() fills only some of the rxbuf[] slots, the
stale entries left in the other slots would also be freed again on the
next close.

The code change handles all of these cases. Could the commit message
mention them as well, so stable backporters can see how reachable the
bug is?

> diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
> index 24cf8f651f8f1..fedec4efd645b 100644
> --- a/drivers/net/can/usb/ems_usb.c
> +++ b/drivers/net/can/usb/ems_usb.c
> @@ -752,9 +752,13 @@ static void unlink_all_urbs(struct ems_usb *dev)
>  
>  	usb_kill_anchored_urbs(&dev->rx_submitted);
>  
> -	for (i = 0; i < MAX_RX_URBS; ++i)
> -		usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
> -				  dev->rxbuf[i], dev->rxbuf_dma[i]);
> +	for (i = 0; i < MAX_RX_URBS; ++i) {
> +		if (dev->rxbuf[i]) {
> +			usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
> +					  dev->rxbuf[i], dev->rxbuf_dma[i]);
> +			dev->rxbuf[i] = NULL;
> +		}
> +	}

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but
usb_8dev and mcba_usb look like they have the same RX buffer double
free.

In drivers/net/can/usb/usb_8dev.c:

unlink_all_urbs() {
    ...
	for (i = 0; i < MAX_RX_URBS; ++i)
		usb_free_coherent(priv->udev, RX_BUFFER_SIZE,
				  priv->rxbuf[i], priv->rxbuf_dma[i]);
    ...
}

usb_8dev_close() calls it, and then usb_8dev_disconnect() calls it
again:

	unregister_netdev(priv->netdev);
	unlink_all_urbs(priv);

In drivers/net/can/usb/mcba_usb.c, mcba_urb_unlink() has the same loop
over priv->rxbuf[]. mcba_usb_close() calls it, and then
mcba_usb_disconnect() calls it again:

	unregister_candev(priv->netdev);
	mcba_urb_unlink(priv);

Neither driver sets priv->rxbuf[i] to NULL, and usb_free_coherent()
only returns early when addr is NULL.

Wouldn't each RX buffer then reach hcd_buffer_free() twice? That would
happen on an unplug or sysfs unbind while the interface is up. It would
also happen after any earlier up/down cycle.

Depending on the HCD, the result would be a double dma_pool_free(),
dma_free_coherent(), gen_pool_free() or kfree().

esd_usb and kvaser_usb free rxbuf only from disconnect, so they don't
look affected.

Would it make sense to apply the same fix to usb_8dev and mcba_usb?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217140440.2825660-1-lee%40kernel.org
