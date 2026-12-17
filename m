Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525027;
	b=dGf7H2lSyIGh/uHR55adIgZu+H6shqUwR8inikBJ58R+GasVdOt77oivS6KAPKYJVwt6
	 BciZwcNG3UZWm/AeS94Ncnp7SN3uqPqU7jbRvejlSC+VbGhdS5NVU+r0ZU9K/bF9n04p0
	 CkkMDsnjCVc/Ru5xvR2f+I/hWN+uFi4Kp3o3u/kWCSRB6ociR8sXyzdDlFLNuNFuUJ4IS
	 6s2Elqg16k5AL283lgB41eaj7cudBKNUxljia343Re1Y+RQmgYpFFq2hbsCQmzKZLdUi7
	 BbAyhNH0ACCeBEZ/YPrtNf4iYnBiCt5QgG0MLWCtlXJRV1hLlmJ7yGx7VlqCXJEWGKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525027;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=4CFWRKghRmD8QZUDF7nYoNssycKEivl/+vfVb1ipGKs=;
	b=dGFO8LN/4QjnmHwb+t3q8Y5R3L4dQlbClDZJgSKZ5SNj4PvS+mcSXEH77D8EzhJcuHJv
	 +w49Jl0e82UHCvoDBJQHKHcRe8j7NGqIw7sVJFMJ1bEX6AEY4lQvzDKaViOpS9KPHSB0e
	 67+FBRo1EK4snMO2GLOc593bzB3a+c5L9Z5QQGJFyzmGgyYldVYN9Fb6BtJhsT8Nvv0i9
	 NC60bF+TDNT65ArvNZmwtuM6pF0vUtq5mBR+pBWgfRDv770mM2Q2uY56t5Vq/fYaGyUv1
	 pQrK9pTLoU6QkA7KjHJjJrBZB6bzexQTB1JLKui1Ha82+1OIPgIDrS/fxTJkX10E4Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kDSP85lE;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D86F606A31D;
	Thu, 17 Dec 2026 16:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D86F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kDSP85lE
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0F5644E41A06;
	Thu, 17 Dec 2026 16:30:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D3A7460439;
	Thu, 17 Dec 2026 16:30:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A5280103C1F4B;
	Thu, 17 Dec 2026 17:30:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797525019; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=4CFWRKghRmD8QZUDF7nYoNssycKEivl/+vfVb1ipGKs=;
	b=kDSP85lEI47YI0X1cLjo+KV6HMO+pxGaM0vq01t5kozMqkoMnDHDMEVONKtKuKmdLDalPh
	4HpvB1+Mw50P4iM+O1qPnLqW7Y8W2YrUoSl8AezCvCS+moLAO8sgNeGL8ChMukCN5K6vPY
	1N7q3k8//v1xqTLibTP3Fqs/0VR6fy5pdwmdWeVJkaTfGSB0v9JXFUt3Ook/bGr6bSd1sA
	1Z36IrZQ+qKqEQ6kfyRByRWhtmL4Mk++heH5vPeuPQ8qMBPZ3Yy0+7OcwaTiFLihz5aYv/
	NgpaMVtMJnyDJDaq3S8DYRUalYjga9oYLhOipQ/10dBPpEab+hC63ITOSY9RgQ==
