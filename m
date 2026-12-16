Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423789;
	b=Rxij/1fItCkIO9dE3ih2oAbjRGp+WIpgT1+nJ3poYdtSlWJd1NCpmOGRrBaYFTBNxk9/
	 Af7JDwsrz7yi2Rg5xNMAFQsJtm5X9T6qlQiDuKQZX4SneN0Wo6OMZmwLG4z8APbwzvP3C
	 oR5isTjSONDzK5Dt8ce93KR21s9THG8sqav4ujMEUhIYxq/qnqXk/y+VPvAVdz4Fx7cGv
	 tjXx1yJAm3H4aYfu2AgdTPQZ2z3z3qpQ/tM1W5HHxW6zI+qN/y06gkKQu+v+2BXRYbbpF
	 u1S51Vu46YdHCstEKPtnhqrVvUmDpFZXE3Agon8F7pH/Cl1BJTQ/WBt6T8bB64bXMDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423789;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xxaJVrJQj3IY9fX+fXWvtLCZBJlHupB7f9kjPW+mquI=;
	b=yfqZ0rdItAhXkQXmVZOKiBIUXBxZkFiGb7+gWF+WWi5KgL4zbrOOWaoX1dgD4ia8LeLm
	 XVtkWERQZBKWI7pV/bxxENCOcgPX9IRFRYUJEJ2plNZWh30kYQCi3TZgNIqYOLYi8hBWe
	 dnpjW+zWsx89QZbaAzsWsJ4Dv8ObTkYgd2vqNUFgcr+vM5/eJEgFsjjqw22K91REJmuU+
	 dAkWDB/Kp2R4h6y+OeByFlCnoh0nwPA3NyAEPfojnPdEYrefWyygaSqq/vBKi9uttwh8T
	 Fh6mJQQmtW8rsEGXD6cbhPxUvTU499jAWHObLJcnTMk5cLfVUE2UDydP7KN3PUd5bXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWfMivUv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A720606A31D;
	Wed, 16 Dec 2026 12:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWfMivUv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB2A1F00936;
	Wed, 16 Dec 2026 12:23:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423789;
	bh=xxaJVrJQj3IY9fX+fXWvtLCZBJlHupB7f9kjPW+mquI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CWfMivUvxKUX+bGl5XUbFf2q+7amzLszUHlIGASn6VEnO9/RJ+AAORwVTfmeWL7kM
	 7U/Z5F9Pcso5o9+lhjk861fR80CEcOK0MoeEwgNaLjWjgrJzs6A+VEUYdESrHkwIYJ
	 uhu4k2p/MsGToNef8HhcoLLMa+N48e3CgRYfSp8QlWZIZEk2f/5dgcQ0GPqsW3v24a
	 /skfliEcXL2QnAGnCIbjScLJSSMfWAoRCUH+fb3xOj9YPt6TNNvuR9ryezcUY7d1ZZ
	 sCAJIsYEoVk/AxQFQs6+1kMzhGdDZv+3IyIJac8erfYHu4PbOBAdQ/03CZ7bZHgOzK
	 Ou1BrbI6eukPA==
Subject:
 Re: [PATCH net v2] net: ravb: request the IRQ after driver state is ready
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: niklas.soderlund@ragnatech.se, netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, paul@pbarker.dev, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 claudiu.beznea.uj@bp.renesas.com, s.shtylyov@omp.ru,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 12:23:08 +0000
Message-ID: <179742378816.3136.3195229045269248167@kernel.org>
In-Reply-To: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>
References: <20261213-b160-v2-v2-1-fc74efef1115@stu.pku.edu.cn>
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

- [Medium] Moving ravb_setup_irqs() moves the IRQ number lookup too, not
  just the request.
- [Low] On Gen4, IRQ setup failures now leak the ptp-timer OF node
  reference.

Pre-existing issues:
- [High] The teardown side has the same problem the patch fixes on the
  request side, and it can lead to a use-after-free.

--

net: ravb: request the IRQ after driver state is ready

This patch moves ravb_setup_irqs() in ravb_probe(). It used to run right
after the netdev was allocated and now runs just before register_netdev().
The goal is that the IRQ handlers cannot run before priv->addr, priv->lock,
priv->ts_skb_list and NAPI are initialized.

