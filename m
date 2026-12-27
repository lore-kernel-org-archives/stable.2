Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340256;
	b=KKXO6Yd/bTbIocU3C6NsLdmFDTpM5D265psvuMaPQU6mWP7mJz6DqYWmjRGAUT0+LPdq
	 m1AsXQBYijHCSjO+SHo3HHYDI+GU+q7GMnYFRqjOLLAOiK37oBnhC4ONZz2dW3kALsqZd
	 NpgHpHhcMXAWGmr2BlFZIMseH7Zk+ydKDRFC+zvUa/ez946foGXrRcOOqQGI+u5nOF9qE
	 wbO5LHb4jRSOWg0lMren+V6ba88WGOCIhNxBOBaapLB0pvv4WqJQaFYmz+QyX8ZW2fIu+
	 IQjikvzbR9pHgCYCz9ot4X+x0jFyd11yf4I4DculQGWAFsz6qGPNncAfiQyF2odtVtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340256;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=hJcNytgVjXbVoCA9oU1HjXvvbvT0gtLYRHPyYotS24I=;
	b=g0+hxUyWxspB0LCM7eirgNJLSJAcO3ilFueR5Xmkb5tMNbN+dKv7hJZx0GNgCpyZ4KBz
	 c5Ps+VLocY97tzBb3MadqHD8VTDfPy1nv7lZ7VRqgyldcBsK++abb5szvXUTRIwk8JA/a
	 Y9i+zMfbayI6ztsC27TJh1DIYJScUMpkLPL3dekQH4qnba/G8EULedVbrL2rbrmkqLm2h
	 qSVm8NVRxeU128eKS3ftkhgBj0CtFgRasXHa4sQj+Id4Zl2NAteS4Rk1j1vPdQ07Xind5
	 Gx4LRukaQvRYbstg24uyOpMUa75yrKWB/pn9pJSTPvcD875Bu8aVpVkmUPd45meYD4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eShy+X+O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E31606A31A;
	Sun, 27 Dec 2026 02:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eShy+X+O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2671F000DA;
	Sun, 27 Dec 2026 02:57:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798340256;
	bh=hJcNytgVjXbVoCA9oU1HjXvvbvT0gtLYRHPyYotS24I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eShy+X+O6PD7WlnGk5ChVYqGVuiSJ2k94klvamb52ZzB/A6a1yrMeLorOV64dSbTr
	 XWIS/d1ABynPgfUs6IpWs1ahnmQx5B8hqT7vn1UhXNFRSvx32zmew4l2PfmcX38wxj
	 hUMD+1KYcSj0ZSOG9NB1bmNq7TR31ujXr4OVEgy0cfPsMLk+VQowSeSm6U5XLHjB0d
	 S2inVs5vet9vzvaWxAlj2/0joWDl52VTjURUEZ1562AZZ9yNRLsAghJUEZeABVVs4S
	 WRZk7+tsfnRmW3uuVb6OPpHRvPRJmY9I2QpE3PUy5wwrpKEVMpeiHeQ7tCIRYyKoBg
	 uBmg80OqrSGQg==
Subject:
 Re: [PATCH net v2] r8169: suspend and resume phylink during system sleep
From: netdev-bot+sashiko@kernel.org
To: kernel@fyffe.ca
Cc: netdev@vger.kernel.org, regressions@lists.linux.dev, hkallweit1@gmail.com,
 nic_swsd@realtek.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, javen_xu@realsil.com.cn, briannorris@chromium.org,
 linux@leemhuis.info, stable@vger.kernel.org
Date: Sun, 27 Dec 2026 02:57:34 +0000
Message-ID: <179834025479.179043.4541627823345900684@kernel.org>
In-Reply-To: <20261223024427.8663-1-kernel@fyffe.ca>
References: <20261223024427.8663-1-kernel@fyffe.ca>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 4 (3) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In rtl_shutdown() with WoL armed and the interface up, the
  patch moves the speed-down ahead of rtl8169_net_suspend(), so…
- [Medium] On system resume with WoL disabled, a LinkChg interrupt can
  race with the new phylink_resume() call and leave the PHY powered down.
