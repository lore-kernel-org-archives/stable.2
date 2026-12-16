Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406542;
	b=iD0fhuvN8HZ84pGlCbGCFvDotTDJUml44T/0/2D2CXwOKOeIAS+b0j5fmBrYPG16R4S+
	 YyjkaH39n0Yrf9v38o3rdVk9dt7C78wX2vwC5k6MkSx0DkI/eOLJTPdBuikTF+D8ArWou
	 hGqCWC5SOBJ2d2PvPkDJtG+ubf4ogaxmn9E7WI1f802p39aF0Cg09kYq0HSLo04rbX37b
	 tr5Tmb1jMORzANp2G0kdyL2l4fnZ1PEycd4hEfiZ77zUBjMccG5wygQ8Omq0LGttvoOV8
	 gywWpYwjKBbCnhXMUOEiK4nPVKT0UX/C9jxc4IE6qzutJu7hGJaPzAtA7mb3KKG1erA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406542;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l9qOTWij+y88JIbRZOl5iBSZjna1N83WRz+7vTmK6GI=;
	b=atN3RjUYkQ3zPUQF9XwOze7mMx3D0EVbKHjEffXzFkovIiM41JxJzgUwsm8WHQTBvzl/
	 5dFz22HLDTIH9Oge1RzkjQKbBOnMOs3ZFY1nTrfFTDwfUGO7AVmkNacMV8kQMFDXpW0j+
	 XHv5oQyGi4QqgjrY/v++MHBn82XFf3uzJtYzz9S3EFLmGCeCsSv6q49JBLX+4znHvp+vR
	 Q7WKh1zmsskaOILS8jmm+H2W2yHNPh8MOquahfLDRWNiaZW0N1Zviu2BYNRRn9jsBJdjW
	 1N8UYwg2BW+Te+WrdrxD/9UjyCD4vb2sqRhp6StnCZLrgd83xny6aRF8l+H9Pxd9D3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbYtk7h8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDB7606A31D;
	Wed, 16 Dec 2026 07:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbYtk7h8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E308E1F01565;
	Wed, 16 Dec 2026 07:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797406541;
	bh=l9qOTWij+y88JIbRZOl5iBSZjna1N83WRz+7vTmK6GI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mbYtk7h8qIz/pwb9O5Xb8Ss0/js3KoxayHiq9PggpZTu6LahJzz9VZ9xBsYUWuDDK
	 VXMYPRj6B8h5OQm/xVk7vlKEYmhMZe+5N/OIaMxAuh7Wyp24g8/jMtdIxbF1ebDx3I
	 ykvVFfIEBIJTRT4EhLCHpAeFeqxBC6FuaaGJwKegn/X9SjeE+8BrUGknSBjCepedfW
	 p61ATTvKh3AAS4SBPp4DcwWthX0ldJkLwZ3oZDveevEhbRXjK3c+31NyEqG70iNyZJ
	 sns7U7gbKuMIyoF9f7MLTrphbcHMIQlA8wjbgOPHkPSs1PBrmUwr8uEmVVOwUR91k5
	 BeMoVPhVw0TSw==
Subject:
 Re: [PATCH net v3] net: ravb: request the IRQ after driver state is ready
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: niklas.soderlund@ragnatech.se, netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, paul@pbarker.dev, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 claudiu.beznea.uj@bp.renesas.com, s.shtylyov@omp.ru, jacob.e.keller@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 07:35:40 +0000
Message-ID: <179740654045.3136.14302863761240395468@kernel.org>
In-Reply-To: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>
References: <20261214-b160-v2-v3-1-4a2ff2f29804@stu.pku.edu.cn>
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

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch moves ravb_setup_irqs() in ravb_probe()
  (drivers/net/ethernet/renesas/ravb_main.c:3179) to after…
- [Low] After this patch, ravb_setup_irqs() (ravb_probe(),
  drivers/net/ethernet/renesas/ravb_main.c:3179) runs after…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the shared IRQ
  handler can still run on a freed net_device.

--

net: ravb: request the IRQ after driver state is ready

This patch moves ravb_setup_irqs() in ravb_probe() from early in probe to
just before register_netdev(). At that point the MMIO mapping, spinlock,
timestamp list, MDIO bus and NAPI instances are already set up. The goal
is to keep the shared ravb_interrupt() handler from running against
uninitialized driver state.

Link: https://lore.kernel.org/r/20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn

> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 5a07cc0180d8b..578df51f2127a 100644
> --- a/drivers/net/ethernet/renesas/ravb_main.c
> +++ b/drivers/net/ethernet/renesas/ravb_main.c
> @@ -3057,10 +3057,6 @@ static int ravb_probe(struct platform_device *pdev)
>  		priv->num_rx_ring[RAVB_NC] = NC_RX_RING_SIZE;
>  	}
>  
> -	error = ravb_setup_irqs(priv);
> -	if (error)
> -		goto out_reset_assert;
> -
>  	priv->clk = devm_clk_get(&pdev->dev, NULL);
>  	if (IS_ERR(priv->clk)) {
>  		error = PTR_ERR(priv->clk);

[ ... ]

> @@ -3180,6 +3176,10 @@ static int ravb_probe(struct platform_device *pdev)
>  			netif_threaded_enable(ndev);
>  	}
>  
> +	error = ravb_setup_irqs(priv);
> +	if (error)
> +		goto out_napi_del;
> +