Message-ID: <5b81789a-1a8b-499b-8724-6d13bde986b6@bootlin.com>
Date: Thu, 17 Dec 2026 17:30:12 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v4] net: stmmac: dwmac-rk: Stop the DMA on shutdown
To: Alexey Charkov <alchark@flipper.net>, Heiko Stuebner <heiko@sntech.de>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Roger Chen <roger.chen@rock-chips.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 stable@vger.kernel.org
References: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261215-rk-dwmac-shutdown-v4-1-4e05195c1c07@flipper.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 12/15/26 13:32, Alexey Charkov wrote:
> Stop the DMA on shutdown, so that it no longer writes to memory once
> kexec hands that memory to the next kernel. The Rockchip glue driver has
> no .shutdown callback and nothing else on the platform bus stops the
> controller: received frames otherwise keep landing in buffers the old
> kernel had posted, until the next kernel probes the device and resets
> it. Put the shutdown logic in the stmmac core, behind a platform
> wrapper, so that the other glue drivers can adopt it as they get tested.
> 
> Don't rely on userspace taking the interface down first: "kexec -e" from
> kexec-tools does, unless given --no-ifdown, but "systemctl kexec" issues
> the reboot syscall itself since systemd v261, as do initramfs loaders.
> On an RK3576 board with the link up and LAN traffic flowing, the next
> kernel then fails to unpack its initramfs ("ZSTD-compressed data is
> corrupt") or oopses later, with frames sent after the handover found in
> its memory.
> 
> Stop only the queues, the DMA and the MAC, as suspend does, and leave
> the PHY alone: closing the interface would detach the PHY and assert its
> reset, cutting off Wake-on-LAN through the PHY on power-off.
> 
> Cc: stable@vger.kernel.org
> Fixes: 7ad269ea1a2b ("GMAC: add driver for Rockchip RK3288 SoCs integrated GMAC")
> Suggested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
> Testing: on an RK3576 board. To make the problem visible, kexec with
> --no-ifdown while another host sends frames to an unused unicast address
> and the old kernel's interface is in promiscuous mode, then scan the new
> kernel's RAM through /proc/kcore for frames sent after the old kernel
> printed "Bye!". Without the fix, the next kernel failed to unpack its
> initramfs, hung before mounting the root filesystem or oopsed, and the
> scan found such frames in pages the old receive ring had posted. With
> it, 5 of 5 kexecs booted with no such frames.
> 
> As after stmmac_suspend(), the interface stays up with NAPI disabled, so
> a dev_close() after shutdown would disable NAPI a second time and never
> return. Nothing in the shutdown path closes it at that point.
> 
> The other platform glue drivers will follow through net-next, once this
> reaches it.
> ---
> Changes in v4:
> - Stop only the queues, the DMA and the MAC in a new stmmac_shutdown(),
>   leaving the PHY alone instead of closing the interface, which drops
>   the Wake-on-LAN and adapter reset handling (Maxime)
> - Link to v3: https://patch.msgid.link/20261211-rk-dwmac-shutdown-v3-1-0e4fe3cf0bbe@flipper.net
> 
> Changes in v3:
> - Use the helper in dwmac-rk only, leaving the other glue drivers to a
>   follow-up through net-next (Maxime)
> - Point Fixes: back at the dwmac-rk driver
> - Leave an interface alone on power-off when its PHY handles
>   Wake-on-LAN too, and check for that under RTNL (Sashiko)
> - Drop a pending adapter reset on shutdown (Sashiko)
> - Mention "systemctl kexec" in the commit message, as systemd issues the
>   reboot syscall itself since v261
> - Link to v2: https://patch.msgid.link/20261210-rk-dwmac-shutdown-v2-1-712cef3a9764@flipper.net
> 
> Changes in v2:
> - Move the shutdown hook into a stmmac_pltfr_shutdown() helper and use
>   it in every platform glue driver, calling it from the dwmac-sun8i
>   shutdown callback too (Maxime)
> - Leave an interface armed for Wake-on-LAN alone on power-off
> - Point Fixes: at the original driver, which every platform glue
>   inherits the problem from
> - Link to v1: https://patch.msgid.link/20261209-rk-dwmac-shutdown-v1-1-e06b63196d3f@flipper.net
> ---
>  drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c     |  1 +
>  drivers/net/ethernet/stmicro/stmmac/stmmac.h       |  1 +
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 26 ++++++++++++++++++++++
>  .../net/ethernet/stmicro/stmmac/stmmac_platform.c  | 12 ++++++++++
>  .../net/ethernet/stmicro/stmmac/stmmac_platform.h  |  1 +
>  5 files changed, 41 insertions(+)
> 
> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> index 051f338bb71f..dfe87c2461bc 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-rk.c
> @@ -1810,6 +1810,7 @@ MODULE_DEVICE_TABLE(of, rk_gmac_dwmac_match);
>  
>  static struct platform_driver rk_gmac_dwmac_driver = {
>  	.probe  = rk_gmac_probe,
> +	.shutdown = stmmac_pltfr_shutdown,
>  	.driver = {
>  		.name           = "rk_gmac-dwmac",
>  		.pm		= &stmmac_simple_pm_ops,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> index db5d144adbc9..740aedf29fe2 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
> @@ -424,6 +424,7 @@ void stmmac_xdp_release(struct net_device *dev);
>  int stmmac_get_phy_intf_sel(phy_interface_t interface);
>  int stmmac_resume(struct device *dev);
>  int stmmac_suspend(struct device *dev);
> +void stmmac_shutdown(struct device *dev);
>  void stmmac_dvr_remove(struct device *dev);
>  int stmmac_dvr_probe(struct device *device,
>  		     struct plat_stmmacenet_data *plat_dat,
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> index 033e1a1bd3b6..f02f1c400306 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -8533,6 +8533,32 @@ int stmmac_suspend(struct device *dev)
>  }
>  EXPORT_SYMBOL_GPL(stmmac_suspend);
>  
> +/**
> + * stmmac_shutdown - stop the DMA on shutdown
> + * @dev: device pointer
> + * Description: Stops the DMA, so that it no longer writes to memory once
> + * kexec hands it to the next kernel. Leaves the PHY alone.
> + */
> +void stmmac_shutdown(struct device *dev)
> +{
> +	struct net_device *ndev = dev_get_drvdata(dev);
> +	struct stmmac_priv *priv = netdev_priv(ndev);
> +
> +	rtnl_lock();
> +	netif_device_detach(ndev);
> +
> +	if (netif_running(ndev)) {
> +		mutex_lock(&priv->lock);
> +		stmmac_disable_all_queues(priv);
> +		stmmac_stop_all_dma(priv);
> +		stmmac_mac_set(priv, priv->ioaddr, false);
> +		mutex_unlock(&priv->lock);
> +	}
> +
> +	rtnl_unlock();
> +}
> +EXPORT_SYMBOL_GPL(stmmac_shutdown);

I tried to make sense out of what sashiko is saying. It suggests it
hangs when shutting down while the iface is down, but that doesn't
happen.

It would if napi is disabled but the interface is running, a known
problem that can happen if for example setting the MTU fails.

There's been a few series for that, they were too big to go in as is,
but I expect this'll eventually trickle down into net as well.

So to me, it looks like this patch is correct but sashiko ain't happy
because some other parts of stmmac are broken.

I'd go with that, but I'm open to alternative approaches :)

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>

Maxime

> +
>  static void stmmac_reset_rx_queue(struct stmmac_priv *priv, u32 queue)
>  {
>  	struct stmmac_rx_queue *rx_q = &priv->dma_conf.rx_queue[queue];
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
> index fc5c62b77588..b5cc3121de0c 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c
> @@ -913,6 +913,18 @@ void stmmac_pltfr_remove(struct platform_device *pdev)
>  }
>  EXPORT_SYMBOL_GPL(stmmac_pltfr_remove);
>  
> +/**
> + * stmmac_pltfr_shutdown - stop the DMA on shutdown
> + * @pdev: pointer to the platform device
> + * Description: Stops the DMA, so that it no longer writes to memory once
> + * kexec hands it to the next kernel.
> + */
> +void stmmac_pltfr_shutdown(struct platform_device *pdev)
> +{
> +	stmmac_shutdown(&pdev->dev);
> +}
> +EXPORT_SYMBOL_GPL(stmmac_pltfr_shutdown);
> +
>  static int stmmac_bus_clks_config(struct stmmac_priv *priv, bool enabled)
>  {
>  	struct plat_stmmacenet_data *plat_dat = priv->plat;
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
> index 6e6561e29d6e..6da0f0d403d8 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_platform.h
> @@ -27,6 +27,7 @@ int devm_stmmac_pltfr_probe(struct platform_device *pdev,
>  			    struct plat_stmmacenet_data *plat,
>  			    struct stmmac_resources *res);
>  void stmmac_pltfr_remove(struct platform_device *pdev);
> +void stmmac_pltfr_shutdown(struct platform_device *pdev);
>  extern const struct dev_pm_ops stmmac_pltfr_pm_ops;
>  
>  static inline void *get_stmmac_bsp_priv(struct device *dev)
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261209-rk-dwmac-shutdown-3bca0400cf51
> 
> Best regards,
> --  
> Alexey Charkov <alchark@flipper.net>