- [Medium] On DASH-enabled controllers, the new
  phylink_suspend(tp->phylink, false) call in rtl8169_suspend() can…
- [Medium] r8169: rtl8169_resume() runs runtime resume and attach outside
  rtnl_lock()
- [Low] The commit body does not say that runtime resume lost the same
  phy_stop()/phy_start() pair in commit 8a3c76523e44 ("r8169: add…
- [Low] rtl8169_suspend() passes a literal `false` as the @mac_wol
  argument of phylink_suspend(), even when MAC-handled Wake-on-LAN is…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the runtime PM
  resume path still brings the MAC up without restarting phylink, and on…
- [High] This problem wasn't introduced by this patch, but
  rtl8169_runtime_suspend() can deadlock against rtl8169_close().
- [Medium] This problem wasn't introduced by this patch, but the new
  rtl_wol_speed_down() comment points to an ordering bug in the phylink…
- [Medium] This problem wasn't introduced by this patch, but
  rtl8169_resume() ignores the return value of…
- [Medium] This problem wasn't introduced by this patch, but
  rtl8169_resume() calls rtl8169_runtime_resume() without RTNL and takes…

--

r8169: suspend and resume phylink during system sleep

This commit calls phylink_suspend() and phylink_resume() from the r8169
system sleep handlers so that the PHY advertisement is restored on resume.
It also moves the Wake-on-LAN speed-down out of rtl_prepare_power_down() and
into the suspend, runtime suspend and shutdown paths, so that it runs before
the PHY is stopped.

> Before commit 8a3c76523e44 ("r8169: add support for phylink"),
> rtl8169_down() called phy_stop() and rtl8169_up() called phy_start(),
> which makes phylib write the advertisement back to the PHY. These
> functions run during system suspend and resume also. The phylink
> conversion moved the stop and start calls to the close and open paths,
> so with WoL disabled, nothing restores the advertisement on resume.

[ ... ]

> Pass false for mac_wol even with WoL armed. The PHY is reset on resume,
> so it needs the full restart.

[Severity: Low]
This isn't a bug, but could the changelog say that runtime resume lost the
same phy_stop()/phy_start() pair and is deliberately left unchanged?

The only statement about this is below the --- line, so it is dropped when
the patch is applied:

    I couldn't reproduce the slow link after a runtime resume, so v2 doesn't
    restart the PHY there.

The rationale "The PHY is reset on resume, so it needs the full restart" also
reads as if it applies to rtl8169_runtime_resume() in
drivers/net/ethernet/realtek/r8169_main.c, which goes through the same reset:

rtl8169_runtime_resume()
  rtl8169_up()
    rtl8169_init_phy()
      phy_speed_up()
      genphy_soft_reset()

> diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
> index 0d51ac91237a1..4aa5075765f56 100644
> --- a/drivers/net/ethernet/realtek/r8169_main.c
> +++ b/drivers/net/ethernet/realtek/r8169_main.c

[ ... ]

> @@ -5923,6 +5921,16 @@ rtl8169_get_stats64(struct net_device *dev, struct rtnl_link_stats64 *stats)
>  	pm_runtime_put_noidle(&pdev->dev);
>  }
>  
> +/*
> + * Reduce the link speed for WoL. Must run before phy_stop(), which clears
> + * the link partner's advertisement that phy_speed_down() needs.
> + */

[Severity: Medium]
This isn't a bug introduced by this patch, but does phylink_suspend() in
drivers/net/phy/phylink.c break the ordering rule described in this comment?

When phylink_phy_pm_speed_ctrl() is true, it stops the PHY first and reduces
the speed afterwards:

	} else {
		phylink_stop(pl);
	}

	if (phylink_phy_pm_speed_ctrl(pl))
		phylink_speed_down(pl, false);

If the link was up, phylink_stop()->phy_stop() clears
phydev->lp_advertising. The later phy_speed_down() then finds no common speed
and returns -EINVAL, which is ignored.

Would drivers that set wol_phy_speed_ctrl, such as stmmac, then stay at full
link speed during suspend with PHY WoL? r8169 doesn't set that flag, so it is
not affected, and this would belong in a separate fix.

