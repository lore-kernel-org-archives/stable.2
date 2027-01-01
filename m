Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835336;
	b=nEQGtC28HUPFFPkQm6iV/hYTo+dOkgf7ueBbZjCR4a2nDzkTFkJcmr3FLbHH9zHtBV/w
	 OCJllva49HhdzzDtnyujUJP5FmpogFdahR5jy6hjkF0OKHN/+EgSppPBMMBFVQr4G0l9Y
	 QTXluzQ4LK4sMFt9s9m+wPA70skQ/bPARl2bGUqG3K7N4B3Pmy7P8R51aWNLhuh2clpbs
	 d22RXIMz2c0KI9Ho/m2FP00o0aJpaBgOmoXKonmpMkTvGohQ8PCZkPbBl7b2JHm5/9gLZ
	 wnkR5p1FzDK0UN5FMbVoekIeFLs8dz7RNiqX4nudG/mQ8dWW7/BG3t64iuBFzt17LSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835336;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=IY9ljh0gsg9abb2DoeW2XJMye58/gHX59/+aTL29arY=;
	b=es3zhVy6TVacNatcwtT8za3/hzgMvTQPgozpzrZYYvCM4XqtAaMJocVaH9xlwcewnrK7
	 Xw6rE1J0ntmC3taj9ONK4T6iZ6kHSMgqr2J37c+G1+xeMXAMkhv8CTCxiLdAONR4EOJhk
	 EhjW2TMn0aBOvJCDpqp1BZ5qvokL9qI+qNvkqjUWvm9Oti5za/TIRHkXPjrFRBdFgNoOY
	 18ktEMhNlv5YDrd5XTk7jQXnK/bMbXXhgZSu1BmiS9jrMqQtStlqmWL4iQpe04MsU6dJl
	 j83uk5oXMCm+ERb1nuXCEyYF3X7qx13yW0x7lK90/1kg1G45fF/BHWzDd1Ro2TO+Hiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=s4XkRq18;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53344606A684;
	Fri,  1 Jan 2027 20:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53344606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=s4XkRq18
Received: from gentoosaurus.woody.pithed.org (bras-base-toroon0569w-grc-48-174-95-154-24.dsl.bell.ca [174.95.154.24])
	by mail.itperspective.ca (Postfix) with ESMTPSA id 38AFB800DD;
	Fri,  1 Jan 2027 15:28:48 -0500 (EST)
From: Ian Fyffe <kernel@fyffe.ca>
To: netdev@vger.kernel.org,
	regressions@lists.linux.dev
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	Javen Xu <javen_xu@realsil.com.cn>,
	Brian Norris <briannorris@chromium.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	stable@vger.kernel.org
Subject: [PATCH net v3 2/2] r8169: suspend and resume phylink during system sleep
Date: Fri,  1 Jan 2027 15:28:41 -0500
Message-ID: <20270101202841.17175-3-kernel@fyffe.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101202841.17175-1-kernel@fyffe.ca>
References: <20270101202841.17175-1-kernel@fyffe.ca>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1798835328; bh=IY9ljh0gsg9abb2DoeW2XJMye58/gHX59/+aTL29arY=; h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding; b=s4XkRq18991HdjjZaHqF4l8Qb/mUNMGXnd7PY5FaY522IlT87bQX0y78C4VRXzT3vRkGq9leHD/uvu7iK9f9NZa+tVUvnwTilnGuqnmZeSH3+cXaqx80jy8ae45u7VTqAaSV9PlxrwOaXO4+tCiaLgdOvT5r+/PDkc4ErjoEG5A=

I noticed SMB transfers topping out at about 12 MB/s after resume on an
RTL8125B. With Wake-on-LAN disabled, a link that was up at 2.5Gbps
before suspend to RAM comes back at 100Mbps, and no link change is
logged across the resume. A 1Gbps link drops to 100Mbps the same way. I
reproduced this on v7.4, net and net-next, and on a second machine
running Ubuntu's 7.0 kernel, which has the phylink conversion
backported.

After resume, mii-tool shows 10Mbps and 100Mbps in the local
advertisement but no 1000baseT-FD, although the link partner still
offers it. I suspect the PHY also loses the 2.5Gbps advertisement, but
mii-tool can't read that mode. ethtool still lists the faster modes
because it reports phylib's copy. Setting the advertisement again with
ethtool restores 2.5Gbps without taking the interface down.

Before commit 8a3c76523e44 ("r8169: add support for phylink"),
rtl8169_down() called phy_stop() and rtl8169_up() called phy_start(),
which makes phylib write the advertisement back to the PHY. These
functions run during system suspend and resume also. The phylink
conversion moved the stop and start calls to the close and open paths,
so with WoL disabled, nothing restores the advertisement on resume. And
since r8169 sets mac_managed_pm, phylib doesn't do it either.

Call phylink_suspend() and phylink_resume() during system sleep if the
interface is running. As in v7.3, this stops the PHY before shutting
down the MAC.

This patch depends on the previous one, "r8169: ignore link changes
while the PHY is stopped". Without it, a link change during resume
could leave the PHY powered down.

Stopping the PHY while the link is up clears the link partner's
advertisement, which phylink_speed_down() needs to reduce the link
speed for WoL. Move that call out of rtl_prepare_power_down() so that
it runs before phylink is stopped. Runtime suspend and shutdown don't
stop phylink, so call phylink_speed_down() after rtl8169_net_suspend()
has masked interrupts in those paths. Drop the call on close, where
phylink has already been stopped.

