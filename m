Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135613;
	b=lNJLy96aW5UGDYDiQPeOU8qIFQ/ov5KAbxtO0SFjT7nrDSUXWai4h5pzjjvB+y2ma36x
	 WbKOkCQsbwOOMLKWDZkDzrWq7BB+ZrfdTdbShSqrttM3sfX3W1ijW09/2TUACfnDNRZRx
	 LlT1fXYYdD7KSfSGty47Bxt7WB11YBS9Y0EaAJFYeBhsKmt8AmDyspV6XJmc7yL5QIoqS
	 fvYKLkaX/kaNBeqhgsTCYWiADY1AxRJU9JGTBk5Fpqnb+eO1SgEgreT2Q91RdDVvywvDU
	 0t+S43EZF54qC2bs9qyBayCk+Md4PxJju3dbqhRcP3k7XzV/f1kLHyX/9MhpM+c68Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135613;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aLdx4IAv9X4GjTRAOX77+BvKcyG0nx/MiUxbkAkfQrA=;
	b=AC7ryX7Gpj9kfzuQRGwiIOzFIeFCPS2WL0pK0ufxvvv09inzx9bNimkqEMeYyX3I1LPe
	 vt5vS1F+JdBoaEaXF3w9b9rAujTGmAGLVU6MswMwtA5Gn6eOd8wygVKWWRJ1AuWBS3iZr
	 Ck8SpSBPqk3Eb5UUBMl7+2JFc27U5wc/1aG9hNGMYtEujhjuiytGZU1hPhcGzljSBFBSm
	 bYDtxp4XugXlrRVsO/SZ4G9ObBKgBZYbF2v5k3DTVzJzQRTV7A8UqJf8ZZvKXsyFa4xRx
	 pNbEyvavzypIMhLoa163Ua2+pNSZDUpT0vsWmm72UUpPDemb+ya4vITxkz7Q5UsCKpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfXM7cAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06BE606A31D;
	Sun, 13 Dec 2026 04:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfXM7cAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C791F00936;
	Sun, 13 Dec 2026 04:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135613;
	bh=aLdx4IAv9X4GjTRAOX77+BvKcyG0nx/MiUxbkAkfQrA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nfXM7cAHv6Jykp6rayzun9okhATGlhMVEve+MLsWqX0YVq6B93w+ZwXEiTtcowCdO
	 afwBZGzb4nz4vOU9Ht73RXZ6piDAxLnjFRTdldMTd+WBe0vpWs/jUo4pjaONSGj1H/
	 1DwRe0sRg6jG7lsgqQmBk7wmJpUnK0VAJ8XIGaZP9bWXFblEcfP9Sik+hkSI2om7jd
	 mmQ2Y18JlHtdwEkFbCymfeLYl2jnPGIT96IJ3wy35CGkST+sgMfWUpT7iMBAFV2L1W
	 tP066thoNKH7mCAVUsJqd5sYrz5iUDXzYsZE94i1HqmsknoURFqVgvdFIUtAWG3sGX
	 b6zi/V9eZkT8A==
Subject:
 Re: [PATCH net] net: ucc_geth: init priv fields before register_netdev
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 stable@vger.kernel.org, kees@kernel.org, rosenp@gmail.com,
 maxime.chevallier@bootlin.com, horms@kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 04:20:11 +0000
Message-ID: <179713561197.3136.7415583933669808796@kernel.org>
In-Reply-To: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn>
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

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch moves the private-field assignments ahead of
  devm_register_netdev(), but ucc_geth_probe() still initializes netdev…

Pre-existing issues:
- [High] ucc_geth registers its netdev with devm_register_netdev(), so
  unregister_netdev() runs only from devres_release_all(), after probe…
- [High] uec_get_regs() in
  drivers/net/ethernet/freescale/ucc_geth_ethtool.c reads ugeth->ug_regs…

--

net: ucc_geth: init priv fields before register_netdev

This patch moves the ugeth->ug_info, ugeth->dev, ugeth->ndev and
ugeth->node assignments in ucc_geth_probe() to before
devm_register_netdev(). The goal is to stop ethtool callbacks such as
uec_get_ringparam() from seeing a NULL ug_info once the netdev is
visible.

> diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/ethernet/freescale/ucc_geth.c
> index 7af4b5e3f38ea..0e4427b30c95f 100644
> --- a/drivers/net/ethernet/freescale/ucc_geth.c
> +++ b/drivers/net/ethernet/freescale/ucc_geth.c
> @@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device* ofdev)
>  
>  	ugeth->phylink = phylink;
>  
> +	ugeth->ug_info = ug_info;
> +	ugeth->dev = device;
> +	ugeth->ndev = dev;
> +	ugeth->node = np;
> +
>  	err = devm_register_netdev(&ofdev->dev, dev);

[Severity: Medium]
With the assignments moved, ucc_geth_probe() still initializes netdev state
after the device is published. of_get_ethdev_address() runs after
devm_register_netdev() has returned:

ucc_geth_probe()
    devm_register_netdev(&ofdev->dev, dev);
    ...
    of_get_ethdev_address(np, dev);
        eth_hw_addr_set()
            dev_addr_mod()
                rb_erase(&ha->node, &dev->dev_addrs.tree);
                memcpy(&ha->addr[offset], addr, len);
                memcpy(&dev->dev_addr_shadow[offset], addr, len);
                __hw_addr_insert(&dev->dev_addrs, ha, dev->addr_len);