> +static void rtl_wol_speed_down(struct rtl8169_private *tp)
> +{
> +	if (netif_running(tp->dev) && device_may_wakeup(tp_to_dev(tp)))
> +		phylink_speed_down(tp->phylink, false);
> +}
> +

[ ... ]

> @@ -5951,6 +5959,10 @@ static int rtl8169_suspend(struct device *device)
>  	struct rtl8169_private *tp = dev_get_drvdata(device);
>  
>  	rtnl_lock();
> +	rtl_wol_speed_down(tp);
> +	/* mac_managed_pm is set, so phylib won't stop the PHY for us */
> +	if (netif_running(tp->dev))
> +		phylink_suspend(tp->phylink, false);

[Severity: Low]
This isn't a bug, but could the comment in rtl8169_suspend() also explain why
false is passed when WoL is armed?

The phylink_suspend() kernel-doc describes the argument as:

 * @mac_wol: true if the MAC needs to receive packets for Wake-on-Lan

r8169 programs its wake modes in the MAC through __rtl8169_set_wol(), and
rtl_wol_enable_rx() keeps the MAC accepting frames, so false looks like a
mismatch with that description.

It works today because rtl_mac_link_down() leaves MAC RX alone and
phy_suspend() returns -EBUSY while wol_enabled is set. The commit message
covers the choice, but nothing in the source records it.

[Severity: Medium]
Can this phylink_suspend() call power down the internal PHY on DASH-enabled
controllers after WoL has been enabled and then disabled from userspace?

rtl_init_one() sets dev->ethtool->wol_enabled = 1 for DASH devices, and
__rtl8169_set_wol() leaves the flag alone in that case:

	if (!tp->dash_enabled) {
		rtl_set_d3_pll_down(tp, !wolopts);
		tp->dev->ethtool->wol_enabled = wolopts ? 1 : 0;
	}

But the ethtool core overwrites it after a successful set_wol, for example in
net/ethtool/wol.c:ethnl_set_wol():

	dev->ethtool->wol_enabled = !!wol.wolopts;

After "wol g" followed by "wol d" the flag is 0, so phy_suspend() is no
longer blocked:

rtl8169_suspend()
  phylink_suspend()
    phylink_stop()
      phy_stop()
        phy_suspend()
          genphy_suspend()    <- sets BMCR_PDOWN

Before this patch, system suspend didn't stop the PHY. Whether the DASH
firmware powers the PHY up again after the driver stop command can't be
determined from the source. If it doesn't, would the out-of-band management
link be lost during sleep?

