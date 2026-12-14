Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252763;
	b=Im4pAtkT8Saug2L2cW1TVEHvixRLbID8RKIsoWrLjCdqyvv4h3ZhPejEhFB8QCR9rekH
	 FE2DI43b/TifOulqlgYOceP4StlC23w9Up9CDu4SgCI60B4E4/cD8L6i3OX3SnpqSJwcR
	 5na6xVjZncIaS8AWXXgfnIAG8IIO/33cqkPm7GhH+awgiTcQgqMBJJZPGZvKtco1iYNA7
	 DRnOl8Fe2/jQBF9tX8QmoaeWy/L0g/3HM9pwlifa+848WsnoWFeDgEIeAzWyKmJKU349F
	 CnrOSYc8QP/GWuHn6DLpd5kA1h4NcfnQZF9bNKre0RIRL4EHdnuV6U1r/zMmT+jLW9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252763;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E6wcRDNXkITvyxcShiZutQfj/dQi/J4hGu9480Tka6g=;
	b=aFg1oNPRbvsUSB+YOK1AzgQ3ayIq8O4Qzyr++giaztY52kdTyJ4NDmOp4VhdiIpCNKJl
	 KgKuoGgljkDMgjZ03Q87rg0mGRjt1TTJObn3wcKlQbpeR1oC0ri2Vdmot5Qe/OVjGSn+x
	 wOLsO8AGOShrT8y7WeQATaluwmpyl4kgVXdvUACC3K4IRBmx2FM7SDd9FTQ7fksMaamCb
	 tEUMcMVsxVlaxKHdYvtIvdcp4bPwD/7PqFs3nbtL0UrUbEeqwERJ68a+ZgbqhATCBcoTA
	 66vFYUoEpCwemKTTGZcSaSi323XfJmwcewHmv/XOlytieAJcvQBrcDG41ft9sh9ZjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wvtyy+8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8104606A31D;
	Mon, 14 Dec 2026 12:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wvtyy+8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8951F00936;
	Mon, 14 Dec 2026 12:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797252763;
	bh=E6wcRDNXkITvyxcShiZutQfj/dQi/J4hGu9480Tka6g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Wvtyy+8hDD79jhPv9h4AamTNKG+JvhRdA+KeDVFM+dvTcbiMnYjrTwxw8vobgC8gs
	 eIdEVFGweB+FTbZijXmB/Z230SR0G+HHQmIziYGHY0cIe+tFiNXs71smMDIGeE3ntL
	 9Z2ptieWzrhKu79pbqTXdunmn9Vqej+eVPux3N160zFbUmnlVlHMEWKwD2v2lXR6ub
	 VVbQNn/HOI/DrO4Gg5VoT0GETjQpIWGrGLDZ3tyxZtvQ2DrTpIvIdnFuI4zE2poGuZ
	 jmIqeLTgUg5HSo+SbZMpOJLy+d0ziMYmdTTXBRSKAjj+eVPer0FzZ7DK+DeNax/IzH
	 G8RlHqB+aBkNg==
Subject:
 Re: [PATCH net] net: phy: micrel: init PTP state before registering the PHC
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 stable@vger.kernel.org
Date: Mon, 14 Dec 2026 12:52:42 +0000
Message-ID: <179725276247.3136.15874756186597466474@kernel.org>
In-Reply-To: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
References: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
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

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch is incomplete.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the clock is
  never unregistered, which leaves a use-after-free.

--

net: phy: micrel: init PTP state before registering the PHC

The patch moves the tx_queue, phydev, ptp_lock and seconds_lock setup in
lan8841_probe() ahead of ptp_clock_register(). Before this change, a
userspace call on /dev/ptpN made during the registration window could
reach lan8841_ptp_gettime64() with a NULL ptp_priv->phydev.

