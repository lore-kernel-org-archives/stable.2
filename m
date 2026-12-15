Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362479;
	b=Y2/atYcTVcOD1qdBaiAqsGx2dET7gsGNvJIROodjVBtfjb9n1PWihC6a7x/B3cNMBmG0
	 p83yEdMHcqb7xStwe1XdB95brWqu0j/HYWEhptjQnSJ7y5N0oZqLJtc2DBbtdBm52ZzFr
	 Hp0ubpXnFwziZ1KlnXim8QpzHTBTcUuxcz0rFuOJnn+YuMYMtbjb+aGDIwzAPV1V9Rw9n
	 Z0Y3h+Q/hBpf4wbsVO1gzgAWx34OYkiApKwr+EWz8w3hlHhpUB0x4lKDPEhCpSI2aZrSM
	 IAqJtNUGf9aQZyjxwNlzqKZuRwxbWbx2tE1N3Dqnh8vHXZp/8ifMWx6CTdxppZUu9PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362479;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Om833KZ8qFha+DTHu1uZE4kROp3Ex9FXBmrJYt5nxJ0=;
	b=sk/YKa3hN0r5xWZ97rQSpHt1sUH3lYbM01kxxCOloC7VTIMgohFZHB5q0ES0oSP4od05
	 FQ+7R9P/ms64clxk8rUbwqMtsZkD8b0BQitMsGXV5r7ZGV4AEq4WsVhESCjyzbsauca/P
	 2rJKz0PBrl+XO24aAAnNKxO0Onz2qCuRWt5+2qTeOymwQlNQmtikxvGNk513XAjUjQxYa
	 iWkD3fxGnlMNd+iAOyLVO4/CNiCAVzwM2vosiK7u4jVIx4PHLOgNHG1NWVfFOTh3a8tVZ
	 UTb5Litbzm9B0n2V/bgo9j2edrnU0/4JFWNLDjroQzVX8UJFTGHCwqQ0ARUBVMjJ4tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BK64Hz7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F63606A31D;
	Tue, 15 Dec 2026 19:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BK64Hz7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516411F00936;
	Tue, 15 Dec 2026 19:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362479;
	bh=Om833KZ8qFha+DTHu1uZE4kROp3Ex9FXBmrJYt5nxJ0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BK64Hz7wawjT4xeccN64vKESPitajbEDDpgUEAgoz6Mo0LILItH6kzkPYVb3YgJI9
	 uKo7NiG29uJkw2nXdXSkUvQglDmhedcW+yI1BalUJbqnN9m3n6D9+JBc9V5tGiq0i0
	 IynYKHWTW8Ie4wIW3oEEtttUjEmmHSNDzupZs7E5BoqONwkPeDkxa1fOD9YXvOHrvO
	 2m2B8DozXubi1lPg3pSOH1eZX0kQFWzfFBX5BLph70ePL2gQXPQDU1NeUExfdzxGjP
	 XYdjoGOlI7gYnr1S3vf6UyVGLTJNUOIerdbswQYFO9rDcTgPfI/CaDQ97pqwizbHPu
	 nYH215VhPoKcw==
Subject:
 Re: [PATCH net] net: ravb: request the IRQ after driver state is ready
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: niklas.soderlund@ragnatech.se, netdev@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, paul@pbarker.dev, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 claudiu.beznea.uj@bp.renesas.com, s.shtylyov@omp.ru,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 19:21:17 +0000
Message-ID: <179736247783.3136.15013342413023056414@kernel.org>
In-Reply-To: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211192045.2237063-1-yuanfuxie@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch moves ravb_setup_irqs(), including the
  platform_get_irq()/platform_get_irq_byname() lookups, to after…
- [Low] The notes below the '---' line say checkpatch.pl --strict is
  clean 'apart from the expected Missing Signed-off-by on this unsigned…
- [Low] On R-Car Gen4 (ravb_gen4_hw_info: .ptp = &ravb_gen4_ptp_info,
  multi_irqs = 1), info->ptp->probe() runs ravb_gen4_ptp_probe().

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch only
  closes the probe-time window of the race.

--

net: ravb: request the IRQ after driver state is ready

This commit moves ravb_setup_irqs() in ravb_probe() to a later point.  It
used to run before the clock lookup.  It now runs after netif_napi_add()
and just before register_netdev(), so priv->addr, priv->lock,
priv->ts_skb_list and the NAPI instances are set up before the shared IRQ
handler can run.

INIT_LIST_HEAD(&priv->ts_skb_list) moves next to spin_lock_init(), and an
IRQ setup failure now unwinds through out_napi_del.

> - Module build with W=1 and with default options: no new warnings.
>   checkpatch.pl --strict is clean apart from the expected Missing
>   Signed-off-by on this unsigned draft.  The patch applies to master
>   b3b75d4f18c4, and the ordering is unchanged from 7.4-rc6 to master.