On system resume, rtl8169_runtime_resume() brings up the MAC and
reattaches the device. Hold RTNL across that call and phylink_resume()
so an open or close can't race with ring setup or the phylink restart.

Runtime resume lost the same phy_stop()/phy_start() pair. I couldn't
reproduce the slow link there on the RTL8125B, so it is deliberately
left unchanged.

Pass false for mac_wol even with WoL armed. The PHY is reset on resume,
so it needs the full restart. With mac_wol set, phylink restored the
old link state instead, and the carrier stayed up after the cable was
pulled during sleep. The PHY stays powered for WoL because
phy_suspend() leaves it alone while wol_enabled is set.

I tested both patches on an RTL8125B. The link came back at 2.5Gbps
with WoL disabled and enabled, and at 1Gbps when I limited the
advertisement to 1Gbps. With WoL enabled the switch showed 10Mbps
during sleep and after poweroff. A magic packet woke the machine from
both states. When I unplugged the cable before or during sleep, carrier
stayed down on resume until I plugged it back in. The link then came
back at 2.5Gbps. I also suspended with the interface down and brought
it up after resume.

Claude Code analyzed the source, wrote the patch and ran build checks.
Codex and Claude helped review the code and draft this description.
Codex also checked the test logs. I reproduced the regression and ran
the hardware tests.

Fixes: 8a3c76523e44 ("r8169: add support for phylink")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Fyffe <kernel@fyffe.ca>
---
Holding RTNL during bring-up can serialize resume on multi-port
systems. rtl8169_init_phy() already calls phy_resume() before PHY
configuration, and phy_start() calls __phy_resume() again. This also
happened in v7.3. For PHYs using rtlgen_resume() the second call
includes a 20 ms sleep. I haven't measured multi-port resume time.

 drivers/net/ethernet/realtek/r8169_main.c | 33 ++++++++++++++++++++---
 1 file changed, 29 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index e964eb5926..5679e7226b 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -3001,10 +3001,8 @@ static void rtl_prepare_power_down(struct rtl8169_private *tp)
 	    tp->mac_version == RTL_GIGA_MAC_VER_33)
 		rtl_ephy_write(tp, 0x19, 0xff64);
 
-	if (device_may_wakeup(tp_to_dev(tp))) {
-		phylink_speed_down(tp->phylink, false);
+	if (device_may_wakeup(tp_to_dev(tp)))
 		rtl_wol_enable_rx(tp);
-	}
 }
 
 static void rtl_set_tx_config_registers(struct rtl8169_private *tp)
@@ -5927,6 +5925,16 @@ rtl8169_get_stats64(struct net_device *dev, struct rtnl_link_stats64 *stats)
 	pm_runtime_put_noidle(&pdev->dev);
 }
 
+/*
+ * Reduce the link speed for WoL. Must run before phy_stop(), which clears
+ * the link partner's advertisement that phy_speed_down() needs.
+ */
+static void rtl_wol_speed_down(struct rtl8169_private *tp)
+{
+	if (netif_running(tp->dev) && device_may_wakeup(tp_to_dev(tp)))
+		phylink_speed_down(tp->phylink, false);
+}
+
 static void rtl8169_net_suspend(struct rtl8169_private *tp)
 {
 	netif_device_detach(tp->dev);
@@ -5955,6 +5963,14 @@ static int rtl8169_suspend(struct device *device)
 	struct rtl8169_private *tp = dev_get_drvdata(device);
 
 	rtnl_lock();
+	rtl_wol_speed_down(tp);
+	/*
+	 * mac_managed_pm is set, so phylib won't stop the PHY for us.
+	 * mac_wol is false even with WoL armed, because the PHY is reset on
+	 * resume and needs a full restart.
+	 */
+	if (netif_running(tp->dev))
+		phylink_suspend(tp->phylink, false);
 	rtl8169_net_suspend(tp);
 	if (!device_may_wakeup(tp_to_dev(tp)))
 		clk_disable_unprepare(tp->clk);
@@ -5966,6 +5982,7 @@ static int rtl8169_suspend(struct device *device)
 static int rtl8169_resume(struct device *device)
 {
 	struct rtl8169_private *tp = dev_get_drvdata(device);
+	int ret;
 
 	if (!device_may_wakeup(tp_to_dev(tp)))
 		clk_prepare_enable(tp->clk);
@@ -5976,7 +5993,13 @@ static int rtl8169_resume(struct device *device)
 	if (rtl_is_8116af(tp))
 		rtl_lowpower_hidden_functions(tp->pci_dev);
 
-	return rtl8169_runtime_resume(device);
+	rtnl_lock();
+	ret = rtl8169_runtime_resume(device);
+	if (netif_running(tp->dev))
+		phylink_resume(tp->phylink);
+	rtnl_unlock();
+
+	return ret;
 }
 
 static int rtl8169_runtime_suspend(struct device *device)
@@ -5991,6 +6014,7 @@ static int rtl8169_runtime_suspend(struct device *device)
 	rtnl_lock();
 	__rtl8169_set_wol(tp, WAKE_PHY);
 	rtl8169_net_suspend(tp);
+	rtl_wol_speed_down(tp);
 	rtnl_unlock();
 
 	return 0;
@@ -6007,6 +6031,7 @@ static void rtl_shutdown(struct pci_dev *pdev)
 
 	rtnl_lock();
 	rtl8169_net_suspend(tp);
+	rtl_wol_speed_down(tp);
 	rtnl_unlock();
 
 	/* Restore original MAC address */