>  	rtl8169_net_suspend(tp);
>  	if (!device_may_wakeup(tp_to_dev(tp)))
>  		clk_disable_unprepare(tp->clk);
> @@ -5962,6 +5974,7 @@ static int rtl8169_suspend(struct device *device)
>  static int rtl8169_resume(struct device *device)
>  {
>  	struct rtl8169_private *tp = dev_get_drvdata(device);
> +	int ret;
>  
>  	if (!device_may_wakeup(tp_to_dev(tp)))
>  		clk_prepare_enable(tp->clk);

[Severity: Medium]
This is a pre-existing issue, but should rtl8169_resume() check the return
value of clk_prepare_enable(tp->clk)?

On boards that provide the optional ether_clk, if re-enabling it fails with
WoL disabled, resume still programs the MAC and PHY registers and now also
runs phylink_resume(). It then returns 0 to the PM core, because
rtl8169_runtime_resume() always returns 0.

clk_prepare_enable() holds no reference on failure. Would the next
rtl8169_suspend() with WoL disabled, or the devm release on unbind, then call
clk_disable_unprepare() on a clock that was never re-enabled?

> @@ -5972,7 +5985,14 @@ static int rtl8169_resume(struct device *device)
>  	if (rtl_is_8116af(tp))
>  		rtl_lowpower_hidden_functions(tp->pci_dev);
>  
> -	return rtl8169_runtime_resume(device);
> +	ret = rtl8169_runtime_resume(device);
> +
> +	rtnl_lock();

[Severity: Medium]
Can an open or close of the interface slip in between this unlocked
rtl8169_runtime_resume() call and the rtnl_lock() below it?

rtl8169_suspend() does all of its work under RTNL, but here the chip
bring-up and netif_device_attach() run without it. Only the
netif_running() check and phylink_resume() are covered.

If the interface was down across suspend, an open can run as soon as the
device is marked present:

CPU0                              CPU1
rtl8169_resume()
  rtl8169_runtime_resume()
    netif_device_attach()
                                  rtnl_lock()
                                  __dev_open()
                                    rtl_open()
                                      phylink_start()
                                        phy_start()
                                          state = PHY_UP
                                  rtnl_unlock()
  rtnl_lock()
  netif_running() is now true
  phylink_resume()
    phylink_start()
      phy_start()    <- WARN, state is not READY or HALTED

phylink_resume() is then called without a matching phylink_suspend().
This case is new with this patch.

If the interface was up across suspend, __dev_close_many() calls
rtl8169_close() even while the device is detached. That can free the
rings and clear tp->TxDescArray while rtl8169_up() is still using them,
which is a pre-existing problem. With this patch the close also reaches
phy_stop() with the PHY already in PHY_HALTED, which triggers the WARN
there.

The pm_runtime_get_sync() calls in rtl_open() and rtl8169_close() don't
serialize against this, because the device is already RPM_ACTIVE during
system resume and they return immediately.

Userspace is frozen at this point, so the open or close would have to
come from a kernel context such as a workqueue, and the window is
narrow.

Could rtl8169_resume() take rtnl_lock() before calling
rtl8169_runtime_resume() and hold it until after phylink_resume()? The
lock can't go into rtl8169_runtime_resume() itself, since rtl_open() can
reach that function through pm_runtime_get_sync() with RTNL already
held.

[Severity: Medium]
This isn't a bug introduced by this patch, but should rtnl_lock() be taken
before the rtl8169_runtime_resume() call in rtl8169_resume()?

rtl8169_runtime_resume() checks tp->TxDescArray and brings the chip up without
RTNL on this path:

	if (tp->TxDescArray)
		rtl8169_up(tp);

	netif_device_attach(tp->dev);

rtl8169_close() frees the rings and clears tp->TxDescArray under RTNL. If the
interface is closed in this window, can rtl8169_up() enable NAPI and program
the chip with descriptor rings that are being freed?

Userspace is frozen here, so the close would have to come from a kernel
context. Network namespace teardown on the netns workqueue is one candidate,
but it isn't established that it can overlap this window in practice.

With this patch, a close between phylink_suspend() and phylink_resume() would
also hit the phy_stop() warning for a PHY in PHY_HALTED.

> +	if (netif_running(tp->dev))
> +		phylink_resume(tp->phylink);
> +	rtnl_unlock();
> +
> +	return ret;
>  }

[Severity: Medium]
Can a LinkChg interrupt race with this phylink_resume() call in
rtl8169_resume() and leave the PHY powered down when WoL is disabled?

rtl8169_suspend() now leaves phydev->state at PHY_HALTED across sleep, while
rtl8169_runtime_resume() resumes the PHY and unmasks interrupts before
phylink_resume() restarts it:

CPU0                                 CPU1
                                     rtl8169_runtime_resume()
                                       rtl8169_up()
                                         rtl8169_init_phy()
                                           phy_resume()
                                         rtl_hw_start()
                                           rtl_irq_enable()
rtl8169_interrupt()
  phy_mac_interrupt()

phy_state_machine()
  mutex_lock(&phydev->lock)
  sees PHY_HALTED, picks
    PHY_STATE_WORK_SUSPEND
  mutex_unlock(&phydev->lock)
                                     phylink_resume()
                                       phy_start()
                                         __phy_resume()
                                         phydev->state = PHY_UP
  phy_suspend()
    genphy_suspend()
      sets BMCR_PDOWN

phy_suspend() runs here without the lock and without rechecking the state. The
following PHY_UP pass calls genphy_restart_aneg(), which doesn't clear
BMCR_PDOWN.

Would the link then stay down until something resumes the PHY again, such as
an interface down/up? Before this patch the PHY state machine wasn't halted
across system sleep, so an early LinkChg didn't take this path.

>  
>  static int rtl8169_runtime_suspend(struct device *device)
> @@ -5986,6 +6006,7 @@ static int rtl8169_runtime_suspend(struct device *device)
>  
>  	rtnl_lock();