This runs without RTNL or dev_addr_sem held.

A concurrent SIOCSIFHWADDR or RTM_SETLINK IFLA_ADDRESS takes both locks and
goes through ucc_geth_set_mac_addr()->eth_hw_addr_set()->dev_addr_mod() on
the same dev_addrs tree.

Can these two updates interleave and trigger the WARN in dev_addr_check()
or __hw_addr_insert(), or corrupt dev->dev_addrs.tree?

The commit message also says:

  The ndo_open path cannot reach the uninitialized fields before the MAC
  is written, because eth_validate_addr() rejects the all-zero address

Does this still hold once userspace has set a valid MAC in this window?
With this patch ucc_geth_open() can succeed there, because ugeth->dev is
now set and this call no longer faults:

    err = phylink_of_phy_connect(ugeth->phylink, ugeth->dev->of_node, 0);

ucc_geth_init_mac() would then program MACSTNADDR1/2 from the user's
address. After that, probe overwrites dev->dev_addr with the DT/nvmem MAC,
without going through ndo_set_mac_address and without NETDEV_CHANGEADDR.

Wouldn't the hardware then keep filtering on the old address while the
kernel reports the new one?

The RTM_NEWLINK and uevent sent at registration also advertise
00:00:00:00:00:00, and nothing is sent after the MAC is written.

Could of_get_ethdev_address() and its -EPROBE_DEFER check move before
devm_register_netdev() as well, so that registration is the last step of
probe that can fail? That would also remove the phylink_destroy() unwind
that currently runs after registration.

>  	if (err) {
>  		if (netif_msg_probe(ugeth))
> @@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device* ofdev)
>  	if (err == -EPROBE_DEFER)
>  		goto err_destroy_phylink;

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but it
sits right next to the reordered lines. The netdev is registered with
devm_register_netdev(), so unregister_netdev() only runs from devres. That
happens after probe fails or after ucc_geth_remove() returns.

If of_get_ethdev_address() returns -EPROBE_DEFER (for example passed on
from the nvmem MAC provider), this goto runs:

err_destroy_phylink:
	phylink_destroy(phylink);
err_put_tbi:
	of_node_put(ug_info->tbi_node);

while the netdev is still registered. ugeth->phylink is left pointing at
the memory that phylink_destroy() freed with kfree(pl) until devres
unregisters the device.

In that window, can unprivileged ethtool getters pass the freed phylink to
phylink_ethtool_*()? Examples are ETHTOOL_GLINKSETTINGS
(uec_get_ksettings()), ETHTOOL_GPAUSEPARAM (uec_get_pauseparam()) and
get_wol.

The remove path seems to have the same ordering problem:

static void ucc_geth_remove(struct platform_device* ofdev)
{
	...
	ucc_geth_memclean(ugeth);
	phylink_destroy(ugeth->phylink);
	of_node_put(ugeth->ug_info->tbi_node);
}

ucc_geth_memclean() frees the TX/RX rings and skbs and the MURAM. It
ucc_fast_free()s uccf and sets it to NULL, and it iounmaps ug_regs. If the
interface is up, TX, NAPI and the IRQ handler can keep running against the
freed rings until devres runs.

Devres then does:

unregister_netdev()
  dev_close()
    ucc_geth_close()
      ucc_geth_stop()
        phylink_stop(ugeth->phylink)      <- phylink already freed
        ugeth_disable()
          uccf->enabled_tx                <- uccf is NULL
      phylink_disconnect_phy(ugeth->phylink)

Does unbind or rmmod of an interface that is up end in a use-after-free
followed by a NULL pointer dereference here?

This ordering appears to come from the devm_register_netdev conversion
(85d05befbbfc) and the phylink conversion (53036aa8d031).

Moving of_get_ethdev_address() and its -EPROBE_DEFER check before
devm_register_netdev() would address the probe side. Unregistering the
netdev before teardown in ucc_geth_remove() would address the remove side.

[ ... ]

[Severity: High]
This isn't a bug introduced by this patch, but uec_get_regs() in
drivers/net/ethernet/freescale/ucc_geth_ethtool.c reads through
ugeth->ug_regs without checking it for NULL:

	u32 __iomem *ug_regs = (u32 __iomem *)ugeth->ug_regs;
	u32 *buff = p;

	for (i = 0; i < sizeof(struct ucc_geth) / sizeof(u32); i++)
		buff[i] = in_be32(&ug_regs[i]);

ug_regs is only mapped in ucc_struct_init(). That is reached from
ucc_geth_init_mac() via ucc_geth_open(), ucc_geth_resume() and
ucc_geth_timeout_work(), never from probe. ucc_geth_memclean() unmaps it
and sets it back to NULL on every stop.

Can ethtool -d (ETHTOOL_GREGS) on an interface that is registered but not
open oops here while RTNL is held? ethtool_get_regs() calls
ops->get_regs() without checking netif_running(). This covers both the
time between probe and the first open and any time after an ifdown.

uec_get_ethtool_stats() in the same file already handles a NULL ug_regs:

	if (ugeth->ug_regs)
		base = (u32 __iomem *)&ugeth->ug_regs->tx64;
	else
		base = NULL;

Should uec_get_regs() have a similar check?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212041819.2913099-1-yuanfuxie%40stu.pku.edu.cn
