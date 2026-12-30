Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600146;
	b=rKAOIq/ExxTNSVx1bcq2GsLOsdSWpSHCAckXXeEC3l+UKhCLSJALYkzlYowJvVgdxPwA
	 nUgq28PMsKi4Vkyw4SS8FSBYRz/M3FoClMD8GfZ4VQnnnnTdBQZh4zbWhSlPmqTh0nss0
	 I42maV8/Lg2wLMThQ6Teuj6+aZ/C3bL3Pe91Aytcmbsm23aaN5BPB0Mr7fAr2PMRYGy1+
	 oGoBDzvlhtciluAIhlpjFwIUJ82Cq1da6+ooq09MdcrdkIYaMJ/qz2fRB0gf1wAam/Zfx
	 PbTxoEhdAJdl23O5wsU8iL6+HHhB9UOm8r/sRtO8iyOLNFh6jKAAsyuV6yERmCaY3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600146;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UCzhLBvrDcIwtQ9Sbu0suYjhNO1eSAyJiXI9dRJbpLA=;
	b=TnMPg4ssoouvHs5MAwpmX5IP2fxOmKrMaTtnrQfyLcrNReu3zMTVOOoyzNqVRVR1Op9y
	 76NpsN9is2QxS5VxIJEG9lOXNHfyb8VILa9ATOY1dB4pEG3dZLj8QCxCwWK5gCVI1DEso
	 G22I0//44UH+JnPWtxu4wH1BWGiR1n+ozQTM36awzqqlXiu7M4o59elc0bsMsXIrao9zq
	 LnP9Y7zZ/mS9eY1D+TMy1rlexbjt9pN6WrBVAfDThf7a1w+AzBVkWuJLGpCbUEYJ2638D
	 vEInse9jN8ljSgbYwGq1yXfLil6zp2nRtGalNUcJOzRIH/EuoE3b0vwUiiEkgD9dvdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B89S1Xyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D252606A31F;
	Wed, 30 Dec 2026 03:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B89S1Xyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2B81F000D9;
	Wed, 30 Dec 2026 03:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798600146;
	bh=UCzhLBvrDcIwtQ9Sbu0suYjhNO1eSAyJiXI9dRJbpLA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=B89S1Xyhhe9URo3b7ltPW2kvZwZHwEANKDN7bGHqQQmUvr4xTml4Z7xGYcdUC8D2O
	 aK/BNeH2FSco3I/CTuWsFfUjsXGIsO77j/d8OX1uSrhH1mvwESvI5JptYBDBXDv0Mm
	 6WhRfKPzgpblNIPwBDMmEXiBmSEfUguS0xl4HYvRsPGcSraqq57OEfoNc2gLHnbF8e
	 F81nSbwSbjjeL6K7b6w6aNa6bbxN/niYvRaLLoj2NJGbjnNCKTwP0rAa8LbH7PqWR5
	 8qXve/rt0Js6sc0cJO5AhKaeAffv6bNGH88RIYbiPsw7Hi1qKTI3Fh0bVplzhwHieg
	 9cUP/U2wlzoeg==
Subject: Re: [PATCH net v2] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
From: netdev-bot+sashiko@kernel.org
To: iav@iav.lv
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, biju.das.jz@bp.renesas.com, shenwei.wang@nxp.com,
 f.fainelli@gmail.com, kmehltretter@gmail.com, xiaoning.wang@nxp.com,
 netdev@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 03:09:05 +0000
Message-ID: <179860014514.2435140.18059383625753210905@kernel.org>
In-Reply-To: <20261226-b4-rtl8211f-iner-v2-1-5b033956fadd@iav.lv>
References: <20261226-b4-rtl8211f-iner-v2-1-5b033956fadd@iav.lv>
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

Critical: 0 · High: 0 · Medium: 4 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] With Wake-on-LAN handled by the MAC, rtl8211f_resume() is
  never called during a system sleep cycle, so the new INER restore does…
- [Medium] rtl8211f_resume() now enables the link interrupt while
  phydev->state can still be PHY_HALTED, and a PHY interrupt in that…
- [Medium] net: phy: realtek: clk leak on phy_write_paged() error in
  rtl8211f_resume()

Confirmed issues, not fixed yet:
- [Medium] The RTL8211F-VD in the same driver still loses its interrupt
  enable, and the commit message body does not say so.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but other
  RTL8211F settings are also lost when the PHY is reset during sleep,…
