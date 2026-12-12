Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092456;
	b=sroY7Rg0NDfmiK6A7YG5Cd4xI92/rUlDHnKwbVvUByAdCoJkKyrenSoXLydbdkS8xxmp
	 yRrvMxRIfe3nXmlYmJOYdIdG+zvDqIP0/I7NCxsFoH68SHuoCShAvp0wa4mzeG7YdZBSh
	 9rjaaudo7PMgV/wG+B9pG/MuO5+HQeCN019r2hIFsH0FucKx6/13mk6hj9gIVEOevQjKx
	 YycHgAG+t7y3X1yg3eFPD6LezzNI8hCo0Q5ASMoprSy1cI/VGLQ2ZBQtRG6LsVxmQBUO8
	 2kYR85fJ0UVQRL2RsGkUhxrPPq5ahDZOx+uMIxibhWBgOzJw+/EISNOq6WyesInVLow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092456;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uYg4dKsTvHZjpm/jSrlWP49GrSCzlwB1PD+MDZOgQW0=;
	b=x6KHcaTiuQSfJQjpxoJ8btjQmckz1wSsRatqPloMZbzdsM1S9aB4LrJToMqhP39Y5cSv
	 jZOKAcpJ4Oj/MU3UFxvBxSCxOSxD7NcVS3vPFFyCxpsYK0Y885LhKCxwHECmp8cPU3AWD
	 J6b8hT7jpwl/KkJRGWQRnKiQ7UXG4OfO3qCwBXH7S8SF3m5PzJ/VAGaeM8XKDD3eALN28
	 6wyRlWeN0qonrqEADe/qIkPSehbNKWJsOce02ahc7hKtWX5E4JWdPxc+zcLn9hn0joYFe
	 w0ziADLAvqMqflr/urmDYmrsJ5zPIj34ZCTgARUWhNhfsGvFGgE5WAFBaeOOS/6Hltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6py7RgB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AE9606A31D;
	Sat, 12 Dec 2026 16:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6py7RgB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5F01F00936;
	Sat, 12 Dec 2026 16:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797092455;
	bh=uYg4dKsTvHZjpm/jSrlWP49GrSCzlwB1PD+MDZOgQW0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z6py7RgBITTIELeZF5Q1RCPNt/yn4AoCIAKjUuzPEIlISpEFGWnV0BloBdkNqXyNg
	 MQpHkVGTcv2Cp1Z2kNiZ04jkLzwqv7ZalqXxJrZv4xT2FJxhFlRFG+a7TpL3VoZkaK
	 6v5TypuFCl3QeCqCqXh8V2ADBr0bsnMFDjD4dkSflCYMc4bJgrvp14D2cGG3MaQNaZ
	 CeEhv3kWRVkkCIvyZVkkMoamhl06H5ZK3hIKY9cN4fR/MH8CuNCLWcSy+sC+82MO4w
	 HrZ1ybDM7htHrzPRVHYQavZsLSXEivKcuG6+nAbXL9OsIB5hiszIVf3jjDpZ1yPXT0
	 k5UlZ4SUlGx9w==
Subject:
 Re: [PATCH net] net: ethernet: sunplus: set mac->comm before register_netdev
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Sat, 12 Dec 2026 16:20:54 +0000
Message-ID: <179709245477.3148.6764702257175766674@kernel.org>
In-Reply-To: <B4F737B7-AFFE-40F4-BA72-A5A85D40C8D7@stu.pku.edu.cn>
References: <B4F737B7-AFFE-40F4-BA72-A5A85D40C8D7@stu.pku.edu.cn>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Medium] net: sunplus: register_netdev() precedes comm->ndev[], MAC,
  and RX mode setup
- [Low] The commit message credits the patch with removing an error-path
  bug that never existed.

--

net: ethernet: sunplus: set mac->comm before register_netdev

