Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797200730;
	b=qoKqxEPfZ1LajnHSQV9Qi/AbEsi7Jy6qJ00HDid8CTi97b8k3FoFZUQ5axTH6yGEDCCv
	 KcgAaYanNFCiFXNitE5YTZZq1ARoWIBldQlqEjdcyzzkuf+LX/PNuwrw6q3NxJD6aj3F7
	 ZbPG/n99+5oF1FQs4ksJZ41zgAub76MzqtEOJ+DiV9AX+RODkJZowzBzAgrwzMX1tKDz7
	 7Lmfv2d7tHp6lriBIxRd8kV3kSdqGwma/2PZ7YZ+yfrO9ac3/k89Z8eFH7T4MuWGDS6Xf
	 6AW2jIjZrUpmP1Gm3k5TvjHM8uh3P1dLEZxK3dTMO6F6l1eUVuOoXlRz0Sb3hjp9Q7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200730;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AkVpSUrPgFGwPYvWXHmDiwJ4/sZjjC0CmTKrn/kuIEs=;
	b=RPdE7HxkVPuArpdQW0myfkOqVupw8b0DxlprG2hjA9Jj5nPz1ozPJn3Es+uUmYWUyikX
	 n9h/TtgJVHe6CbTpmPCemDqsB5lsiToQmXP5EikDZ4TyErWHfzoKBYuxl2JVpcnXNZBLE
	 SYXghItUFG8wWW4CyZyL5wvxD2ejHV96EmyZSPg7S0eHS+vNOcZz0iGYfqE9UWfyKfKl3
	 gplpurI1m1CUd7YexFwNko3UJtNpFqRLerTWQcI8NG1nlwKRuYCih12wjMEODeef/0O7f
	 CRh4n5Gy5ip4bjTeNQTyRRixF0vympTeAq0hV2wEuqH5dWjW+YsPtYKwPPANDe4PPiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsS5Mgbt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17143606A31D;
	Sun, 13 Dec 2026 22:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsS5Mgbt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797200729;
	b=spTIFQsMroDZaysmE+RR9FhXdGqAAt4g8wxA78zFS9Q7vjov3OAsuI2WFNecfgCXtJNx
	 tTeGRCDLUTuBVgFkAkKANZvY3eX6WVZfnJnMBw65jP759mL/lseB+HDFSKsmKHUutq6Xc
	 xeLW9wjAkUR6oYaDAMKk6V21AKga47p1PUPrBPXZE8TKS2ZjEl23iAyRN+vRRtR8ZZg/I
	 ehiXb3G1Gbv10Ji7DM7ZHBSMNnjpQq93Ey4oK8lkzcPV2wwvLVIAPT24qkVwwgiQloCqk
	 1e9hGqp/fyYqXPM1zDM2r5D/DA+5e0iQvyGUMQpUON9wSdmtaoZHl11HsFCO/komV7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797200729;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AkVpSUrPgFGwPYvWXHmDiwJ4/sZjjC0CmTKrn/kuIEs=;
	b=1TVqFzb9kCxATxp8oLJrcnPMN6LX+bqJaXrNW2p3O4OVrLtiQTVPLEYB4Ld7qjlaeokR
	 +vT9HdzK3bppgk/fltAv41o8ivUVVl1XEoW0OE19UoB/txuXbS97epMdMk7hVuluPeORA
	 erEVkpZyFQiwSCsWx9TntkJzsOn4FK8g68c43gNPW906lBuL1Tr32b0NrtBDEAY5FvuKD
	 2jv/qzQcPCzbX96ywLUF/iblq7h40zBdEzdaWQCtFtspfboR2vGy1/S1UsKACCSqalhC9
	 fKmfrZmWZED9LZIfokcLmPDxnHFlTg7jBIPPxT91N6XhTxncBgLExZyap2zFta/nmHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DE931F01562;
	Sun, 13 Dec 2026 22:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797200729;
	bh=AkVpSUrPgFGwPYvWXHmDiwJ4/sZjjC0CmTKrn/kuIEs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SsS5MgbtWr50ICHQAtMuvtIhzYeSSiiWt0r3XEhN80i7wvm1+TCm1fdc3SE5GS9SZ
	 GbZNIoS5GrPcbbn+3uWgFhJfJBCPJph5y+KJmKYpLov1wdb7GwhaAzUtuuvaLoalUI
	 mULsAK6f5UTR8M5+jB/IcE58QuiJWvRG5W9rI3StjY8c73aoFiv+D+Jd54b3KeV4nx
	 ITaypAID6GEOROBTyc2zXXoLf72p2Q8r5IELTLJqo6Qvk4ICuwxMQOr9CYTFi3+WVr
	 4SOBM99TOjYIcnDARpMI7cw5AI8WbEKiGXd42O1PUN/rCGTvrRdZ9cIWJC6Sf1NbWH
	 Ff0i3fNCdBTcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 954825371A;
	Sun, 13 Dec 2026 22:25:28 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Sun, 13 Dec 2026 22:25:26 +0000