- [Medium] This problem wasn't introduced by this patch, but
  rtl821x_resume() enables the PHY clock on every call, and it is called…

--

net: phy: realtek: restore the RTL8211F interrupt enable on resume

This commit makes rtl8211f_resume() write the saved interrupt enable
(priv->iner) back on every resume, instead of only when the PHY may wake the
system. It addresses a PHY reset during sleep clearing INER, which leaves the
link interrupt off when the MAC manages PM, as seen on ODROID-HC4 after
hibernation.

Link: https://lore.kernel.org/r/20261120-meson-gpio-hibernate-v1-1-462fdd55810a@iav.lv

> diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
> index 460184e1e6d56..37ca7714370fa 100644
> --- a/drivers/net/phy/realtek/realtek_main.c
> +++ b/drivers/net/phy/realtek/realtek_main.c
> @@ -1412,13 +1412,10 @@ static int rtl8211f_resume(struct phy_device *phydev)
>  	if (ret < 0)
>  		return ret;

[Severity: Medium]
This isn't a bug introduced by this patch, but can the rtl821x_resume() call
just above leak a reference on priv->clk?

drivers/net/phy/realtek/realtek_main.c:rtl821x_resume() {
	...
	if (!phydev->wol_enabled)
		clk_prepare_enable(priv->clk);
	...
}

rtl821x_probe() already enables the clock with
devm_clk_get_optional_enabled(). The resume callback then runs from
phy_attach_direct()->phy_resume() and from phy_start()->__phy_resume(),
neither of which checks phydev->suspended.

On a stmmac system resume without WoL, phylink_prepare_resume() and
phy_start() each call it once, while rtl821x_suspend() disables the clock
only once per suspend.

On a board that describes a PHY clock, does the enable count grow on each
sleep cycle so that the clock is never gated? The return value of
clk_prepare_enable() is also ignored here.

>  
> -	/* If the device was programmed for a PME event, restore the interrupt
> -	 * enable so phylib can receive link state interrupts.
> +	/* rtl8211f_suspend() may have left only the PME event enabled, and a
> +	 * reset of the PHY during sleep clears the register.
>  	 */
> -	if (device_may_wakeup(&phydev->mdio.dev))
> -		ret = phy_write_paged(phydev, 0xa42, RTL821x_INER, priv->iner);
> -
> -	return ret;
> +	return phy_write_paged(phydev, 0xa42, RTL821x_INER, priv->iner);

[Severity: Medium]
If this phy_write_paged() fails, does the non-WoL resume path leak a
reference on priv->clk?

When phydev->wol_enabled is false, the rtl821x_resume() call above has
already enabled the clock and powered up the PHY:

	if (!phydev->wol_enabled)
		clk_prepare_enable(priv->clk);

An error from the INER write is then returned without undoing either
step. __phy_resume() clears the suspended flag only on success:

	ret = phydrv->resume(phydev);
	if (!ret)
		phydev->suspended = false;

so phydev->suspended stays true while the PHY is powered up and the
clock is held. The next phy_suspend() returns early because of that
flag and never reaches the clk_disable_unprepare() in
rtl821x_suspend(), and a later resume takes another reference. The
enable count would then stay unbalanced, and the clock would not be
gated in later sleep cycles or after unbind.

Before this patch the write was done only when device_may_wakeup() was
true. In that case phy_suspend() had set phydev->wol_enabled, so
rtl821x_resume() had not taken the clock. Removing the check makes this
error path reachable with the clock reference held.

This needs an MDIO error during resume on a board that describes a PHY
clock, so it should be rare. Should rtl8211f_resume() undo the
rtl821x_resume() steps when the write fails, or would it be better to
handle this in rtl821x_resume() if the INER write moves there?

[Severity: Medium]
Does the RTL8211F-VD still lose its interrupt enable in the same way? Its
entry in realtek_drvs shares the interrupt callbacks, but resumes through
rtl821x_resume():

		PHY_ID_MATCH_EXACT(RTL_8211FVD_PHYID),
		...
		.config_intr	= &rtl8211f_config_intr,
		.handle_interrupt = rtl8211f_handle_interrupt,
		.suspend	= rtl821x_suspend,
		.resume		= rtl821x_resume,

rtl8211f_config_intr() saves priv->iner for the VD as well, but
rtl821x_resume() restores only the RGMII delays and never writes
RTL821x_INER.

If a VD with an interrupt line sits behind a MAC with mac_managed_pm set and
is reset during sleep, INER would stay 0 after resume. phylib does not poll a
PHY that has an interrupt, so would the link stay down until the interface is
closed and reopened? This comes from reading the code and has not been
confirmed on a VD board.