> diff --git a/drivers/net/phy/micrel.c b/drivers/net/phy/micrel.c
> index ac3a12d0e088b..4954e702a186a 100644
> --- a/drivers/net/phy/micrel.c
> +++ b/drivers/net/phy/micrel.c
> @@ -6071,6 +6071,12 @@ static int lan8841_probe(struct phy_device *phydev)
>  		p->func = PTP_PF_NONE;
>  	}
>  
> +	/* Initialize the SW */
> +	skb_queue_head_init(&ptp_priv->tx_queue);
> +	ptp_priv->phydev = phydev;
> +	mutex_init(&ptp_priv->ptp_lock);
> +	spin_lock_init(&ptp_priv->seconds_lock);
> +
>  	ptp_priv->ptp_clock_info = lan8841_ptp_clock_info;
>  	ptp_priv->ptp_clock_info.pin_config = ptp_priv->pin_config;
>  	ptp_priv->ptp_clock = ptp_clock_register(&ptp_priv->ptp_clock_info,

[Severity: High]
Is the registration window fully closed after this change? The
commit message says the PTP_EXTTS and PTP_PEROUT paths are out of
scope. Even so, those paths can still oops the kernel in the same
window this patch targets.

ptp_priv->ptp_clock is only stored after ptp_clock_register() returns.
By then posix_clock_register() has already made /dev/ptpN usable.
Since ptp_priv sits inside the devm_kzalloc'd kszphy_priv, ptp_clock is
still NULL during that window.

Both lan8841_ptp_extts() and lan8841_ptp_perout() pass it straight to
ptp_find_pin():

drivers/net/phy/micrel.c:lan8841_ptp_extts() {
    ...
	pin = ptp_find_pin(ptp_priv->ptp_clock, PTP_PF_EXTTS, rq->extts.index);
    ...
}

ptp_find_pin() dereferences ptp without a NULL check:

drivers/ptp/ptp_clock.c:ptp_find_pin() {
    ...
	for (i = 0; i < ptp->info->n_pins; i++) {
    ...
}

So the call chain would be:

ioctl(PTP_EXTTS_REQUEST or PTP_PEROUT_REQUEST)
  ptp_extts_request() / ptp_perout_request()
    ops->enable() -> lan8841_ptp_enable()
      lan8841_ptp_extts() / lan8841_ptp_perout()
        ptp_find_pin(NULL, ...)

Index 0 or 1 passes the n_ext_ts/n_per_out checks, because
LAN8841_PTP_GPIO_NUM is 2. A second PTP_PIN_SETFUNC on the same pin can
also get there, since ptp_disable_pinfunc() then calls ->enable(on=0).

Reordering cannot fix this, because ptp_clock does not exist until
ptp_clock_register() returns. With the Cc: stable tag and a subject that
reads as closing the window, would it be better to fix these callbacks
too? One option is for lan8841_ptp_extts() and lan8841_ptp_perout() to
search ptp_priv->pin_config directly instead of calling
ptp_find_pin(ptp_priv->ptp_clock, ...). That is the same array that
ptp_clock_info.pin_config points to.

The sibling __lan8814_ptp_probe_once() has the same ordering:

	shared->ptp_clock = ptp_clock_register(&shared->ptp_clock_info,
					       &phydev->mdio.dev);

Both lan8814_ptp_perout() and lan8814_ptp_extts() call
ptp_find_pin(shared->ptp_clock, ...). Should that path be handled as
well?

> @@ -6084,12 +6090,6 @@ static int lan8841_probe(struct phy_device *phydev)
>  	if (!ptp_priv->ptp_clock)
>  		return 0;
>  
> -	/* Initialize the SW */
> -	skb_queue_head_init(&ptp_priv->tx_queue);
> -	ptp_priv->phydev = phydev;
> -	mutex_init(&ptp_priv->ptp_lock);
> -	spin_lock_init(&ptp_priv->seconds_lock);
> -
>  	ptp_priv->mii_ts.rxtstamp = lan8841_rxtstamp;
>  	ptp_priv->mii_ts.txtstamp = lan8814_txtstamp;
>  	ptp_priv->mii_ts.hwtstamp_set = lan8841_hwtstamp_set;

[Severity: High]
This isn't a bug introduced by this patch, but it affects the lifetime
of the same ptp_priv fields. Is this PTP clock ever unregistered?

ptp_clock_info, pin_config, ptp_lock, seconds_lock and tx_queue all
live in devm-managed memory. priv comes from kszphy_probe():

	priv = devm_kzalloc_obj(&phydev->mdio.dev, *priv);

pin_config comes from devm_kzalloc_objs(). Nothing in
drivers/net/phy/micrel.c calls ptp_clock_unregister(). The LAN8841
entry in ksphy_driver[] has no .remove callback, and there is no
devm_add_action() teardown either.

Suppose the driver is unbound through sysfs or rmmod. Devres frees
priv, but /dev/ptpN stays registered with ptp->info still pointing at
&ptp_priv->ptp_clock_info. A later clock_gettime() or ioctl on an fd
opened earlier would then go through freed memory. After a module
unload, the callbacks would point into unloaded module text.

phy_probe() can also fail after drv->probe() has returned 0, for
example in genphy_read_abilities(), phy_setup_ports(),
genphy_c45_read_eee_adv() or of_phy_leds(). Those failures go to:

out_remove:
	if (phydev->drv->remove)
		phydev->drv->remove(phydev);

For LAN8841 this leaves the registered clock pointing at memory that
devres is about to free. Skbs left on ptp_priv->tx_queue are never
purged at teardown either.

Would a .remove callback, or a devm action that calls
ptp_clock_unregister() and purges tx_queue, be needed here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210125019.979393-1-yuanfuxie%40stu.pku.edu.cn