Subject: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqDQAxG4atI1g2YqEW8inTh6K8NlKlkRATx7
 g4uv8V7JyW4IVFXnOTYLdk/ZsiroPE7xAVsUzZpqW9RqTjU7NuvVZGZLcK5DhoaBRRtSTlbHbM
 dz7KniI0+13UDXamgTGcAAAA=
X-Change-ID: 20261213-b4-rtl8211f-iner-4b2b52ee2e80
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>
Cc: Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Shenwei Wang <shenwei.wang@nxp.com>, 
 Florian Fainelli <f.fainelli@gmail.com>, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Clark Wang <xiaoning.wang@nxp.com>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2737; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=okDQhpouCbzQkpwNNZ5nMlSh6bBriHBjBQOGixpQIzQ=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNny0uGTX4qfUMtMfZQtliKSIKARWvppg9jUaZzCF8LTD
 2lNe+HcUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACaSnMHwhyPh8+7fmb/Z/b56
 R0yvSU1cyPugwDv0WmjaRPW48kzpEEaGfQ8iozzDfM7PSPSaqRvC9unPW/6tUmH8fTf9dklFJYZ
 zAgA=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

rtl8211f_resume() writes the saved interrupt enable back only when the
PHY may wake the system, to undo the PME-only setting of
rtl8211f_suspend(). A reset of the PHY during sleep clears the register
as well. With MAC-managed PM phylib does not program it again:
mdio_bus_phy_resume() returns before phy_init_hw(), and phy_start()
does not call config_intr(). stmmac does not call phy_init_hw() on
resume either. The link interrupt stays off, and phylib, which does not
poll a PHY with an interrupt, never sees the link come up.

On ODROID-HC4 (stmmac, RTL8211F with an interrupt line) this happens on
every resume from hibernation: INER read with SIOCGMIIREG is 0 after the
restore, and the interface stays without carrier.

Write the saved interrupt enable on every resume. As with the RGMII
delays in rtl821x_resume(), only this setting is restored here.

Kernels before 6.18 do not save the interrupt enable: priv->iner came
with commit b826bf795564 ("net: phy: realtek: fix RTL8211F wake-on-lan
support").

Tested on ODROID-HC4: the link comes back after 3 of 3 hibernation
cycles, 0 of 4 before. s2idle and deep pass, 2 of 2 each.

Fixes: f151c147b3af ("net: stmmac: Enable mac_managed_pm phylink config")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Igor Velkov <iav@iav.lv>
---
RTL8211F-VD resumes through rtl821x_resume() with the same config_intr(),
so it likely loses INER the same way. I have no VD board to test; Karl,
Clark, if you want the same for VD, the write can move into
rtl821x_resume() like the RGMII delays.
---
 drivers/net/phy/realtek/realtek_main.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index a39ad18382f2..b7863b682fcb 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -1411,13 +1411,10 @@ static int rtl8211f_resume(struct phy_device *phydev)
 	if (ret < 0)
 		return ret;
 
-	/* If the device was programmed for a PME event, restore the interrupt
-	 * enable so phylib can receive link state interrupts.
+	/* rtl8211f_suspend() may have left only the PME event enabled, and a
+	 * reset of the PHY during sleep clears the register.
 	 */
-	if (device_may_wakeup(&phydev->mdio.dev))
-		ret = phy_write_paged(phydev, 0xa42, RTL821x_INER, priv->iner);
-
-	return ret;
+	return phy_write_paged(phydev, 0xa42, RTL821x_INER, priv->iner);
 }
 
 static int rtl8211x_led_hw_is_supported(struct phy_device *phydev, u8 index,

---
base-commit: 3caa9b7e43fc622e8edefb207a69941472b46570
change-id: 20261213-b4-rtl8211f-iner-4b2b52ee2e80

Best regards,
-- 
Igor Velkov <iav@iav.lv>