This patch moves register_netdev() out of spl2sw_init_netdev() and into
the per-port loop of spl2sw_probe(). The call now happens after mac->comm
and the other per-port fields are stored, so that ndo_open can no longer
run with mac->comm still NULL. comm->ndev[i] is now assigned only after
registration succeeds.

> Move the register_netdev() call out of spl2sw_init_netdev() into
> spl2sw_probe(), after mac->comm and the other mac fields are stored, so
> that an open() after registration always finds the per-port data in
> place.  The port enters comm->ndev[] only after it is registered, so a
> register_netdev() failure unwinds through out_unregister_dev with
> comm->ndev[i] unset for this port: the loop skips it, and the old code's
> unregister_netdev() on a device that was never registered goes away with
> it.

[Severity: Low]
Is the last part of this paragraph accurate? In the old code, a
register_netdev() failure inside spl2sw_init_netdev() returned before the
caller stored the device:

spl2sw_init_netdev() {
	...
	ret = register_netdev(ndev);
	if (ret) {
		...
		*r_ndev = NULL;
		return ret;
	}
	...
}

spl2sw_probe() {
	...
	ret = spl2sw_init_netdev(pdev, mac_addr, &ndev);
	if (ret)
		goto out_unregister_dev;

	ndev->irq = irq;
	comm->ndev[i] = ndev;
	...
}

So comm->ndev[i] was never set for a port whose registration failed, and
the out_unregister_dev loop already skipped that port. The old code does
not seem to have ever called unregister_netdev() on an unregistered
device.

Could this sentence be dropped or corrected, so it doesn't read as a
second fix carried by this stable-tagged commit?

> diff --git a/drivers/net/ethernet/sunplus/spl2sw_driver.c b/drivers/net/ethernet/sunplus/spl2sw_driver.c
> index 9ccaf928ed660..b820cc9e53a63 100644
> --- a/drivers/net/ethernet/sunplus/spl2sw_driver.c
> +++ b/drivers/net/ethernet/sunplus/spl2sw_driver.c

[ ... ]

> @@ -463,6 +452,14 @@ static int spl2sw_probe(struct platform_device *pdev)
>  		mac->to_vlan = 0x1 << i;	/* vlan group: i     */
>  		mac->vlan_id = i;		/* vlan group: i     */
>  
> +		ret = register_netdev(ndev);
> +		if (ret) {
> +			dev_err(&pdev->dev, "Failed to register net device \"%s\"!\n",
> +				ndev->name);
> +			goto out_unregister_dev;
> +		}
> +		comm->ndev[i] = ndev;
> +

[Severity: Medium]
Moving comm->ndev[i] = ndev after register_netdev() opens a new
window. In it the netdev is registered and mac->comm is valid, but
the port is not yet in comm->ndev[].

Now that spl2sw_ethernet_open() gets past the mac->comm dereference,
can the port come up in that window and then have its traffic
ignored? spl2sw_rx_poll(), spl2sw_tx_poll(),
spl2sw_ethernet_interrupt() and spl2sw_ethernet_tx_timeout() all look
the port up through comm->ndev[] and skip it while the slot is NULL.
RX packets for this port would then be dropped, and a stopped TX
queue might never be woken.

The two hardware setup calls that still follow register_netdev() in
the loop have a similar problem.

spl2sw_mac_addr_add() programs the shared switch address table
through L2SW_W_MAC_15_0, L2SW_W_MAC_47_16 and L2SW_WT_MAC_AD0. It then
polls for MAC_W_MAC_DONE, without RTNL or any other lock held. Once
the device is registered, spl2sw_ethernet_set_mac_address() can run
concurrently on this port, or on port 0 while port 1 is still being
probed. It updates mac->mac_addr and runs spl2sw_mac_addr_del() and
spl2sw_mac_addr_add() on the same registers. Couldn't the two
sequences interleave and program a wrong address table entry?