Could the write move into rtl821x_resume(), next to
rtl8211f_config_rgmii_delay(), so that both PHYs are covered?

If not, could the limitation be stated in the commit message body? It is
currently mentioned only below the --- line, which is dropped when the patch
is applied.

[Severity: Medium]
The commit message says:

    Write the saved interrupt enable on every resume.

Is this write reached when Wake-on-LAN is handled by the MAC?

With pl->wolopts_mac set and netdev->ethtool->wol_enabled true,
phylink_suspend() sets PHYLINK_DISABLE_MAC_WOL and skips phylink_stop(), so
phydev->suspended stays 0.

On resume, phylink_prepare_resume() then skips phy_resume():

	if (pl->config->mac_requires_rxc && phydev && phydev->suspended)
		phy_resume(phydev);

phylink_resume() takes the MAC WoL branch, which does not call
phylink_start() and so does not reach phy_start():

	if (test_bit(PHYLINK_DISABLE_MAC_WOL, &pl->phylink_disable_state)) {
		...
		phylink_enable_and_run_resolve(pl, PHYLINK_DISABLE_MAC_WOL);
	} else {
		phylink_start(pl);
	}

mdio_bus_phy_resume() also returns early because stmmac sets mac_managed_pm.

If the PHY is reset during such a sleep, for example in hibernation, would
INER stay 0 and phylib miss later link changes? This has not been confirmed
on hardware.

[Severity: Medium]
Can enabling the link interrupt here cause the PHY to be powered down again
while phydev->state is still PHY_HALTED?

In stmmac_resume(), the PHY is resumed well before phy_start() changes the
state:

stmmac_resume()
  phylink_prepare_resume()
    phy_resume()
      rtl8211f_resume()       <- INER written, phydev->suspended cleared
  stmmac_hw_setup()           <- DMA reset needs RXC
  phylink_resume()
    phylink_start()
      phy_start()             <- state leaves PHY_HALTED

If a link interrupt arrives in between, rtl8211f_handle_interrupt() triggers
the state machine. _phy_state_machine() sees PHY_HALTED and requests a
suspend, which then runs without phydev->lock:

drivers/net/phy/phy.c:_phy_state_machine_post_work() {
	if (state_work == PHY_STATE_WORK_SUSPEND)
		phy_suspend(phydev);
}

Since phydev->suspended is now false, genphy_suspend() would set BMCR_PDOWN.

Could that stop RXC during stmmac_hw_setup() and make it fail, or overlap
with phy_start() and leave the PHY powered down in state PHY_UP?

Before this patch, INER stayed 0 after a PHY reset when the PHY was not a
wakeup device, so the interrupt could not fire in this window in that case.

rtl8211f_config_intr() also calls rtl8211f_ack_interrupt() before it writes
INER, and this path does not. If INSR latches events while INER is 0, could a
stale event raise the interrupt right after this write? Whether the hardware
does that has not been confirmed. Reading INSR first would remove that
trigger, but would not close the whole window.

[Severity: Medium]
This is a pre-existing issue, but are other RTL8211F settings lost in the
same PHY reset and not restored in rtl8211f_resume()?

rtl8211f_set_wol() programs the magic packet MAC address and
RTL8211F_WOL_SETTINGS_EVENTS only when WoL is configured. After a reset,
device_may_wakeup() is still true, so the next rtl8211f_suspend() arms only
the PME interrupt:

	if (device_may_wakeup(&phydev->mdio.dev)) {
		ret = phy_write_paged(phydev, 0xa42, RTL821x_INER,
				      RTL8211F_INER_PME);

Would the PHY then no longer match magic packets, so that Wake-on-LAN
silently stops working on the second sleep cycle?

rtl8211f_probe() also writes 0 to RTL8211F_WOL_SETTINGS_EVENTS, so a restore
kernel that probes the PHY during hibernation would clear the WoL events too.

The ALDPS, SSC and CLKOUT settings are applied only in
rtl8211f_config_init(). That is not reached on resume with MAC-managed PM,
because mdio_bus_phy_resume() returns before phy_init_hw():

	if (phydev->mac_managed_pm)
		return 0;

The LED rules and the autonomous EEE setting are not restored by
rtl8211f_resume() either.

The commit message does say that only the interrupt enable is restored here.

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226-b4-rtl8211f-iner-v2-1-5b033956fadd%40iav.lv