[Severity: High]
This is a pre-existing issue, but can this rtnl_lock() in
rtl8169_runtime_suspend() deadlock against rtl8169_close()?

This needs runtime PM set to auto and the interface up without carrier, so
that the autosuspend delay expires while the interface is being set down:

CPU0                                 CPU1
rpm_suspend()
  status = RPM_SUSPENDING
                                     __dev_close_many()    <- RTNL held
                                       rtl8169_close()
                                         pm_runtime_get_sync()
                                           rpm_resume()
                                             waits for the status to
                                             leave RPM_SUSPENDING
  rtl8169_runtime_suspend()
    rtnl_lock()    <- blocks

The wait in rpm_resume() is uninterruptible and has no timeout. The suspend
callback can't finish without RTNL, and RTNL isn't released until the suspend
finishes.

The new rtl_wol_speed_down() call sits inside this existing RTNL section.

>  	__rtl8169_set_wol(tp, WAKE_PHY);
> +	rtl_wol_speed_down(tp);
>  	rtl8169_net_suspend(tp);
>  	rtnl_unlock();

[Severity: High]
This isn't a bug introduced by this patch, but does a runtime suspend and
resume cycle leave the SerDes unprogrammed on RTL8127 ATF fiber devices
(RTL_SFP_8127_ATF)?

rtl8169_runtime_suspend()->rtl8169_net_suspend()->rtl8169_down() resets it:

	/* Reset SerDes PHY to bring down fiber link */
	if (tp->sfp_mode == RTL_SFP_8127_ATF)
		rtl_sfp_reset(tp);

On the way back, rtl8169_runtime_resume()->rtl8169_up() skips PHY init,
because tp->phydev is NULL in SFP mode:

	if (tp->phydev)
		rtl8169_init_phy(tp);

r8127_sfp_init_10g() and r8127_sfp_init_1g() are only called from
rtl8169_pcs_config(), which needs a phylink major config. The new
phylink_resume() call is only in rtl8169_resume(), so runtime resume doesn't
trigger one.

With runtime PM set to auto and the interface up without a fiber link until
autosuspend expires, would the link then stay down even after the fiber is
plugged back in? It looks like it would take an interface close and reopen, an
interface mode change or a system sleep cycle to recover.

Before the phylink conversion, rtl8169_init_phy() called rtl_sfp_init() on
every resume. This comes from reading the code and was not tested on hardware.

>  
> @@ -6002,6 +6023,7 @@ static void rtl_shutdown(struct pci_dev *pdev)
>  	struct rtl8169_private *tp = pci_get_drvdata(pdev);
>  
>  	rtnl_lock();
> +	rtl_wol_speed_down(tp);
>  	rtl8169_net_suspend(tp);
>  	rtnl_unlock();

[Severity: Medium]
With WoL armed and the interface up, can the PHY state machine and the phylink
resolver now race with the MAC teardown in rtl_shutdown()?

Previously phylink_speed_down() ran from rtl_prepare_power_down(), after
rtl8169_cleanup() had masked and acked interrupts. Now autonegotiation
restarts while LinkChg is still unmasked, so the link drop can do this:

rtl8169_interrupt()
  phy_mac_interrupt()
    phy_state_machine()        <- queued work
      phylink_resolve()        <- queued work

phy_state_machine() takes phydev->lock rather than RTNL, so holding RTNL here
doesn't exclude it. Nothing in this path stops phylib or phylink, whereas
rtl8169_suspend() is covered by phylink_suspend().

If LPI was active, phylink_link_down()->rtl_mac_disable_tx_lpi() does an ERI
read-modify-write. On RTL_GIGA_MAC_VER_34 to 38, can that interleave with the
one in rtl8169_down()->rtl_disable_exit_l1()? The ERIDR/ERIAR sequences have
no lock.

Could the queued work also access MDIO or MMIO registers after
pci_prepare_to_sleep() has put the device in D3?

rtl8169_runtime_suspend() has the same ordering, but its link is normally
already down, in which case phy_speed_down() returns -EINVAL and doesn't
restart autonegotiation.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223024427.8663-1-kernel%40fyffe.ca