spl2sw_mac_rx_mode_set() reads ndev->flags and checks
netdev_mc_empty(ndev) without netif_addr_lock_bh(). It also does a
read-modify-write of L2SW_CPU_CNTL. spl2sw_mac_hw_start(), reached
from ndo_open, does its own read-modify-write of L2SW_CPU_CNTL to
clear MAC_DIS_SOC0_CPU and set MAC_EN_CRC_SOC0. ndo_set_rx_mode can
run concurrently as well. If the probe-side write lands last with a
stale value, could it set MAC_DIS_SOC0_CPU again and leave CPU port 0
disabled on an interface that is already up?

None of comm->ndev[i], spl2sw_mac_addr_add() or
spl2sw_mac_rx_mode_set() seems to need a registered netdev. Would it
be possible to do all three before register_netdev()? The ports that
were actually registered could then be tracked separately for the
out_unregister_dev unwind. This would also follow naturally if
registration became the last step of probe.

[Severity: High]
Is the device still visible before spl2sw_ethernet_open() has everything
it needs?

register_netdev() is still inside the per-port loop. ndev->phydev is only
attached later by spl2sw_phy_connect(), and the NAPI contexts are set up
only after that:

spl2sw_probe() {
	for (i = 0; i < MAX_NETDEV_NUM; i++) {
		...
		ret = register_netdev(ndev);
		...
		ret = spl2sw_mac_addr_add(mac);
		...
		spl2sw_mac_rx_mode_set(mac);
	}
	...
	ret = spl2sw_phy_connect(comm);
	...
	netif_napi_add(ndev, &comm->rx_napi, spl2sw_rx_poll);
	napi_enable(&comm->rx_napi);
	netif_napi_add_tx(ndev, &comm->tx_napi, spl2sw_tx_poll);
	napi_enable(&comm->tx_napi);
	return 0;
	...
}

With two ports, this window covers the whole probe of port 1 while
port 0 is already registered.

An open() in this window goes into spl2sw_ethernet_open(). That function
unmasks the interrupts and then calls phy_start() while phydev is still
NULL:

spl2sw_ethernet_open() {
	...
	mask &= ~(MAC_INT_TX | MAC_INT_RX);
	writel(mask, comm->l2sw_reg_base + L2SW_SW_INT_MASK_0);

	phy_start(ndev->phydev);
	...
}

phy_start() starts with mutex_lock(&phydev->lock) and has no NULL check.
Can this oops the same way as the trace in the commit message?

The IRQ is already requested and the open has just unmasked it. Could
spl2sw_ethernet_interrupt() then call napi_schedule(&comm->rx_napi) or
napi_schedule(&comm->tx_napi) on a zeroed napi_struct?

With state == 0, napi_schedule_prep() succeeds and net_rx_action() would
call a NULL ->poll. If probe then reaches netif_napi_add() while that
NAPI is still queued, it would reinitialize a live list node.

Probe can also fail after such an early open, for example when
spl2sw_phy_connect() fails, or when register_netdev() or
spl2sw_mac_addr_add() fails for a later port. In that case
out_unregister_dev calls unregister_netdev(), which runs
spl2sw_ethernet_stop():

spl2sw_ethernet_stop() {
	...
	phy_stop(ndev->phydev);
	...
}

Is phy_stop() called with a NULL phydev there as well?

The commit message says "an open() after registration always finds the
per-port data in place". That doesn't seem to hold for ndev->phydev or
for the NAPI contexts. The negative control in the test notes only
opened the interface while mac->comm was NULL, so it would not have
exercised this window.

Would it work better to set up all ports, connect the PHYs and add and
enable NAPI first, and only then call register_netdev() as the last step
of probe? Neither of_phy_connect() nor netif_napi_add() appears to need
a registered netdev.

>  		/* Set MAC address */
>  		ret = spl2sw_mac_addr_add(mac);
>  		if (ret)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/B4F737B7-AFFE-40F4-BA72-A5A85D40C8D7%40stu.pku.edu.cn