[Severity: Low]
These notes call the patch an unsigned draft, but the commit carries:

    Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

Do the notes, and the testing they describe ("Patched: no report in 1 of
1 boot" on a simulated device), refer to an earlier revision?

This is tagged Cc: stable.  Could you confirm that the tested and submitted
versions are the same, and that the sign-off was added on purpose?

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
Can this make ravb_probe() return -EPROBE_DEFER after it has already
created child devices?

ravb_setup_irqs() now runs after ravb_mdio_init(), which registers the
mii_bus and its PHY devices through of_mdiobus_register().

platform_get_irq() and platform_get_irq_byname() can return -EPROBE_DEFER
when of_irq_get() cannot find the IRQ domain yet.  ravb_setup_irq() passes
that value straight back:

ravb_setup_irq() {
    ...
	if (irq_num < 0)
		return irq_num;
    ...
}

Documentation/driver-api/driver-model/driver.rst says:

    -EPROBE_DEFER must not be returned if probe() has already created
    child devices, even if those child devices are removed again
    in a cleanup path.

Here is how that could loop:

1. A PHY driver binds to one of the new PHY devices.
2. driver_bound() calls driver_deferred_probe_trigger().
3. driver_probe_device() sees that the trigger count changed during the
   probe and triggers deferred probing again.
4. ravb_probe() registers the PHYs again and defers again.

Before this patch the IRQ lookup ran before ravb_mdio_init(), and none of
the later failure points returned -EPROBE_DEFER.

Would it work to keep the platform_get_irq*() lookups where the old call
was, and only do the devm_request_irq() calls here?

[Severity: Low]
Does this leak the priv->of_gptp device_node reference on R-Car Gen4?

On Gen4, info->ptp->probe() runs ravb_gen4_ptp_probe() earlier in
ravb_probe():

ravb_gen4_ptp_probe() {
    ...
	priv->of_gptp = of_parse_phandle(priv->pdev->dev.of_node, "ptp-timer", 0);
    ...
}

Only of_node_put(priv->of_gptp) in ravb_remove() drops that reference.
No probe error label drops it, and out_free_netdev frees priv along with
the only pointer to the node.

Before this patch, ravb_setup_irqs() ran before ptp->probe(), so IRQ
failures returned before the reference was taken.  Now any of these
failures in the Gen4 multi-IRQ setup goes to out_napi_del and leaks one
reference:

  - a missing named IRQ
  - devm_kasprintf() returning -ENOMEM
  - a devm_request_irq() failure
  - -EPROBE_DEFER

Each deferral retry leaks one more.

The other probe failures after ptp->probe() already leak it.  So when the
commit message says out_napi_del works "exactly like the existing
register_netdev() failure path", that also means the new failure point
leaks the same way.

>  	/* Network device register */
>  	error = register_netdev(ndev);
>  	if (error)

[Severity: High]
This isn't a bug introduced by this patch, but the teardown side of the
same race still looks open.

On the single-IRQ variants (ravb_gen2_hw_info and gbeth_hw_info), the IRQ
is requested through devres as IRQF_SHARED, with ndev as dev_id:

ravb_setup_irq() {
    ...
	error = devm_request_irq(dev, irq_num, handler, flags, devname, ndev);
    ...
}

The handler stays installed until devres_release_all(), which runs after
ravb_remove() or a failed ravb_probe() has returned.

ravb_remove() tears down NAPI, the MDIO bus and desc_bat.  It then calls
pm_runtime_disable() and reset_control_assert(), and finally
free_netdev(ndev).

The probe unwind from out_napi_del does the same.  After this patch it is
reached from a register_netdev() failure with the IRQ already registered.

With CONFIG_DEBUG_SHIRQ, __free_irq() calls action->handler(irq, dev_id)
for every IRQF_SHARED action.  So ravb_interrupt() runs with a freed ndev
on every unbind or module removal.  A real interrupt from another device
on a shared line would do the same.

In that case ravb_interrupt() reads priv->info and priv->pdev from freed
memory.  The guard then passes because pm_runtime_disable() has made
disable_depth non-zero again.  The commit message gives the same reason
for the probe-side bug:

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

spin_lock(&priv->lock) then writes to freed memory, and ISS is read from a
module that is clock-gated and held in reset.

The same guard also lets the handler through in ravb_suspend(), after
pm_runtime_force_suspend() and reset_control_assert() and before the noirq
phase.

Would two changes close these windows?

  - use pm_runtime_get_if_active() in ravb_interrupt()
  - free the IRQ with devm_free_irq() (or disable it and call
    synchronize_irq()) before the NAPI, DMA and netdev teardown

The submission notes describe only the probe error path replay, as a
separate pre-existing devres ordering problem.  ravb_remove() hits the
same problem on every unbind.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211192045.2237063-1-yuanfuxie%40stu.pku.edu.cn