[Severity: Medium]
Can probe now return -EPROBE_DEFER from here, after child devices have
already been registered?

By this point ravb_mdio_init() has called of_mdiobus_register(). That
registers the mii_bus device and the PHY devices under it.
ravb_setup_irq() then looks up the IRQ and returns any error unchanged:

ravb_setup_irq() {
    ...
		irq_num = platform_get_irq_byname(pdev, irq_name);
    ...
		irq_num = platform_get_irq(pdev, 0);
    ...
	if (irq_num < 0)
		return irq_num;
    ...
}

Both lookups go through platform_get_irq_affinity()->of_irq_get(). That
returns -EPROBE_DEFER when the interrupt parent's irq domain is not
registered yet.

Documentation/driver-api/driver-model/driver.rst says -EPROBE_DEFER must
not be returned once probe() has created child devices, because it can
cause an infinite loop of probe() calls. The loop works like this:

- A PHY driver binds during of_mdiobus_register().
- driver_bound() bumps deferred_trigger_count.
- driver_probe_device() sees the change and re-triggers deferred probe
  straight away.
- ravb_probe() registers and unregisters the MDIO bus and PHYs again.

This repeats for as long as the IRQ domain is missing.

Before this patch the lookup ran before any child device existed, so
deferring did no harm.

Would it work to keep the platform_get_irq*() lookups early, store the IRQ
numbers, and move only devm_request_irq() to this point?

The commit message also doesn't mention that the deferral point moved past
child-device registration, and the patch is tagged for stable.

[Severity: Low]
Does this new error path leak the priv->of_gptp node reference on Gen4?

ravb_setup_irqs() now runs after info->ptp->probe(). On Gen4,
ravb_gen4_ptp_probe() keeps a reference:

	priv->of_gptp = of_parse_phandle(priv->pdev->dev.of_node, "ptp-timer", 0);

None of the labels from out_napi_del through out_free_netdev call
of_node_put(priv->of_gptp). Only ravb_remove() does.

Any ravb_setup_irqs() failure therefore leaks one reference. That covers
platform_get_irq_byname() errors, devm_kasprintf() returning -ENOMEM and
devm_request_irq() failures. Each -EPROBE_DEFER retry leaks another one.

Before this patch, IRQ setup failures happened before ptp->probe() and
could not leak it. Other later error paths already have the same leak.
Adding of_node_put(priv->of_gptp) to the unwind, as ravb_remove() does,
would cover all of them.

>  	/* Network device register */
>  	error = register_netdev(ndev);
>  	if (error)

[Severity: High]
This is a pre-existing issue, but can ravb_interrupt() still run on a
freed net_device?

ravb_setup_irq() requests the single IRQ through devres, with
flags = IRQF_SHARED and dev_id = ndev:

	error = devm_request_irq(dev, irq_num, handler, flags, devname, ndev);

devres only frees this IRQ after probe() returns an error or after
ravb_remove() returns.

If register_netdev() fails here, the unwind goes out_napi_del -> ... ->
out_free_netdev. free_netdev(ndev) then runs while the shared handler is
still installed.

ravb_remove() has the same ordering:

ravb_remove() {
    ...
	pm_runtime_disable(&pdev->dev);
    ...
	reset_control_assert(priv->rstc);
	free_netdev(ndev);
    ...
}

The IRQ is only freed later, from devres_release_all().

With CONFIG_DEBUG_SHIRQ, __free_irq() calls the handler one more time for
IRQF_SHARED actions:

	if (action->flags & IRQF_SHARED) {
		local_irq_save(flags);
		action->handler(irq, dev_id);
		local_irq_restore(flags);

So every unbind runs ravb_interrupt() on the freed ndev. The handler reads
priv->info and priv->pdev and takes spin_lock(&priv->lock).

Its only gate is pm_runtime_get_noresume() plus pm_runtime_active().
pm_runtime_active() returns true once pm_runtime_disable() has run, so the
handler goes on to ravb_read(ndev, ISS) on a device held in reset.

Without DEBUG_SHIRQ, the same thing happens if another device on the shared
line raises an interrupt in that window.

This patch narrows the window but does not close it. Would freeing the IRQ
explicitly fix this, with devm_free_irq() or request_irq()/free_irq(),
before netif_napi_del()/free_netdev() on both the probe error path and in
ravb_remove()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b160-v2-v3-1-4a2ff2f29804%40stu.pku.edu.cn
