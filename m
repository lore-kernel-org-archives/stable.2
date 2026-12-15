Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348354;
	b=gYsH++b8XXj1h9ys9MFYkVCNBcrURvIkbVPi/lLjM+Ic6n0Jt5j+hFoTBRTnWSuhH5UT
	 hEABC6a9xguUFXcJAc7TAw/BwaHrJNafCeYWQzKQiIzvwnfs9TQefeGmIqm9OhLfbnPLZ
	 /9vVi80STMDIt1XUh9lT6Bnwj10DMCT6VJnRvcIeOFp1geNvrkNLy8/ssBZl63uzTODRL
	 sMajnhQHQCfRo5THS3SY+RhTYvugjRboLt5ARHdFgZGWRgnOs05G8FjIBDJVPRTtXURRb
	 Q4D5mlO6dSH0fRXM82zSSrgIguQEIWJaYWPJ5ZJnhroJgzgCZXhLb5UTpkDMK0z81rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348354;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xl+hPG03v2wBTz33N8YqnVSEpFjjrnv9mwAP0jIPiKo=;
	b=LIWg/uh33XEXmWLxxBr+pEROw+HlIM8EEZa0PyfPh7PAAYETZSTy/q6B4/UmQiU4cvbW
	 cXQZ8x0+iFAXGHDVJCeVLRpdw/t1SWOGiFpH9HT0VkxxxIU0kMnbPtu2rAoERo4GKy11r
	 4Yqubt2RnXttm41GA5lWGjGRWx/p3qSLCqRVxOzlMmaCqLTDO5DFTwWjLKqB0PGLcouF/
	 Nwa13Yt8O/sSlv7zXHS7J3tlCzfI/jsTm+8d0fFlKGxRyl7FuVIqo1qf98gReLG5vQnpR
	 7QMJDOhoz6+qgPstgXtG4onWkIcScPw2tFiRK/lNSeY0QhE9plWj9m+q/HcHHxauExw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4JXolMj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A16606A31D;
	Tue, 15 Dec 2026 15:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4JXolMj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 280081F01564;
	Tue, 15 Dec 2026 15:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348353;
	bh=xl+hPG03v2wBTz33N8YqnVSEpFjjrnv9mwAP0jIPiKo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=W4JXolMjFr+wLztAlk7S/lxc6FstRHdm2F0icxjRC6+k2NUGAsaeBDApi8c+f3C44
	 6KPZdl29EggZrICN0gLl1gsxCZU6o4Ipb/jxW35Hq503FpioRyaMmyJ7MBiTfpN4yf
	 H0pVsVHLXpLQm8zIx8Z0+hPkLBnRCA7V017nbkxTAJ3Heafyol/NaLllMliH1IkyEz
	 Eqbek0/VHkVTyyH6Luv4sQQZ9vZaWYFbTScaJW1x0aVyu86we8hZjfvI6I++ducDaB
	 OrnCIkFvp3x+1TJ2el5/RdipNH97FUNSOYtZX+gNdXMENCiobCanSP7mdJ4hOIuz39
	 m4m2b7tXUlP7A==
Subject: Re: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
From: netdev-bot+sashiko@kernel.org
To: iav@iav.lv
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 shenwei.wang@nxp.com, f.fainelli@gmail.com, kmehltretter@gmail.com,
 xiaoning.wang@nxp.com, netdev@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 15:25:52 +0000
Message-ID: <179734835269.3136.6403872952382996258@kernel.org>
In-Reply-To: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix does not cover RTL8211F-VD, which uses the same
  interrupt code.
- [Medium] The Fixes: tag points at f151c147b3af ("net: stmmac: Enable
  mac_managed_pm phylink config"), but the patch only works around one…

--

net: phy: realtek: restore the RTL8211F interrupt enable on resume

This patch changes rtl8211f_resume() so it writes the saved interrupt
enable (priv->iner) back to INER on every resume. Before, it did this only
when the PHY may wake the system. The goal is to recover from a PHY reset
during sleep when the MAC uses MAC-managed PM (stmmac). In that case
phylib never calls phy_init_hw() or config_intr() on resume.

> diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
> index a39ad18382f25..b7863b682fcba 100644
> --- a/drivers/net/phy/realtek/realtek_main.c
> +++ b/drivers/net/phy/realtek/realtek_main.c
> @@ -1411,13 +1411,10 @@ static int rtl8211f_resume(struct phy_device *phydev)
>  	if (ret < 0)
>  		return ret;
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
Does RTL8211F-VD still lose INER the same way?

The RTL8211F-VD entry in realtek_drvs[] uses the same interrupt code as
RTL8211F, but it has the common resume callback:

	PHY_ID_MATCH_EXACT(RTL_8211FVD_PHYID),
	...
	.config_intr	= &rtl8211f_config_intr,
	...
	.resume		= rtl821x_resume,

rtl8211f_config_intr() programs INER and saves it in priv->iner for both
entries. rtl821x_resume() only calls clk_prepare_enable(),
genphy_resume() and rtl8211f_config_rgmii_delay(). So the new write in
rtl8211f_resume() never runs for VD.

The sequence in the commit message is the same for either variant:

- a reset during sleep clears INER
- mdio_bus_phy_resume() returns early under mac_managed_pm
- phylink_resume()->phy_start() only calls __phy_resume()
- phylib does not poll a PHY with a valid IRQ

A stmmac board with an RTL8211F-VD on an interrupt line would then lose
carrier after hibernation restore, or after a GPIO reset in
stmmac_mdio_reset().

The note after the --- line mentions this gap. priv->iner is valid for
both entries. Would moving the write into rtl821x_resume(), next to the
RGMII delay restore, cover both parts?

[Severity: Medium]
The commit carries this tag:

  Fixes: f151c147b3af ("net: stmmac: Enable mac_managed_pm phylink config")

Does this patch fix the regression from that commit, or only one register
in one PHY driver?

stmmac_phylink_setup() sets config->mac_managed_pm = true, so phylib
skips phy_init_hw():

drivers/net/phy/phy_device.c:mdio_bus_phy_resume() {
    ...
	if (phydev->mac_managed_pm)
		return 0;
    ...
}

On the non-WoL path, stmmac_resume() calls stmmac_mdio_reset(priv->mii).
When DT provides snps,reset, this toggles the reset GPIO. After that the
PHY is restarted only through:

stmmac_resume()->phylink_resume()->phy_start()->__phy_resume()

Neither stmmac nor phylink calls phy_init_hw() or config_intr() on this
path. mdio_bus_phy_pm_ops is SIMPLE_DEV_PM_OPS, so hibernation restore
also returns early.

Consider a hibernation power cycle, or any s2idle/deep resume on a board
with snps,reset. Wouldn't every interrupt-driven PHY behind stmmac come
back with its interrupt enable cleared and its config_init() state lost?
That covers:

- other PHY drivers
- RTL8211F-VD
- the rest of the RTL8211F config_init() state (ALDPS, SSC, CLKOUT, LEDs,
  disabling autonomous EEE)

Would a more complete fix re-run phy_init_hw() (config_init plus
config_intr) at the MAC or phylink layer, either after the MAC resets the
PHY or on restore?

If the per-register approach stays, could the commit message say that the
regression from the commit in the Fixes: tag can still occur for other
PHYs and registers?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac%40iav.lv
