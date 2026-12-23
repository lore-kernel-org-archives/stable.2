Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039013;
	b=2Ecn2u+ueEFLmZqx87E7suOSWDL/xZ7X3kWwVEI6quHt5zXoXFN7OTeM1pGwl1QqjYVh
	 36OHDaX4CS0JS5wV1C7A5cY+cpu1rBny99FAbQnFdiSCFhdHNBobpimO1WJjma1FvafVM
	 yVfEm+1euqjHZJSPOKh1g3aNb0n2fD2mb5HuR3krmAMudT91v/s7UwC/Bj3Waj2uAsPnO
	 HJPHcDcZKzwMJS8enSFmXpPcWRhjV9XAUVHaRhhd8ktdGFvucWxRDw1CT20Ad24fUUZ/m
	 jsjgcEB4b+dDo8lJ4v2X5u9OtxJsc+zjXAYdopOUyn1hosmfi1+QOCL2ogSMNaAB/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039013;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aGp14p7aWW3eUUgXsFPwuiuFbuvH/u9UuWynvCqUV2Y=;
	b=TwNZVMGwWunOxH975dZopT6yF7BhsJLNEEFdaq/1sy0VISkzWmqJLXzGN+S7PTgUWFIo
	 B3ESxPvGO7Iv+D7XgVo1raK2iafiHw9SThGgUvjVn6KwcLeQnY2404NC97UxVjejafBju
	 f/42W6cCZyDnAYEpOcrndTtWrMYJWAjQZQg17QHjN6fDWr/pwmzwcFLnQ6+4R7j3InxdP
	 GKgrEJkrIg4ItsxM/mqfVpv0fI3ekWbiVA414YMmpOZTS+nGSQoznrFcepfZWBwyBa0yT
	 ropE40v7503yuwHJ0L2+LVEI4mfatWVnflTqERm8bj3rcm31f+so749IRZ9AeFNBk2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkBgdjyr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EEC606A33D;
	Wed, 23 Dec 2026 15:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkBgdjyr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA8541F000DC;
	Wed, 23 Dec 2026 15:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039013;
	bh=aGp14p7aWW3eUUgXsFPwuiuFbuvH/u9UuWynvCqUV2Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KkBgdjyryWE2xIszdS5Oo3Cv+x4SPDHf17S2A43Qjawn4nhohEUrH/j1M7yZlYxxj
	 r1djvOXIrXp33E19LCbr1zGHaz/NcCWoObTAD4K+BcNfPAMNMkxn1pXlixCLFkLw3n
	 mpPzIuVh9BI8VvsCgST9cjLKPnSiuoF/4WQ6iaUOvuHkvbO7Uht+cUtMSByYXNsJ9u
	 rV0FXazPwLtp4SA2IeOhc3GlUUqc2odQyvHf+iAlgcso/CFD/nP7j7ZRSnGOf8mFdU
	 UUwQb2p5FSEkNfJ91FvlTzQw8GFPN7zgJuPBHnvDdrlzYcELbeh6P12B335TiWIp+j
	 oMVrVVk8u9hZg==
Subject: Re: [PATCH net v2 2/2] net: phy: dp83867: clear latched WoL interrupt
 before suspend
From: netdev-bot+sashiko@kernel.org
To: willie.wiholm@tritechsolutions.se
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 thomas.haemmerle@wolfvision.net, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 23 Dec 2026 15:16:52 +0000
Message-ID: <179803901226.179043.8318323099990150470@kernel.org>
In-Reply-To: <20261220-wol-net-v2-2-d8cf66d9a264@tritechsolutions.se>
References: <20261220-wol-net-v2-2-d8cf66d9a264@tritechsolutions.se>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix only clears the latched WOL_INT on one path: when
  something calls phy_suspend() while WoL is enabled.
- [Medium] net: phy: dp83867: dp83867_set_wol() sets INT_OE before MAC
  validation