> diff --git a/drivers/net/ethernet/renesas/ravb_main.c b/drivers/net/ethernet/renesas/ravb_main.c
> index 5a07cc0180d8b..ddbf6004bdc75 100644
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

> @@ -3180,6 +3174,10 @@ static int ravb_probe(struct platform_device *pdev)
>  			netif_threaded_enable(ndev);
>  	}
>  
> +	error = ravb_setup_irqs(priv);
> +	if (error)
> +		goto out_napi_del;
> +

[Severity: Medium]
This moves the IRQ number lookup as well as the request. Can ravb_probe()
now return -EPROBE_DEFER after it has already registered child devices?

ravb_setup_irq() returns any negative lookup result unchanged:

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

Before this patch the lookup ran before probe had set up anything that
needed unwinding. It now runs after ravb_mdio_init()->of_mdiobus_register().
By then the mii_bus device (parent &pdev->dev) and its PHY devices are
registered, and the PHYs may have bound to drivers.

Documentation/driver-api/driver-model/driver.rst says -EPROBE_DEFER must
not be returned once probe has created child devices. Bindings during probe
re-trigger deferred probing, which can lead to repeated .probe() calls.

The commit message doesn't mention this change in behaviour, and the patch
is tagged for stable. Could the platform_get_irq*() lookups stay early, with
only devm_request_irq() moved after the state setup?

[Severity: Low]
On Gen4, does a failure here leak the ptp-timer OF node reference?

info->ptp->probe() now runs before this point. ravb_gen4_ptp_probe() keeps
a counted reference:

	priv->of_gptp = of_parse_phandle(priv->pdev->dev.of_node, "ptp-timer", 0);

Only ravb_remove() calls of_node_put(priv->of_gptp). None of the probe
unwind labels from out_napi_del down to out_free_netdev drop it.

Before this patch, a ravb_setup_irqs() failure returned before the
reference was taken. Now each of these failures reaches free_netdev() with
the reference still held:

- a platform_get_irq_byname() error
- a devm_kasprintf() failure
- a devm_request_irq() failure

With -EPROBE_DEFER, every retry leaks another reference.

[Severity: High]
This is a pre-existing issue and was not introduced by this patch. The
teardown side seems to have the same ordering problem that this patch
fixes on the request side, and the new error path can reach it.

The IRQs are requested through devres with dev_id = ndev. On the single-IRQ
variants (multi_irqs not set) they are also IRQF_SHARED:

	error = devm_request_irq(dev, irq_num, handler, flags, devname, ndev);

devres frees these IRQs only after probe has failed or remove has returned.
By then, both the probe unwind and ravb_remove() have already done:

	pm_runtime_disable(&pdev->dev);
	...
	reset_control_assert(priv->rstc);
	free_netdev(ndev);

The handler's only guard is a runtime PM check:

ravb_interrupt() {
    ...
	pm_runtime_get_noresume(dev);

	if (unlikely(!pm_runtime_active(dev)))
		goto out_rpm_put;

	spin_lock(&priv->lock);
	/* Get interrupt status */
	iss = ravb_read(ndev, ISS);
    ...
}

pm_runtime_active() returns true when disable_depth is non-zero, so this
check passes once runtime PM is disabled. Would ravb_interrupt() then take
priv->lock and read through priv->addr from the freed ndev, against a
block that is held in reset? ravb_multi_interrupt() and
ravb_emac_interrupt() dereference priv in the same way.

With CONFIG_DEBUG_SHIRQ, __free_irq() calls an IRQF_SHARED handler one
extra time on purpose:

devm_irq_release()->free_irq()->__free_irq()->ravb_interrupt(irq, ndev)

That would make it happen on every unbind of a Gen2 or RZ/G2L device and
on every register_netdev() failure. The same applies when a later
ravb_setup_irq() call fails after earlier IRQs are already live. Without
DEBUG_SHIRQ, an interrupt from another device on the shared line during
that window has the same effect.

This looks like it dates back to commit 32f012b8c01c ("net: ravb: Move
getting/requesting IRQs in the probe() method"), and ravb_remove() is not
changed here.

>  	/* Network device register */
>  	error = register_netdev(ndev);
>  	if (error)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b160-v2-v2-1-fc74efef1115%40stu.pku.edu.cn
