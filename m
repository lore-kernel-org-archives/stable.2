Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039012;
	b=e8iEz81Y0laA5GvfMUsyFUP+I2PBZh+t4R8tHKKhy2F58ClQK9CiG/ez4lPBg3dxk6m/
	 1v2JBgbMEITCBKDnZBQPJ+R0pkvqwa0jdAUbJvg9Jl0kUNdtR9wVOl5qTshr/cJm8tq8I
	 Kdc+mszRf8vs1r+X3KSVXmgUp9zO0H1cQH1Vne+DTiC/+BP32HG7/ny8TAqvP1ej4y1ay
	 a0Fe45jZjznplNwOSyWbjgzcuOp5r3aAhOM6Raup3QHE+o1iYm2Ooh4Bret9FU+o3W2My
	 ISFiNf+z/P7L1GEOmPOiCB6bmIt49NNf64YkqxRJGpAoeSs9QnH2dWn6n4Br+f32txA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039012;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SDFdJYMOIXOD/09EfeapX1lQ7l9Tq7CfAeAsfBNbfmU=;
	b=RQR30N1zvYek5v+gNY9cnShCOdhmc4CPdvxSXT90tkWNqDGqU4RiqKkTwhEy58PEnEXy
	 E3CN5QdjvZogDcq4CF61EoblMlkNJDdF1EB8f9LGkiTJ/3NSIWlTVM1ZcQ3+ZWB0sFDBU
	 uyOyZpWBY96WG1Lb2T4coztVfzyrP8xDIj9bNzYPWqUzn53MYG//4MxSoyjcOyyf35kgx
	 6g7RqDC2/FZKvB3UGrk54pP1Qft8fsJwYL5QejCVmhc2CTkxMgQqrx5oKC45ecAxhxKrE
	 zPgOAfbmMIB/bF48v2Hr7bfBmI+CzS6sk1lpVHkdDUXFj+3JDMwosMck1FNruBJb1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbzIvvd1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D446606A31A;
	Wed, 23 Dec 2026 15:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbzIvvd1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89C1B1F000D9;
	Wed, 23 Dec 2026 15:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039012;
	bh=SDFdJYMOIXOD/09EfeapX1lQ7l9Tq7CfAeAsfBNbfmU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gbzIvvd1G4y3RI8+Dt/vqRnTqY0e8V/ThPRQZSpyw2JcbM2TUcM3uf8MHCesVopYL
	 12ln44lkjzhgn/Yo31TBGHgjCWyTPXP577lqoFUiC/JeqT/tAh0q4OD6DnoQbjbUz2
	 jDjQOHzc3cV9TT3QP1OjdpxzDfeg62sDNqWDKLLGgtH9+YmUpurfZ/yBl5Ipn6So1U
	 6h97m2nt+Cc4YmS2xM69dFLoNeKTvf+G0oearIjnkEyZLGLKBjVgD/O+0UqW09BJki
	 hJBteb+CdBaagmosogKkGhJuN5akwN2sg4fhQKEaHFEfu/dxH3AAQctQN9in2WaA/u
	 aDiLhDDSZzwzA==
Subject: Re: [PATCH net v2 1/2] net: phy: dp83867: set INT_OE when enabling
 Wake-on-LAN
From: netdev-bot+sashiko@kernel.org
To: willie.wiholm@tritechsolutions.se
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 thomas.haemmerle@wolfvision.net, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 23 Dec 2026 15:16:51 +0000
Message-ID: <179803901112.179043.11431635019440659918@kernel.org>
In-Reply-To: <20261220-wol-net-v2-1-d8cf66d9a264@tritechsolutions.se>
References: <20261220-wol-net-v2-1-d8cf66d9a264@tritechsolutions.se>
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

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] dp83867: WoL output state (CFG3.INT_OE), and all other WoL
  state, is lost on every phy_init_hw(), and nothing re-applies it.
- [Medium] Discarded (resolved later in the series).
- [Low] dp83867_set_wol() now writes the hardware before a validation
  that can fail.

Pre-existing issues:
- [Medium] Discarded (pre-existing, separate driver, not High/Critical).

--

net: phy: dp83867: set INT_OE when enabling Wake-on-LAN

This patch sets CFG3.INT_OE in dp83867_set_wol() when any WoL mode is
enabled. The WoL interrupt is then driven out on the INT/PWDN_N pin even
when the PHY is polled. When WoL is disabled on a PHY without a valid
IRQ, INT_OE is cleared again.

> diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
> index b4b4931c6f8ce..e3617f01b5d98 100644
> --- a/drivers/net/phy/dp83867.c
> +++ b/drivers/net/phy/dp83867.c
> @@ -233,6 +233,8 @@ static int dp83867_set_wol(struct phy_device *phydev,
>  			    WAKE_BCAST)) {
>  		val_rxcfg |= DP83867_WOL_ENH_MAC;
>  		val_micr |= MII_DP83867_MICR_WOL_INT_EN;
> +		/* WoL is signalled on INT/PWDN_N which must be an output */
> +		phy_set_bits(phydev, DP83867_CFG3, DP83867_CFG3_INT_OE);

[Severity: Medium]
Does INT_OE survive the next phy_init_hw()? The commit message says:

  As a result the first suspend after boot or after a link down/up never
  wakes up.

On stmmac, every ndo_open re-attaches the PHY:

stmmac_open()
  stmmac_init_phy()
    phylink_connect_phy()
      phy_attach_direct()
        phy_init_hw()
          dp83867_phy_reset()
            phy_write(phydev, DP83867_CTRL, DP83867_SW_RESET);
          dp83867_config_init()
            if (phy_interrupt_is_valid(phydev))
                val |= DP83867_CFG3_INT_OE;

The soft reset clears CFG3.INT_OE, and it also clears RXFCFG and the MICR
WoL enable. dp83867_config_init() restores INT_OE only when there is a
PHY IRQ. On polled PHYs, dp83867_config_intr() writes 0 to MICR.

Nothing on this path calls dp83867_set_wol() again. phylink only keeps
wolopts_mac and wol_sopass, and stmmac_init_phy() only re-applies EEE.
netdev->ethtool->wol_enabled stays set, so phy_suspend() still treats
WoL as armed.

After an ifdown/ifup, wouldn't the "first suspend never wakes" symptom
come back unless userspace runs set_wol again?

Even if userspace does run it again, both ethtool paths can skip the
driver call when the request matches what dp83867_get_wol() reports from
RXFCFG:

net/ethtool/wol.c:ethnl_set_wol() {
    ...
	if (!mod)
		return 0;
	ret = dev->ethtool_ops->set_wol(dev, &wol);
    ...
}

net/ethtool/ioctl.c:ethtool_set_wol() {
    ...
	if (wol.wolopts == cur_wol.wolopts &&
	    !memcmp(wol.sopass, cur_wol.sopass, sizeof(wol.sopass)))
		return 0;
    ...
}

If the RXFCFG reset default already reported the requested modes, the
request would never reach dp83867_set_wol(), and INT_OE would stay
clear. I could not confirm the RXFCFG reset value from the tree.

Should the commit message be narrowed? Alternatively, should the WoL
state, including INT_OE, be re-applied after the soft reset?

[Severity: Medium]
With only this patch applied, what acknowledges a WoL event latched in
the clear-on-read ISR on a polled PHY?

INT_OE and MICR WOL_INT_EN are now both set, but in polled mode nothing
reads MII_DP83867_ISR:

  - dp83867_handle_interrupt() needs a real IRQ.
  - dp83867_config_intr() otherwise only runs from phy_init_hw().
  - dp83867_suspend() and dp83867_resume() only call it when there is a
    valid IRQ:

dp83867_suspend() {
	...
	if (phy_interrupt_is_valid(phydev)) {
		phydev->interrupts = PHY_INTERRUPT_DISABLED;
		dp83867_config_intr(phydev);
	}
	...
}

A WoL match while the system is running would leave INT_N asserted into
suspend. With WAKE_BCAST that is any broadcast, and with WAKE_UCAST any
unicast. Could the wake then fail because the PME logic sees no new
edge? With a level-sensitive input, could it fire immediately instead?

The next patch in the series, "net: phy: dp83867: clear latched WoL
interrupt before suspend", seems to fix this. It adds
PHY_ALWAYS_CALL_SUSPEND and reads MII_DP83867_ISR in dp83867_suspend()
when phydev->wol_enabled && !phy_interrupt_is_valid(phydev). So this
only matters if this patch is applied or backported without that one.

>  
>  		if (wol->wolopts & WAKE_MAGIC) {
>  			mac = (const u8 *)ndev->dev_addr;

[Severity: Low]
Can a failed request leave CFG3.INT_OE set? The new phy_set_bits() now
runs before this check:

			if (!is_valid_ether_addr(mac))
				return -EINVAL;

Before this patch, that -EINVAL return had no side effects, because only
reads into local variables came before it.

Now take a polled PHY, a request with WAKE_MAGIC, and an invalid
ndev->dev_addr. The call fails, but the INT/PWDN_N pad has already been
switched from power-down input to interrupt output. RXFCFG and MICR are
never written.

Could the INT_OE write move down next to the final RXFCFG/MICR writes,
so the function either applies everything or nothing? Also, the return
values of the new phy_set_bits() and phy_clear_bits() calls are ignored.

[ ... ]

[Severity: Medium]
This isn't a bug introduced by this patch, but dp83869.c seems to have
the same pattern. dp83869_set_wol() sets MII_DP83869_MICR_WOL_INT_EN
without touching CFG4.INT_OE. dp83869_config_init() only sets INT_OE
when there is a valid IRQ:

	/* Enable Interrupt output INT_OE in CFG4 register */
	if (phy_interrupt_is_valid(phydev)) {
		val = phy_read(phydev, DP83869_CFG4);
		val |= DP83869_INT_OE;
		phy_write(phydev, DP83869_CFG4, val);
	}

dp83869_phy_reset() also does a global DP83869_SW_RESET, which would
clear any INT_OE set by firmware.

If the DP83869 INT/PWDN_N pad behaves like the DP83867 one, would polled
DP83869 boards fail to wake on WoL in the same way?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-wol-net-v2-0-d8cf66d9a264%40tritechsolutions.se