- [Medium] net: phy: dp83867: dp83867_suspend() sets phydev->suspended on
  WoL phy_stop()
- [Low] net: phy: dp83867: dp83867_suspend() duplicates
  dp83867_ack_interrupt()

--

net: phy: dp83867: clear latched WoL interrupt before suspend

This commit sets PHY_ALWAYS_CALL_SUSPEND for the DP83867 so that
dp83867_suspend() is called when WoL is enabled. In that case, and only
when the PHY has no IRQ, it reads MII_DP83867_ISR to clear a latched
WOL_INT before suspend. That way INT/PWDN_N is not already asserted when
the system goes to sleep.

> diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
> index e3617f01b5d98..d997e10cd5efc 100644
> --- a/drivers/net/phy/dp83867.c
> +++ b/drivers/net/phy/dp83867.c
> @@ -712,6 +712,22 @@ static int dp83867_of_init(struct phy_device *phydev)
>  
>  static int dp83867_suspend(struct phy_device *phydev)
>  {
> +	int ret;
> +
> +	/* The PHY must stay powered up for WoL. Without a PHY IRQ nothing
> +	 * reads ISR, so a WoL event latched while the system was running
> +	 * keeps INT/PWDN_N asserted and the next magic packet does not
> +	 * wake the system. Clear it before suspend.
> +	 */
> +	if (phydev->wol_enabled) {
> +		if (!phy_interrupt_is_valid(phydev)) {
> +			ret = phy_read(phydev, MII_DP83867_ISR);
> +			if (ret < 0)
> +				return ret;
> +		}
> +		return 0;
> +	}
> +

[Severity: Medium]
With PHY_ALWAYS_CALL_SUSPEND set, dp83867_suspend() is now also
called when WoL is enabled and the interface is brought down, not only
on system suspend:

phy_stop()->_phy_state_machine_post_work()->phy_suspend()

Before this patch phy_suspend() returned -EBUSY there and left
phydev->suspended clear. Now the WoL branch of dp83867_suspend()
returns 0 without disabling interrupts or calling genphy_suspend().
phy_suspend() then sets phydev->suspended = true, even though the PHY
is still powered up and, with a PHY IRQ, still has interrupts enabled.

phy_suspend() returns early when phydev->suspended is set, and
mdio_bus_phy_may_suspend() returns !phydev->suspended. This seems to
cause two problems:

- WoL is disabled with ethtool while the interface is down. Nothing
  clears phydev->suspended, so later phy_suspend() calls from
  mdio_bus_phy_suspend() or the detach path return immediately.
  dp83867_suspend() never gets to disable the PHY interrupts or set
  BMCR_PDOWN until the next phy_start()/phy_stop() cycle.

- On a polled PHY, ISR is read once when the interface goes down. A
  magic packet that arrives after that but before system suspend
  latches a new WOL_INT. That WOL_INT is never cleared, because
  phy_suspend() short-circuits on phydev->suspended. MAC drivers such
  as stmmac also skip phylink_suspend() when the netdev is not
  running. INT/PWDN_N then stays asserted during sleep, which is the
  failure this patch is meant to fix.

Is it intended that the WoL branch marks the PHY as suspended while it
is still powered up? If not, how should phydev->suspended be handled
here? Alternatively, could ISR be cleared somewhere that also runs on
system suspend when the interface is already down?

[Severity: Low]
dp83867_ack_interrupt() already does exactly this. It reads
MII_DP83867_ISR, returns the error if the read fails, and returns 0
otherwise.

Could this branch just return dp83867_ack_interrupt(phydev) instead?
That would also remove the need for the new local ret variable.

[Severity: Medium]
This is not part of this patch, but dp83867_set_wol() from patch 1/2
of this series now calls phy_set_bits(phydev, DP83867_CFG3,
DP83867_CFG3_INT_OE) in the WoL enable branch. That call happens
before the MAC address is checked with is_valid_ether_addr() for
WAKE_MAGIC.

If the netdev has an invalid MAC address, dp83867_set_wol() returns
-EINVAL at that check. By then DP83867_CFG3_INT_OE has already been
written to the hardware, but RXFCFG and MICR are never written.

On a polled PHY, INT/PWDN_N is normally the active-low power-down
input. After this error path the pin is left switched to an interrupt
output, even though ethtool reported that enabling WoL failed. It stays
that way until a reset or a later set_wol call that disables WoL.

Could the DP83867_CFG3 write be moved after the MAC address check, next
to where RXFCFG and MICR are written? Then the -EINVAL path would leave
the hardware unchanged.

[ ... ]

> @@ -1274,6 +1290,7 @@ static struct phy_driver dp83867_driver[] = {
>  		.phy_id_mask	= 0xfffffff0,
>  		.name		= "TI DP83867",
>  		/* PHY_GBIT_FEATURES */
> +		.flags		= PHY_ALWAYS_CALL_SUSPEND,

[Severity: Medium]
Does this flag cause dp83867_suspend() to be called on the generic MDIO
bus PM path?

PHY_ALWAYS_CALL_SUSPEND is only checked in phy_suspend():

drivers/net/phy/phy_device.c:phy_suspend() {
    ...
	if (phydev->wol_enabled && !(phydrv->flags & PHY_ALWAYS_CALL_SUSPEND))
		return -EBUSY;
    ...
}

On system suspend, mdio_bus_phy_suspend() returns before it reaches
phy_suspend() in two cases. One is when mac_managed_pm is set. The other
is when mdio_bus_phy_may_suspend() returns false:

drivers/net/phy/phy_device.c:mdio_bus_phy_suspend() {
    ...
	if (!mdio_bus_phy_may_suspend(phydev))
		return 0;

	phydev->suspended_by_mdio_bus = 1;

	return phy_suspend(phydev);
}

mdio_bus_phy_may_suspend() returns false for the same WoL-enabled cases
this patch targets:

drivers/net/phy/phy_device.c:mdio_bus_phy_may_suspend() {
    ...
	if (!netdev && phy_may_wakeup(phydev))
		return false;
    ...
	if (netdev->ethtool->wol_enabled)
		return false;
    ...
	if (netdev->dev.parent && device_may_wakeup(netdev->dev.parent))
		return false;
    ...
	if (device_may_wakeup(&netdev->dev))
		return false;
    ...
}

For a detached PHY, phy_may_wakeup() falls back to dp83867_get_wol(). So
it returns true whenever WoL is armed in RXFCFG.

In all of these cases dp83867_suspend() is never called and
MII_DP83867_ISR is never read. A WOL_INT latched at runtime would still
keep INT/PWDN_N asserted during sleep. Does that leave the same wake
failure in place?

The fix appears to depend on something calling phy_suspend() while WoL
is enabled, for example a MAC suspend path that calls phy_stop() or
phylink_stop().

stmmac does this, at least when the interface is running and WoL is
PHY-only:

stmmac_suspend()->phylink_suspend()->phylink_stop()->phy_stop()->phy_suspend()

Two cases would not get the ISR read:

- a MAC that leaves PHY PM to the MDIO bus ops
- an attached PHY whose interface is down or was never started

I have not found a specific in-tree MAC paired with the DP83867 that
skips phy_stop() at suspend.

The commit message says:

    With WoL enabled, phy_suspend() does not call the driver's suspend
    callback, so the driver has no chance to clear the interrupt. Set
    PHY_ALWAYS_CALL_SUSPEND ...

Could the commit message say that this only covers paths where
phy_suspend() is actually reached? Alternatively, could the ISR be
cleared somewhere that also covers the early returns in
mdio_bus_phy_suspend()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-wol-net-v2-0-d8cf66d9a264%40tritechsolutions.se
